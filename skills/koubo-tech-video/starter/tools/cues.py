"""Turn spoken words into named cue times, so animations follow the words instead of hand-typed seconds.

Usage (run from the project root):
    python3 tools/cues.py work/vo.json cues.txt     # writes cues.json and prints a table

work/vo.json is a transcript with per-character times ("words": [{start, end, text}, ...]).
cues.txt has one cue per line:

    # name = a phrase from the talk     (#2 picks the 2nd time the phrase is spoken)
    profit = 恰恰相反
    bar1   = 六百四十六亿
    again  = 翻了一倍 #2

In tools/template.tpl write @{profit} instead of a number: it becomes the second the phrase starts.
@{profit+0.2} and @{profit-0.3} shift it; @{profit.end} is when the phrase ends;
@{next-profit} is the time between two cues (use it for a scene's data-duration).
tools/build.py fills these in from cues.json every time it builds index.html.
"""
import json
import re
import sys
from pathlib import Path

PUNCT = set("，。！？、；：,.!?;:…“”\"'‘’（）()《》 \t\n")


def phrase_ranges(words, phrase):
    target = "".join(c for c in phrase.lower() if c not in PUNCT)
    joined, owner = "", []
    for index, word in enumerate(words):
        for c in word["text"].lower():
            if c not in PUNCT:
                joined += c
                owner.append(index)
    hits, pos = [], joined.find(target)
    while target and pos >= 0:
        first, last = owner[pos], owner[pos + len(target) - 1]
        hits.append((float(words[first]["start"]), float(words[last]["end"])))
        pos = joined.find(target, pos + 1)
    return hits


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    words = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8")).get("words")
    if not words:
        sys.exit("this transcript has no per-character times (\"words\"); re-run the transcriber")
    cues, problems = {}, []
    for number, line in enumerate(Path(sys.argv[2]).read_text(encoding="utf-8").splitlines(), 1):
        line = line.split("//")[0].strip()
        if not line or line.startswith("#"):
            continue
        match = re.fullmatch(r"([A-Za-z_]\w*)\s*=\s*(.+?)(?:\s+#(\d+))?", line)
        if not match:
            problems.append(f"line {number}: cannot read “{line}”")
            continue
        name, phrase, nth = match.group(1), match.group(2), int(match.group(3) or 0)
        hits = phrase_ranges(words, phrase)
        if not hits:
            problems.append(f"{name}: “{phrase}” is not in the transcript")
        elif len(hits) > 1 and not nth:
            problems.append(f"{name}: “{phrase}” is spoken {len(hits)} times at "
                            + ", ".join(f"{a:.2f}s" for a, _ in hits) + "; add #N")
        elif nth > len(hits):
            problems.append(f"{name}: “{phrase}” is spoken only {len(hits)} times")
        else:
            start, end = hits[(nth or 1) - 1]
            cues[name] = {"start": round(start, 3), "end": round(end, 3), "text": phrase}
    Path("cues.json").write_text(json.dumps(cues, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    for name, cue in sorted(cues.items(), key=lambda item: item[1]["start"]):
        print(f"{cue['start']:8.2f} {cue['end']:8.2f}  {name:<14} {cue['text']}")
    for problem in problems:
        print("✗", problem)
    print(f"cues.json written: {len(cues)} cues, {len(problems)} problems")
    sys.exit(1 if problems else 0)


if __name__ == "__main__":
    main()
