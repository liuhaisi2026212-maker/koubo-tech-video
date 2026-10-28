"""Make a review page for a rendered film: watch it, pause anywhere, write a note pinned to that second.

Usage (project root):  python3 tools/review.py renders/final.mp4
Opens nothing by itself; open work/review.html in a browser. Notes are saved in the browser and
exported with the button as work/review-notes.json (save it into the project's work/ folder).
The agent then reads that file: each note has the second, the scene and the chapter it falls in.
"""
import json
import os
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
if len(sys.argv) != 2:
    sys.exit(__doc__)
video = Path(sys.argv[1]).resolve()
index = (ROOT / 'index.html').read_text(encoding='utf-8')
scenes = [{'id': m.group(1), 'start': float(m.group(2)), 'dur': float(m.group(3))}
          for m in re.finditer(r'<section id="(sc\d+)" class="clip scene" data-start="([0-9.]+)" data-duration="([0-9.]+)"', index)]
chap = re.search(r"chapT=(\[\[.*?\]\]);", index)
chapters = json.loads(chap.group(1).replace("'", '"')) if chap else []

page = r'''<!doctype html><html lang="zh"><head><meta charset="utf-8"><title>审片</title>
<style>
body{margin:0;font-family:-apple-system,"PingFang SC",sans-serif;background:#0b0f1c;color:#e8ecf7;display:grid;grid-template-columns:1fr 420px;height:100vh}
main{padding:20px;display:flex;flex-direction:column;gap:12px;min-width:0}video{width:100%;background:#000;border-radius:10px}
#bar{position:relative;height:28px;background:#1a2140;border-radius:6px;cursor:pointer}
#bar i{position:absolute;top:0;bottom:0;border-right:1px solid #0b0f1c}#bar b{position:absolute;top:-4px;width:4px;height:36px;background:#ffd93b;border-radius:2px}
aside{border-left:1px solid #222a44;padding:20px;overflow:auto;display:flex;flex-direction:column;gap:10px}
textarea{width:100%;height:90px;background:#121935;color:#fff;border:1px solid #2f3c70;border-radius:8px;padding:10px;font-size:15px;box-sizing:border-box}
button{background:#2f6bff;color:#fff;border:0;border-radius:8px;padding:10px 14px;font-size:15px;cursor:pointer}button.ghost{background:#222a44}
.note{background:#121935;border-radius:8px;padding:10px}.note .t{color:#ffd93b;cursor:pointer;font-family:monospace}.note .x{float:right;color:#8a93ad;cursor:pointer}
.now{font-family:monospace;color:#9fb4ff}
</style></head><body>
<main><video id="v" src="__VIDEO__" controls></video><div id="bar"></div>
<div class="now">当前 <span id="now">0.00</span> 秒 · <span id="where"></span></div></main>
<aside><b>在当前这一秒写意见</b><textarea id="txt" placeholder="比如：圆形头像再大一点；这里的数字晚了半拍"></textarea>
<div><button id="add">记下（暂停在这一秒）</button> <button class="ghost" id="exp">导出意见文件</button></div>
<div id="list"></div></aside>
<script>
const SC=__SCENES__, CH=__CHAPTERS__, KEY='review:'+location.pathname;
const v=document.getElementById('v'), bar=document.getElementById('bar');
let notes=[]; try{notes=JSON.parse(localStorage.getItem(KEY)||'[]')}catch(e){}
const where=t=>{let s=SC.find(x=>t>=x.start&&t<x.start+x.dur);let c='';for(const [a,n] of CH){if(t>=a)c=n}return {scene:s?s.id:'',chapter:c}};
const save=()=>{try{localStorage.setItem(KEY,JSON.stringify(notes))}catch(e){}};
function draw(){const D=v.duration||1;bar.innerHTML=SC.map(s=>`<i style="left:${s.start/D*100}%;width:${s.dur/D*100}%"></i>`).join('')+notes.map(n=>`<b style="left:calc(${n.t/D*100}% - 2px)"></b>`).join('');
 document.getElementById('list').innerHTML=notes.map((n,i)=>`<div class="note"><span class="x" data-i="${i}">删除</span><span class="t" data-t="${n.t}">${n.t.toFixed(2)}s</span> · ${n.chapter} <br>${n.text.replace(/</g,'&lt;')}</div>`).join('')}
v.addEventListener('timeupdate',()=>{document.getElementById('now').textContent=v.currentTime.toFixed(2);document.getElementById('where').textContent=where(v.currentTime).chapter});
v.addEventListener('loadedmetadata',draw);
bar.onclick=e=>{const r=bar.getBoundingClientRect();v.currentTime=(e.clientX-r.left)/r.width*(v.duration||0)};
document.getElementById('add').onclick=()=>{const txt=document.getElementById('txt');if(!txt.value.trim())return;v.pause();const t=+v.currentTime.toFixed(2);notes.push({t,...where(t),text:txt.value.trim()});notes.sort((a,b)=>a.t-b.t);txt.value='';save();draw()};
document.getElementById('list').onclick=e=>{if(e.target.dataset.t){v.currentTime=+e.target.dataset.t}if(e.target.dataset.i){notes.splice(+e.target.dataset.i,1);save();draw()}};
document.getElementById('exp').onclick=()=>{const a=document.createElement('a');a.href=URL.createObjectURL(new Blob([JSON.stringify({video:'__VIDEO__',notes},null,2)],{type:'application/json'}));a.download='review-notes.json';a.click()};
draw();
</script></body></html>'''
out = ROOT / 'work' / 'review.html'
out.parent.mkdir(exist_ok=True)
rel = os.path.relpath(video, out.parent)
out.write_text(page.replace('__VIDEO__', rel).replace('__SCENES__', json.dumps(scenes)).replace('__CHAPTERS__', json.dumps(chapters, ensure_ascii=False)), encoding='utf-8')
print('review page:', out)
