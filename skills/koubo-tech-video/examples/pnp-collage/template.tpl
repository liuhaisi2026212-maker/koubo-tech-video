<!doctype html>
<html lang="zh">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=1920, height=1080" />
<title>P 等于 NP 吗 · 拼贴版</title>
<script src="assets/gsap.min.js"></script>
<style>
@font-face { font-family:"NSC"; src:url("assets/fonts/NotoSansSC.ttf"); font-weight:100 900; }
@font-face { font-family:"Anton"; src:url("assets/fonts/Anton-Regular.ttf"); }
@font-face { font-family:"Marker"; src:url("assets/fonts/LXGWMarkerGothic-Regular.ttf"); }
@font-face { font-family:"Geist"; src:url("assets/fonts/Geist.ttf"); font-weight:100 900; }
:root { --red:#D7262C; --ink:#16130F; --gold:#E3B23C; --news:#EFE8DA; --poster:#F1E4C4; --green:#2F6B3A; --blue:#2D5DA8; }
body { margin:0; background:#B98E5C; font-family:"NSC",sans-serif; }
#root { position:relative; width:100%; height:100%; overflow:hidden; background:radial-gradient(circle at 40% 40%, #D9B98C, #B98E5C 85%); }
#fib { position:absolute; inset:-10px; background:repeating-linear-gradient(97deg, rgba(120,80,40,.05) 0 2px, transparent 2px 23px), repeating-linear-gradient(-83deg, rgba(255,240,210,.06) 0 1px, transparent 1px 31px); }
.bgF { position:absolute; inset:0; opacity:0; }
.abs { position:absolute; }
/* every scene is a page on the left; a new page is slapped over the old one */
.scn { position:absolute; left:0; top:0; width:1240px; height:1080px; opacity:0; }
.scn.full { width:1920px; }
.sheet { position:absolute; left:30px; top:30px; width:1180px; height:1020px; box-shadow:0 14px 26px rgba(40,25,10,.4); }
.graph { background-color:#E4E9EC; background-image:linear-gradient(rgba(45,93,168,.14) 1.5px, transparent 1.5px), linear-gradient(90deg, rgba(45,93,168,.14) 1.5px, transparent 1.5px); background-size:40px 40px; }
.news { background:var(--news); }
.craft { background:#E7D9BC; }
.np { position:absolute; background:var(--news); color:#5A5246; font-size:15px; line-height:1.55; padding:14px 18px; box-shadow:0 8px 16px rgba(40,25,10,.35); overflow:hidden; }
.np b { display:block; font-family:"Marker"; font-size:40px; color:var(--ink); line-height:1.15; margin-bottom:6px; }
.wp { position:absolute; width:200px; height:282px; }
.wp .pp { position:absolute; inset:0; background:var(--poster); text-align:center; filter:drop-shadow(0 10px 10px rgba(40,25,10,.45));
  clip-path:polygon(0 2%,6% 0,14% 2%,25% 0,37% 2%,50% 0,62% 2%,75% 0,86% 2%,94% 0,100% 3%,99% 97%,93% 100%,82% 98%,70% 100%,58% 98%,46% 100%,34% 98%,22% 100%,10% 98%,1% 100%); }
.wp h4 { margin:16px 0 0; font-family:"Marker"; font-size:46px; color:var(--ink); line-height:1; letter-spacing:6px; }
.wp .pic { margin:10px auto 0; width:150px; height:96px; background-color:#2B2620; background-image:radial-gradient(#EFE3C6 1.4px, transparent 1.8px); background-size:7px 7px; display:flex; align-items:center; justify-content:center; font-family:"Anton"; font-size:70px; color:var(--poster); }
.wp .nm { margin-top:10px; font-family:"Marker"; font-size:26px; color:var(--ink); white-space:nowrap; }
.wp .rw { margin-top:4px; font-family:"Anton"; font-size:30px; color:var(--red); letter-spacing:1px; }
.tape { position:absolute; width:110px; height:32px; background:rgba(227,178,60,.8); }
.rz { display:inline-block; padding:4px 14px; margin-right:6px; font-family:"Marker"; font-size:96px; line-height:1.1; box-shadow:0 6px 10px rgba(0,0,0,.35); }
.stampG, .stampR { position:absolute; padding:2px 14px; border:5px solid var(--green); color:var(--green); font-family:"Marker"; font-size:40px; background:rgba(241,228,196,.85); white-space:nowrap; }
.stampR { border-color:var(--red); color:var(--red); }
.pin { position:absolute; width:26px; height:26px; margin:-13px 0 0 -13px; border-radius:50%; background:radial-gradient(circle at 35% 35%, #FF7A70, #C8201A 60%, #7A0E0A); box-shadow:2px 4px 4px rgba(0,0,0,.4); }
.cut { position:absolute; filter:drop-shadow(5px 0 0 #fff) drop-shadow(-5px 0 0 #fff) drop-shadow(0 5px 0 #fff) drop-shadow(0 -5px 0 #fff) drop-shadow(0 10px 10px rgba(40,25,10,.45)); }
.lbl { position:absolute; padding:4px 14px; background:var(--ink); color:var(--poster); font-family:"Marker"; font-size:40px; white-space:nowrap; box-shadow:0 6px 10px rgba(0,0,0,.35); }
.note { position:absolute; padding:22px 28px; background:#F7E27A; color:var(--ink); font-family:"Marker"; font-size:46px; line-height:1.25; white-space:nowrap; box-shadow:0 10px 16px rgba(40,25,10,.35); }
.card { position:absolute; background:#FBF8F1; box-shadow:0 10px 18px rgba(40,25,10,.35); background-image:linear-gradient(transparent 58px, rgba(215,38,44,.6) 58px 61px, transparent 61px), repeating-linear-gradient(transparent 0 40px, rgba(45,93,168,.18) 40px 41.5px); background-position:0 0, 0 20px; }
.mk { font-family:"Marker"; color:var(--ink); white-space:nowrap; }
svg.big { position:absolute; left:0; top:0; width:1240px; height:1080px; overflow:visible; }
.conf { position:absolute; width:16px; height:10px; }
/* presenter: an upright photo with a white border; circle only when the page needs the room */
#hostwrap { position:absolute; left:0; top:0; width:700px; height:1000px; transform-origin:0 0; z-index:100; }
#bord { position:absolute; inset:-14px; background:#fff; box-shadow:0 20px 40px rgba(40,25,10,.5); }
#frame { position:absolute; inset:0; overflow:hidden; background:#000; clip-path:circle(1400px at 350px 489px); }
#host { width:100%; height:100%; display:block; object-fit:cover; object-position:50% 52%; transform-origin:50% 49%; }
#ring { position:absolute; left:6px; top:145px; width:688px; height:688px; border-radius:50%; box-sizing:border-box; border:26px solid #fff; box-shadow:0 14px 26px rgba(40,25,10,.45); opacity:0; }
#hostwrap .tape { width:150px; height:44px; }
</style>
</head>
<body>
<div id="root" data-composition-id="main" data-start="0" data-width="1920" data-height="1080" data-duration="117.8" data-fps="30">
<div id="world" class="abs" style="inset:0;">
  <div id="fib"></div>
  <div class="bgF" id="bgPink" style="background:radial-gradient(circle at 40% 50%, #FFD6E4, #F49AB8 80%);"><div style="position:absolute;inset:0;background-image:radial-gradient(rgba(215,38,44,.25) 3px, transparent 3.5px);background-size:24px 24px;"></div></div>
  <div class="bgF" id="bgRed" style="background:radial-gradient(circle at 40% 45%, #E8433A, #9E1B17 85%);"><div style="position:absolute;inset:0;background-image:radial-gradient(rgba(0,0,0,.22) 3px, transparent 3.5px);background-size:22px 22px;"></div></div>
  <div class="bgF" id="bgYel" style="background:radial-gradient(circle at 40% 45%, #FFE680, #F2BE2E 85%);"><div style="position:absolute;inset:-50%;background:repeating-conic-gradient(from 0deg at 50% 50%, rgba(255,255,255,.28) 0deg 7deg, rgba(255,255,255,0) 7deg 16deg);" id="yelRays"></div></div>
  <audio id="vo" src="assets/vo.m4a" data-start="0" data-duration="117.8" data-track-index="9" data-volume="1"></audio>

  <!-- 0.0 七道悬赏 -->
  <div class="scn" id="s1">
    <div class="np" id="np1" style="left:-30px;top:640px;width:720px;height:460px;transform:rotate(-3deg);"><b>千禧年大奖难题</b>克雷数学研究所公布七个数学难题，每解决一个奖励一百万美元。庞加莱猜想 黎曼猜想 杨-米尔斯存在性与质量间隙 纳维-斯托克斯方程 霍奇猜想 贝赫和斯维纳通-戴尔猜想 P 与 NP 问题。世纪数学难题 悬赏 一百万美元 庞加莱猜想 黎曼猜想 杨-米尔斯 纳维-斯托克斯 霍奇猜想 BSD 猜想 P 与 NP 问题</div>
    <div class="abs" id="ttl" style="left:96px;top:60px;transform:rotate(-2deg);white-space:nowrap;"></div>
    <div id="wps"></div>
    <div class="abs" id="prize" style="left:110px;top:930px;transform:rotate(-4deg);white-space:nowrap;"><span class="rz" style="background:var(--red);color:#fff;font-size:64px;">每道</span><span class="rz" style="background:var(--ink);color:var(--gold);font-family:Anton;font-size:72px;">$1,000,000</span></div>
    <div class="np" id="one" style="left:680px;top:925px;width:330px;height:auto;transform:rotate(3deg);padding:10px 18px;"><b style="font-size:46px;margin:0;">至今只解出 <span style="color:var(--green);">1</span> 道</b></div>
    <svg class="big"><ellipse id="ring1" cx="868" cy="690" rx="185" ry="235" fill="none" stroke="#D7262C" stroke-width="10" stroke-linecap="round" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000" transform="rotate(-8 868 690)"/></svg>
    <div class="np" id="oai" style="left:560px;top:430px;width:330px;height:auto;transform:rotate(-6deg);padding:12px 18px;z-index:3;"><span style="font-size:18px;color:#8a7f6c;">科技快讯</span><b style="font-size:44px;margin:4px 0 0;">OpenAI：<br>解决了第二道<span style="color:var(--red);font-size:60px;">？</span></b></div>
  </div>

  <!-- 6.7 线索墙：都跟它有关 / 11.7 两个问题 -->
  <div class="scn" id="s2">
    <div class="sheet craft"></div>
    <svg class="big"><g stroke="#C8201A" stroke-width="5" stroke-linecap="round" fill="none" id="strings"></g></svg>
    <div class="wp" id="bp" style="left:520px;top:330px;transform:rotate(-2deg) scale(1.25);"><div class="pp"><h4>悬赏</h4><div class="pic">?</div><div class="nm">P vs NP</div><div class="rw">$1,000,000</div></div><div class="tape" style="left:45px;top:-14px;"></div></div>
    <div class="cut" id="ic0" style="left:150px;top:150px;"><svg width="190" height="190" viewBox="0 0 80 80"><path d="M24 36 V24 a16 16 0 0 1 32 0 V36" fill="none" stroke="#2B2620" stroke-width="7"/><rect x="14" y="34" width="52" height="38" rx="6" fill="#E3B23C"/><circle cx="40" cy="50" r="6" fill="#2B2620"/><rect x="38" y="52" width="4" height="10" fill="#2B2620"/></svg></div>
    <div class="cut" id="ic1" style="left:140px;top:640px;"><svg width="210" height="190" viewBox="0 0 88 80"><path d="M6 30 L44 6 L82 30 Z" fill="#D7262C"/><rect x="14" y="34" width="10" height="28" fill="#F1E4C4"/><rect x="39" y="34" width="10" height="28" fill="#F1E4C4"/><rect x="64" y="34" width="10" height="28" fill="#F1E4C4"/><rect x="8" y="64" width="72" height="10" fill="#2B2620"/><text x="44" y="27" font-size="14" font-family="Anton" fill="#F1E4C4" text-anchor="middle">BANK</text></svg></div>
    <div class="cut" id="ic2" style="left:880px;top:140px;"><svg width="180" height="200" viewBox="0 0 80 88"><path d="M40 4 L72 16 V42 C72 62 58 76 40 84 C22 76 8 62 8 42 V16 Z" fill="#2F6B3A"/><path d="M40 14 L62 22 V42 C62 56 52 66 40 72 Z" fill="#3E8A4C"/><path d="M26 44 L36 54 L56 32" fill="none" stroke="#F1E4C4" stroke-width="7"/></svg></div>
    <div class="cut" id="ic3" style="left:880px;top:660px;"><svg width="220" height="170" viewBox="0 0 96 74"><rect x="4" y="54" width="42" height="16" fill="#8A6A44"/><rect x="50" y="54" width="42" height="16" fill="#8A6A44"/><rect x="26" y="36" width="44" height="16" fill="#B08A5A"/><rect x="4" y="36" width="18" height="16" fill="#8A6A44"/><rect x="74" y="36" width="18" height="16" fill="#8A6A44"/><rect x="16" y="18" width="64" height="16" fill="#B08A5A"/><path d="M30 4 h36 v12 h-36z" fill="#2B2620"/></svg></div>
    <div class="lbl" id="lb0" style="left:170px;top:360px;transform:rotate(-4deg);">密码</div>
    <div class="lbl" id="lb1" style="left:180px;top:850px;transform:rotate(3deg);">银行</div>
    <div class="lbl" id="lb2" style="left:900px;top:360px;transform:rotate(4deg);">国防</div>
    <div class="lbl" id="lb3" style="left:910px;top:850px;transform:rotate(-3deg);">地基</div>
    <div class="pin" id="pn0" style="left:245px;top:150px;"></div><div class="pin" id="pn1" style="left:245px;top:640px;"></div><div class="pin" id="pn2" style="left:970px;top:140px;"></div><div class="pin" id="pn3" style="left:990px;top:660px;"></div>
    <div class="abs" id="relT" style="left:330px;top:950px;white-space:nowrap;transform:rotate(-2deg);"><span class="rz" style="background:var(--ink);color:#fff;font-size:56px;">全都</span><span class="rz" style="background:var(--red);color:#fff;font-size:56px;">跟它有关</span></div>
    <div class="note" id="q1" style="left:90px;top:120px;transform:rotate(-4deg);z-index:4;">① 这道题<br>到底是什么？</div>
    <div class="note" id="q2" style="left:800px;top:600px;transform:rotate(3deg);z-index:4;background:#9FD3F0;">② OpenAI<br>到底做了什么？</div>
  </div>

  <!-- 14.6 小白也能听懂 / 约会聚餐（人全屏，粉色底） -->
  <div class="scn" id="s3">
    <div class="abs" id="xb" style="left:80px;top:80px;transform:rotate(-3deg);white-space:nowrap;"></div>
    <div class="cut" id="g1" style="left:170px;top:400px;"><svg viewBox="0 0 220 300" width="220" height="300"><circle cx="110" cy="80" r="62" fill="#F1E4C4"/><circle cx="90" cy="76" r="7" fill="#16130F"/><circle cx="132" cy="76" r="7" fill="#16130F"/><path d="M92 104 Q112 122 132 104" stroke="#16130F" stroke-width="6" fill="none"/><path d="M20 300 C20 190 60 160 110 160 C160 160 200 190 200 300 Z" fill="#2D5DA8"/></svg></div>
    <div class="cut" id="g2" style="left:650px;top:400px;"><svg viewBox="0 0 220 300" width="220" height="300"><circle cx="110" cy="80" r="62" fill="#F1E4C4"/><text x="88" y="88" font-size="34" text-anchor="middle" fill="#D7262C">♥</text><text x="132" y="88" font-size="34" text-anchor="middle" fill="#D7262C">♥</text><ellipse cx="110" cy="112" rx="16" ry="12" fill="#16130F"/><path d="M20 300 C20 190 60 160 110 160 C160 160 200 190 200 300 Z" fill="#D7262C"/></svg></div>
    <div class="cut" id="tbl" style="left:120px;top:690px;"><div style="width:840px;height:30px;background:#8A6A44;"></div><div style="position:absolute;left:80px;top:30px;width:22px;height:200px;background:#6B5034;"></div><div style="position:absolute;left:740px;top:30px;width:22px;height:200px;background:#6B5034;"></div></div>
    <div class="note" id="bub1" style="left:90px;top:250px;transform:rotate(-3deg);background:#fff;font-size:44px;">P 到底等不等于 NP？</div>
    <div class="abs" id="wow" style="left:640px;top:170px;width:300px;height:240px;"><div style="position:absolute;inset:0;background:#16130F;clip-path:polygon(50% 0,61% 28%,92% 12%,76% 42%,100% 58%,70% 66%,80% 100%,52% 76%,26% 100%,30% 68%,0 60%,24% 42%,8% 12%,38% 28%);"></div><div style="position:absolute;inset:22px;background:#FFE14D;clip-path:polygon(50% 0,61% 28%,92% 12%,76% 42%,100% 58%,70% 66%,80% 100%,52% 76%,26% 100%,30% 68%,0 60%,24% 42%,8% 12%,38% 28%);"></div><div class="mk" style="position:absolute;left:78px;top:76px;font-size:76px;transform:rotate(-10deg);">哇！</div></div>
    <div class="abs" id="ttsd" style="left:120px;top:860px;transform:rotate(-4deg);white-space:nowrap;"></div>
  </div>

  <!-- 19.9 P = NP ? 整屏勒索信大字 -->
  <div class="scn full" id="s4" style="z-index:30;">
    <div class="abs" style="inset:0;background:var(--news);"></div>
    <div class="np" style="left:-20px;top:-30px;width:1980px;height:300px;transform:rotate(-1.5deg);font-size:26px;color:#9a907e;background:transparent;box-shadow:none;">P 与 NP 问题 世纪难题 P 与 NP 问题 世纪难题 P 与 NP 问题 世纪难题 P 与 NP 问题 世纪难题 P 与 NP 问题 世纪难题 P 与 NP 问题 世纪难题 P 与 NP 问题 世纪难题 P 与 NP 问题 世纪难题 P 与 NP 问题 世纪难题 P 与 NP 问题 世纪难题 P 与 NP 问题 世纪难题</div>
    <div class="abs" id="bigq" style="left:0;top:330px;width:1920px;text-align:center;white-space:nowrap;"></div>
    <div class="abs mk" id="bigsub" style="left:0;top:740px;width:1920px;text-align:center;font-size:60px;">到底等不等于？</div>
  </div>

  <!-- 24.5 一把锁 -->
  <div class="scn" id="s5">
    <div class="sheet news"></div>
    <div class="abs" id="l5t" style="left:80px;top:70px;transform:rotate(-2deg);white-space:nowrap;"></div>
    <div class="abs" id="lockW" style="left:110px;top:220px;width:520px;height:700px;">
      <div id="shk" style="position:absolute;left:110px;top:40px;width:300px;height:300px;box-sizing:border-box;border:46px solid #8A8F99;border-bottom:none;border-radius:150px 150px 0 0;transform-origin:85% 100%;filter:drop-shadow(0 8px 6px rgba(40,25,10,.4));"></div>
      <div class="cut" style="left:20px;top:300px;"><div style="width:480px;height:360px;border-radius:30px;background:#E3B23C;"></div></div>
      <div id="digits" style="position:absolute;left:62px;top:410px;display:flex;gap:14px;"><b id="lk0">0</b><b id="lk1">0</b><b id="lk2">0</b><b id="lk3">0</b></div>
      <div class="note" id="slipN" style="left:-40px;top:60px;background:#fff;font-family:Anton;font-size:76px;letter-spacing:10px;transform:rotate(-8deg);">3815</div>
    </div>
    <div class="stampG" id="tagFast" style="left:680px;top:300px;font-size:60px;transform:rotate(-6deg);">✓ 检查：1 秒</div>
    <div class="abs" id="sheetW" style="left:690px;top:170px;">
      <div class="mk" style="font-size:34px;margin-bottom:10px;">所有可能的密码：<span style="color:var(--red);font-family:Anton;">10,000</span> 种</div>
      <canvas id="codes" width="460" height="460" style="display:block;background:#FBF8F1;box-shadow:0 10px 18px rgba(40,25,10,.35);"></canvas>
      <div class="mk" style="font-size:34px;margin-top:12px;">已经试了 <span id="tryCount" style="color:var(--red);font-family:Anton;font-size:46px;">0</span> 次</div>
    </div>
    <div class="stampR" id="tagLong" style="left:150px;top:900px;font-size:58px;transform:rotate(-4deg);">自己找：很久！</div>
    <div class="cut" id="clock" style="left:560px;top:870px;"><div style="width:140px;height:140px;border-radius:50%;background:#fff;border:8px solid #16130F;box-sizing:border-box;position:relative;"><div id="hand" style="position:absolute;left:61px;top:16px;width:6px;height:52px;background:var(--red);transform-origin:50% 100%;"></div></div></div>
  </div>

  <!-- 37.8 P / NP 两张卡 -->
  <div class="scn" id="s6">
    <div class="sheet craft"></div>
    <div class="abs" id="s6t" style="left:80px;top:70px;transform:rotate(-2deg);white-space:nowrap;"></div>
    <div class="card" id="cP" style="left:90px;top:230px;width:500px;height:640px;transform:rotate(-3deg);">
      <div class="abs" style="left:0;top:20px;width:500px;text-align:center;font-family:Anton;font-size:200px;color:var(--blue);line-height:1;">P</div>
      <div class="cut" style="left:150px;top:270px;"><svg width="200" height="200" viewBox="0 0 100 100"><circle cx="42" cy="42" r="26" fill="#9FD3F0" stroke="#16130F" stroke-width="8"/><path d="M61 61 L86 86" stroke="#16130F" stroke-width="12" stroke-linecap="round"/></svg></div>
      <div class="abs mk" style="left:0;top:500px;width:500px;text-align:center;font-size:56px;">自己找答案</div>
      <div class="abs mk" style="left:0;top:570px;width:500px;text-align:center;font-size:44px;color:var(--blue);">也很快</div></div>
    <div class="card" id="cNP" style="left:640px;top:230px;width:500px;height:640px;transform:rotate(2deg);">
      <div class="abs" style="left:0;top:20px;width:500px;text-align:center;font-family:Anton;font-size:200px;color:var(--green);line-height:1;">NP</div>
      <div class="cut" style="left:150px;top:270px;"><svg width="200" height="200" viewBox="0 0 100 100"><rect x="14" y="14" width="56" height="72" fill="#fff" stroke="#16130F" stroke-width="4" transform="rotate(-8 42 50)"/><text x="40" y="58" font-family="Anton" font-size="22" text-anchor="middle" fill="#16130F" transform="rotate(-8 42 50)">3815</text><path d="M48 62 L62 76 L92 40" fill="none" stroke="#2F6B3A" stroke-width="11" stroke-linecap="round"/></svg></div>
      <div class="abs mk" style="left:0;top:500px;width:500px;text-align:center;font-size:56px;">别人给你答案</div>
      <div class="abs mk" style="left:0;top:570px;width:500px;text-align:center;font-size:44px;color:var(--green);">你检查得很快</div></div>
  </div>

  <!-- 44.8 圆圈图（方格纸 + 马克笔） -->
  <div class="scn" id="s7">
    <div class="sheet graph"></div>
    <div class="abs" id="s7t" style="left:80px;top:70px;transform:rotate(-2deg);white-space:nowrap;"></div>
    <svg class="big"><ellipse id="vNP" cx="470" cy="600" rx="340" ry="320" fill="rgba(47,107,58,.12)" stroke="#2F6B3A" stroke-width="9" stroke-linecap="round" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000" transform="rotate(-6 470 600)"/>
      <ellipse id="vP" cx="470" cy="720" rx="140" ry="130" fill="rgba(45,93,168,.22)" stroke="#2D5DA8" stroke-width="9" stroke-linecap="round" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000" transform="rotate(4 470 720)"/></svg>
    <div class="abs mk" id="vlNP" style="left:250px;top:330px;font-size:44px;color:var(--green);">NP：答案<u>容易检查</u></div>
    <div class="abs mk" id="vlP" style="left:350px;top:690px;font-size:42px;color:var(--blue);">P：容易找到</div>
    <div class="abs" id="vq" style="left:780px;top:300px;font-family:Anton;font-size:240px;color:var(--red);line-height:1;">?</div>
    <div class="note" id="opt1" style="left:860px;top:560px;font-size:40px;transform:rotate(3deg);">P ≠ NP<br><span style="font-size:30px;">有的题查得快、找不快</span></div>
    <div class="note" id="opt2" style="left:860px;top:780px;font-size:40px;transform:rotate(-2deg);background:#9FD3F0;">P = NP<br><span style="font-size:30px;">查得快的，也都找得快</span></div>
  </div>

  <!-- 52.4 指数时间假设：新的一张悬赏令 -->
  <div class="scn" id="s8">
    <div class="sheet craft"></div>
    <div class="wp" id="e1" style="left:130px;top:300px;transform:rotate(-4deg) scale(1.2);"><div class="pp"><h4>悬赏</h4><div class="pic">?</div><div class="nm">P vs NP</div><div class="rw">$1,000,000</div></div><div class="tape" style="left:45px;top:-14px;"></div></div>
    <div class="note" id="e1n" style="left:110px;top:720px;font-size:36px;transform:rotate(3deg);">世纪难题本身</div>
    <div class="wp" id="e2" style="left:640px;top:250px;width:420px;height:520px;transform:rotate(3deg);"><div class="pp"><h4 style="font-size:70px;margin-top:30px;">另一层</h4><div class="pic" style="width:330px;height:170px;font-size:120px;">ETH</div><div class="nm" style="font-size:56px;margin-top:22px;" id="ethName">指数时间假设</div></div><div class="tape" style="left:150px;top:-14px;"></div></div>
    <div class="abs" id="scaryT" style="left:90px;top:120px;transform:rotate(-3deg);white-space:nowrap;"></div>
  </div>

  <!-- 58.5 规模越大计算量暴涨 / 69.3 两条曲线 -->
  <div class="scn" id="s9">
    <div class="sheet graph"></div>
    <div class="abs" id="s9t" style="left:80px;top:60px;transform:rotate(-2deg);white-space:nowrap;"></div>
    <svg class="big" id="chart"></svg>
    <div class="stampR" id="stampETH" style="left:250px;top:200px;font-size:48px;transform:rotate(-6deg);">ETH 假设：推翻！<span style="font-size:26px;">（OpenAI 称）</span></div>
    <div class="note" id="gapTag" style="left:250px;top:330px;font-size:38px;transform:rotate(-2deg);">更快 = 比原来以为的快</div>
    <div class="note" id="stillTag" style="left:270px;top:450px;font-size:38px;transform:rotate(2deg);background:#F4B9B2;">但还是往上冲</div>
  </div>

  <!-- 62.3 钥匙配锁（红毛线） -->
  <div class="scn" id="s10">
    <div class="sheet news"></div>
    <div class="abs" id="kT1" style="left:80px;top:70px;transform:rotate(-2deg);white-space:nowrap;"></div>
    <div class="abs" id="kT2" style="left:80px;top:70px;transform:rotate(-2deg);white-space:nowrap;"></div>
    <svg class="big" id="keys"></svg>
  </div>

  <!-- 76.3 更快不等于 -->
  <div class="scn" id="s11">
    <div class="sheet news"></div>
    <div class="abs" id="s11t" style="left:80px;top:80px;transform:rotate(-2deg);white-space:nowrap;"></div>
    <div class="np" id="ne1" style="left:110px;top:280px;height:auto;transform:rotate(-2deg);"><b style="font-size:66px;margin:0;">所有难题都能轻松解</b></div>
    <div class="np" id="ne2" style="left:130px;top:450px;height:auto;transform:rotate(2deg);"><b style="font-size:66px;margin:0;">密码现在就能破解</b></div>
    <svg class="big"><path id="hit1" d="M100 340 C300 330 520 352 760 330" stroke="#D7262C" stroke-width="14" stroke-linecap="round" fill="none" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000"/><path id="hit2" d="M120 505 C330 520 520 498 740 512" stroke="#D7262C" stroke-width="14" stroke-linecap="round" fill="none" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000"/></svg>
    <div class="abs" id="ml0" style="left:720px;top:640px;"><div style="position:absolute;left:42px;top:0;width:116px;height:116px;box-sizing:border-box;border:22px solid #8A8F99;border-bottom:none;border-radius:58px 58px 0 0;"></div><div class="cut" style="left:0;top:100px;"><div style="width:200px;height:150px;border-radius:18px;background:#E3B23C;"></div></div></div>
    <div class="cut" id="hammer" style="left:930px;top:520px;transform-origin:50% 100%;"><div style="position:relative;width:110px;height:230px;"><div style="position:absolute;left:44px;top:60px;width:22px;height:170px;background:#8A6A44;"></div><div style="position:absolute;left:0;top:10px;width:110px;height:60px;background:#5E6676;"></div></div></div>
    <div class="stampG" id="safe" style="left:250px;top:720px;font-size:52px;transform:rotate(-4deg);">锁：纹丝不动</div>
  </div>

  <!-- 80.5 纸板多米诺 -->
  <div class="scn" id="s12">
    <div class="sheet craft"></div>
    <div class="abs" id="s12t" style="left:80px;top:70px;transform:rotate(-2deg);white-space:nowrap;"></div>
    <div class="abs" style="left:90px;top:880px;width:1060px;height:34px;background:rgba(227,178,60,.85);transform:rotate(-0.6deg);"></div>
    <div class="abs dom" id="domA" style="left:300px;top:470px;"><div class="cut"><div style="width:150px;height:410px;background:#2D5DA8;display:flex;align-items:center;justify-content:center;"><span style="writing-mode:vertical-rl;transform:rotate(180deg);font-family:Anton;font-size:66px;color:#fff;letter-spacing:4px;">P = NP</span></div></div></div>
    <div class="abs dom" id="domB" style="left:560px;top:470px;"><div class="cut"><div style="width:150px;height:410px;background:#C89B5E;display:flex;align-items:center;justify-content:center;"><span style="writing-mode:vertical-rl;transform:rotate(180deg);font-family:Anton;font-size:66px;color:#16130F;letter-spacing:4px;">ETH</span></div></div></div>
    <div class="note" id="rule1" style="left:90px;top:190px;font-size:40px;transform:rotate(-2deg);background:#B7E3B0;">证明 P = NP → ETH 就倒</div>
    <div class="note" id="rule2" style="left:120px;top:310px;font-size:40px;transform:rotate(2deg);background:#F4B9B2;">推翻 ETH → <u>不代表</u> P = NP</div>
  </div>

  <!-- 93.2 密码安全 -->
  <div class="scn" id="s13">
    <div class="sheet news"></div>
    <div class="abs" id="s13t" style="left:80px;top:70px;transform:rotate(-2deg);white-space:nowrap;"></div>
    <div class="note" id="ifTag" style="left:110px;top:200px;font-size:44px;transform:rotate(-3deg);border:4px dashed #16130F;">假如 P = NP 真的成立……</div>
    <div id="mls"></div>
    <div class="abs mk" id="relyT" style="left:120px;top:830px;font-size:46px;">这些锁靠的是：<span style="color:var(--red);">“找答案很难”</span></div>
  </div>

  <!-- 101.3 最准确的说法：回到悬赏墙 -->
  <div class="scn" id="s14">
    <div class="sheet craft"></div>
    <div class="abs" id="s14t" style="left:80px;top:70px;transform:rotate(-2deg);white-space:nowrap;"></div>
    <div class="wp" id="f1" style="left:170px;top:330px;transform:rotate(-4deg) scale(1.3);"><div class="pp"><h4>悬赏</h4><div class="pic">?</div><div class="nm">P vs NP</div><div class="rw">$1,000,000</div></div><div class="tape" style="left:45px;top:-14px;"></div></div>
    <div class="wp" id="f2" style="left:700px;top:340px;transform:rotate(3deg) scale(1.3);"><div class="pp"><h4>假设</h4><div class="pic">ETH</div><div class="nm">指数时间假设</div><div class="rw" style="color:#5A5246;font-size:24px;">计算难度</div></div><div class="tape" style="left:45px;top:-14px;"></div></div>
    <div class="stampR" id="f2s" style="left:620px;top:470px;font-size:46px;transform:rotate(-12deg);z-index:3;">推翻（OpenAI 称）</div>
    <div class="note" id="f1n" style="left:90px;top:840px;font-size:46px;transform:rotate(-3deg);background:#F4B9B2;">P vs NP：仍然没有答案</div>
  </div>

  <!-- 109.1 三个词（贴纸卡） -->
  <div class="scn" id="s15">
    <div class="sheet graph"></div>
    <div class="abs" id="s15t" style="left:80px;top:70px;transform:rotate(-2deg);white-space:nowrap;"></div>
    <div class="card" id="r1" style="left:90px;top:280px;width:340px;height:440px;transform:rotate(-4deg);"><div class="abs" style="left:0;top:90px;width:340px;text-align:center;font-family:Anton;font-size:150px;color:var(--blue);line-height:1;">P</div><div class="abs mk" style="left:0;top:270px;width:340px;text-align:center;font-size:50px;">找答案快</div></div>
    <div class="card" id="r2" style="left:450px;top:300px;width:340px;height:440px;transform:rotate(3deg);"><div class="abs" style="left:0;top:90px;width:340px;text-align:center;font-family:Anton;font-size:150px;color:var(--green);line-height:1;">NP</div><div class="abs mk" style="left:0;top:270px;width:340px;text-align:center;font-size:50px;">查答案快</div></div>
    <div class="card" id="r3" style="left:810px;top:280px;width:340px;height:440px;transform:rotate(-2deg);"><div class="abs" style="left:0;top:90px;width:340px;text-align:center;font-family:Anton;font-size:150px;color:var(--red);line-height:1;">ETH</div><div class="abs mk" style="left:0;top:270px;width:340px;text-align:center;font-size:50px;">题越大越慢</div><div class="abs mk" style="left:0;top:340px;width:340px;text-align:center;font-size:28px;color:#5A5246;">OpenAI 称推翻的是它</div></div>
  </div>

  <!-- 113.7 营销号 -->
  <div class="scn" id="s16">
    <div class="np" id="cp1" style="left:90px;top:120px;width:620px;height:auto;transform:rotate(-4deg);"><span style="font-size:22px;">某营销号 · 10万+</span><b style="font-size:62px;margin-top:8px;"><span style="color:var(--red);">震惊！</span>AI 破解世纪难题</b></div>
    <div class="np" id="cp2" style="left:430px;top:360px;width:600px;height:auto;transform:rotate(3deg);"><span style="font-size:22px;">某某科技 · 头条</span><b style="font-size:62px;margin-top:8px;">P = NP 被证明了！</b></div>
    <div class="np" id="cp3" style="left:120px;top:560px;width:640px;height:auto;transform:rotate(-2deg);"><span style="font-size:22px;">转发 5.6 万</span><b style="font-size:62px;margin-top:8px;">全世界密码<span style="color:var(--red);">全部失效</span></b></div>
    <svg class="big"><ellipse id="mark" cx="560" cy="470" rx="470" ry="380" fill="none" stroke="#D7262C" stroke-width="12" stroke-linecap="round" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000" transform="rotate(-6 560 470)"/></svg>
    <div class="stampR" id="stampF" style="left:600px;top:430px;font-size:130px;transform:rotate(-12deg);background:rgba(255,255,255,.75);border-width:9px;">夸大</div>
    <div class="abs" id="ransom" style="left:110px;top:900px;white-space:nowrap;"></div>
  </div>

  <div id="confs" style="position:absolute;inset:0;z-index:90;pointer-events:none;"></div>
  <!-- presenter -->
  <div id="hostwrap"><div id="bord"></div><div id="frame"><video id="host" class="clip" src="assets/host.mp4" muted playsinline data-start="0" data-duration="117.8" data-track-index="3"></video></div><div id="ring"></div>
    <div class="tape" id="tp1" style="left:-50px;top:-20px;transform:rotate(-30deg);"></div><div class="tape" id="tp2" style="right:-50px;top:-20px;transform:rotate(30deg);"></div></div>
</div>
</div>
<style>
#digits b { width:84px; height:120px; background:#fff; display:flex; align-items:center; justify-content:center; font-family:"Anton"; font-weight:400; font-size:90px; color:var(--ink); box-shadow:0 4px 0 rgba(0,0,0,.25); }
.dom { width:150px; height:410px; transform-origin:100% 100%; } .dom .cut { left:0; top:0; }
</style>
<script>
(function(){
  const DUR=117.8;
  const $=id=>document.getElementById(id), mk=(t,c)=>{const e=document.createElement(t); if(c) e.className=c; return e;};
  const NS='http://www.w3.org/2000/svg', sv=(tag,a,parent)=>{const e=document.createElementNS(NS,tag); for(const k in a) e.setAttribute(k,a[k]); if(parent) parent.appendChild(e); return e;};
  let rs=9; const rnd=()=>{rs=(rs*1664525+1013904223)>>>0; return rs/4294967296;};
  const pad4=n=>String(Math.floor(n)%10000).padStart(4,'0');
  // ransom-letter words: every glyph its own scrap
  const PAL=[['#16130F','#fff'],['#fff','#16130F'],['#D7262C','#fff'],['#E3B23C','#16130F'],['#EFE8DA','#D7262C'],['#16130F','#E3B23C'],['#9FD3F0','#16130F']];
  let pi=0; const RZ=(id,txt,size,font)=>{ [...txt].forEach(ch=>{ if(ch===' '){ $(id).appendChild(document.createTextNode(' ')); return; } const s=mk('span','rz'); s.textContent=ch; const p=PAL[pi++%PAL.length]; s.style.background=p[0]; s.style.color=p[1]; s.style.fontSize=size+'px'; if(font) s.style.fontFamily=font; s.style.transform='rotate('+((rnd()-0.5)*8).toFixed(1)+'deg)'; $(id).appendChild(s); }); };
  RZ('ttl','七道世纪难题',96); RZ('xb','小白也能听懂',80); RZ('ttsd','聊得头头是道！',84); RZ('l5t','拿一把密码锁举例',64); RZ('s6t','简单说',64);
  RZ('s7t','P vs NP 问的是',60,'Marker'); RZ('scaryT','名字好吓人！',84); RZ('s9t','题目越大 计算量暴涨',60); RZ('kT1','1 把钥匙开 1 把锁',60); RZ('kT2','1000 把钥匙配 1000 把锁？',56);
  RZ('s11t','更快 ≠',64); RZ('s12t','它和 P vs NP 的关系',60); RZ('s13t','为什么扯到密码安全',60); RZ('s14t','最准确的说法',64); RZ('s15t','三个词 一次分清',64); RZ('ransom','别被营销号骗了',80);
  { const q=$('bigq'); [['P',0],[' ',0],['=',1],[' ',0],['N',2],['P',3],[' ',0],['?',4]].forEach(([c,k])=>{ if(c===' '){ q.appendChild(document.createTextNode(' ')); return; } const s=mk('span','rz'); s.textContent=c; const p=PAL[(k*2+1)%PAL.length]; s.style.background=p[0]; s.style.color=p[1]; s.style.fontFamily='Anton'; s.style.fontSize='300px'; s.style.padding='0 40px'; s.style.margin='0 14px'; s.style.transform='rotate('+((k%2?3:-4))+'deg)'; if(c==='=') s.id='eqs'; q.appendChild(s); }); }
  // seven wanted posters
  const NM=['庞加莱猜想','黎曼猜想','杨-米尔斯','P vs NP','纳维-斯托克斯','霍奇猜想','BSD 猜想'];
  const PS=[[80,290,-5],[310,310,3],[540,285,-2],[768,548,3],[770,300,4],[150,640,3],[390,660,-4]];
  NM.forEach((nm,i)=>{ const [x,y,r]=PS[i]; const w=mk('div','wp'); w.id='wp'+i; w.style.left=x+'px'; w.style.top=y+'px'; if(i===3) w.style.zIndex=2;
    w.innerHTML='<div class="pp"><h4>悬赏</h4><div class="pic">?</div><div class="nm">'+nm+'</div><div class="rw">$1,000,000</div></div><div class="tape" style="left:45px;top:-14px;transform:rotate('+(r*2)+'deg);"></div>'+(i===0?'<div class="stampG" id="solved" style="left:22px;top:120px;transform:rotate(-16deg);">已解决</div>':'');
    $('wps').appendChild(w); });
  // red strings on the clue board
  { const C=[620,470], PINS=[[245,150],[245,640],[970,140],[990,660]];
    PINS.forEach((p,i)=>{ const mx=(p[0]+C[0])/2, my=(p[1]+C[1])/2+40; sv('path',{id:'st'+i,d:'M'+p[0]+' '+p[1]+' Q'+mx+' '+my+' '+C[0]+' '+C[1],pathLength:1000,'stroke-dasharray':1000,'stroke-dashoffset':1000},$('strings')); }); }
  // paper bar chart + marker curves
  { const g=$('chart'), O=[180,900];
    sv('path',{d:'M'+O[0]+' '+O[1]+' L1150 '+(O[1]+4),stroke:'#16130F','stroke-width':6,'stroke-linecap':'round',fill:'none'},g);
    sv('path',{d:'M'+O[0]+' '+O[1]+' L'+(O[0]-3)+' 170',stroke:'#16130F','stroke-width':6,'stroke-linecap':'round',fill:'none'},g);
    const BX=[300,520,740,960], BH=[8,36,170,720], LB=['规模 10','规模 20','规模 30','规模 40'], VL=['1 千次','100 万次','10 亿次','1 万亿次'], COL=['#9FD3F0','#2D5DA8','#E3B23C','#D7262C'];
    BX.forEach((x,i)=>{ sv('rect',{id:'bar'+i,x:x,y:O[1]-BH[i],width:120,height:BH[i],fill:COL[i],style:'filter:drop-shadow(0 6px 6px rgba(40,25,10,.35))'},g);
      const a=sv('text',{id:'bl'+i,x:x+60,y:950,'text-anchor':'middle','font-size':32,'font-family':'Marker',fill:'#16130F'},g); a.textContent=LB[i];
      const b=sv('text',{id:'bv'+i,x:i===3?x-20:x+60,y:i===3?330:O[1]-BH[i]-24,'text-anchor':i===3?'end':'middle','font-size':i===3?64:44,'font-family':'Marker',fill:i===3?'#D7262C':'#16130F'},g); b.textContent=VL[i]; });
    sv('path',{id:'cvOld',d:'M240 898 C 520 896, 700 880, 800 730 S 1000 300, 1020 170',fill:'none',stroke:'#D7262C','stroke-width':10,'stroke-linecap':'round',pathLength:1000,'stroke-dasharray':1000,'stroke-dashoffset':1000},g);
    sv('path',{id:'cvAI',d:'M240 899 C 560 898, 720 890, 800 830 S 1000 560, 1080 420',fill:'none',stroke:'#2D5DA8','stroke-width':10,'stroke-linecap':'round',pathLength:1000,'stroke-dasharray':1000,'stroke-dashoffset':1000},g);
    const lo=sv('text',{id:'cvOldL',x:1040,y:190,'font-size':36,'font-family':'Marker',fill:'#D7262C',opacity:0},g); lo.textContent='原来以为的';
    const la=sv('text',{id:'cvAIL',x:1090,y:410,'font-size':36,'font-family':'Marker',fill:'#2D5DA8',opacity:0},g); la.textContent='AI 新解法'; }
  // keys and locks with red yarn
  { const g=$('keys');
    const KEY=(x,y,s)=>`<g transform="translate(${x} ${y}) scale(${s})" style="filter:drop-shadow(0 3px 2px rgba(40,25,10,.4))"><circle cx="0" cy="0" r="12" fill="none" stroke="#E3B23C" stroke-width="7"/><path d="M12 0 H40 M30 0 V9 M38 0 V9" stroke="#E3B23C" stroke-width="7" fill="none"/></g>`;
    const LCK=(x,y,s)=>`<g transform="translate(${x} ${y}) scale(${s})" style="filter:drop-shadow(0 3px 2px rgba(40,25,10,.4))"><path d="M-9 -2 V-10 a9 9 0 0 1 18 0 V-2" fill="none" stroke="#8A8F99" stroke-width="5"/><rect x="-14" y="-3" width="28" height="22" rx="3" fill="#2D5DA8"/></g>`;
    let h='<g id="one">'+KEY(300,560,3)+LCK(860,560,3.2)+'<path id="oneL" d="M440 560 C560 540 680 580 800 560" stroke="#D7262C" stroke-width="7" fill="none" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000"/><text id="oneOk" x="620" y="500" text-anchor="middle" font-size="110" font-family="Marker" fill="#2F6B3A" opacity="0">✓</text></g><g id="many" opacity="0">';
    const KP=[], LP=[];
    for(let r=0;r<11;r++) for(let c=0;c<6;c++){ const x=110+c*64, y=230+r*62; KP.push([x+38,y]); h+=KEY(x,y,0.95); }
    for(let r=0;r<11;r++) for(let c=0;c<6;c++){ const x=690+c*64, y=230+r*62; LP.push([x,y]); h+=LCK(x,y,1.05); }
    h+='</g><g id="tangle">';
    for(let i=0;i<110;i++){ const a=KP[Math.floor(rnd()*KP.length)], b=LP[Math.floor(rnd()*LP.length)]; const mx=(a[0]+b[0])/2+(rnd()-0.5)*80, my=(a[1]+b[1])/2+(rnd()-0.5)*120;
      h+=`<path class="tg" d="M${a[0]} ${a[1]} Q${mx} ${my} ${b[0]-16} ${b[1]}" stroke="${i%3?'rgba(215,38,44,.7)':'rgba(22,19,15,.55)'}" stroke-width="2.6" fill="none" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000"/>`; }
    g.innerHTML=h+'</g><text id="qq" x="560" y="660" text-anchor="middle" font-family="Anton" font-size="300" fill="#D7262C" opacity="0" style="filter:drop-shadow(5px 0 0 #fff) drop-shadow(-5px 0 0 #fff) drop-shadow(0 5px 0 #fff) drop-shadow(0 -5px 0 #fff)">?</text>'; }
  // three cardboard padlocks
  ['银行','通信','钱包'].forEach((n,i)=>{ const d=mk('div','abs'); d.id='ml'+(i+1); d.style.left=(130+i*330)+'px'; d.style.top='380px';
    d.innerHTML='<div class="sh" style="position:absolute;left:42px;top:0;width:116px;height:116px;box-sizing:border-box;border:22px solid #8A8F99;border-bottom:none;border-radius:58px 58px 0 0;"></div><div class="cut" style="left:0;top:100px;"><div style="width:200px;height:160px;border-radius:18px;background:#E3B23C;display:flex;align-items:center;justify-content:center;font-family:Marker;font-size:48px;color:#16130F;">'+n+'</div></div><div class="note ev" style="left:-10px;top:250px;font-size:30px;padding:10px 16px;background:#F7E27A;transform:rotate(-6deg);">需重新评估</div>';
    $('mls').appendChild(d); });
  // paper confetti
  const CONF=[]; const conf=(t,x,y,n=26)=>{ for(let i=0;i<n;i++){ const c=mk('div','conf'); c.style.left=x+'px'; c.style.top=y+'px'; c.style.background=['#D7262C','#E3B23C','#2D5DA8','#fff','#16130F','#9FD3F0'][i%6]; c.style.opacity=0; $('confs').appendChild(c);
      const a=rnd()*6.283, sp=140+rnd()*260; CONF.push([c,t,Math.cos(a)*sp,Math.sin(a)*sp-120,rnd()*720]); } };

  const tl=gsap.timeline({paused:true});
  // presenter placements: F big photo · R right photo · C circle top-right · O off. Only O when the page needs the whole screen.
  const HM={F:{x:1150,y:40,scale:1}, R:{x:1262,y:120,scale:0.84}, C:{x:1488,y:-19,scale:0.55}};
  const BIG='circle(1400px at 350px 489px)', SMALL='circle(330px at 350px 489px)';
  let hm='R';
  const host=(m,t,d=0.5)=>{
    if(m==='O'){ tl.to('#hostwrap',{x:'+=900',rotation:8,duration:0.3,ease:'steps(4)'},t); hm='O'; return; }
    if(hm==='O'){ tl.set('#hostwrap',{...HM[m],x:HM[m].x+900,rotation:8},t-0.01); tl.to('#hostwrap',{...HM[m],rotation:0,duration:0.3,ease:'steps(4)'},t); }
    else tl.to('#hostwrap',{...HM[m],duration:d,ease:'power3.inOut'},t);
    const circ=m==='C', was=hm==='C';
    if(circ&&!was){ tl.to('#frame',{clipPath:SMALL,duration:d,ease:'power3.inOut'},t); tl.to(['#bord','#tp1','#tp2'],{opacity:0,duration:d*0.4},t); tl.to('#ring',{opacity:1,duration:d*0.5},t+d*0.5); }
    if(!circ&&was){ tl.to('#ring',{opacity:0,duration:d*0.3},t); tl.to('#frame',{clipPath:BIG,duration:d,ease:'power3.inOut'},t); tl.to(['#bord','#tp1','#tp2'],{opacity:1,duration:d*0.5},t+d*0.5); }
    hm=m;
  };
  const BG=(id,t,on=true)=>tl.to(id,{opacity:on?1:0,duration:0.2,ease:'steps(2)'},t);
  const PUNCH=(t,s=1.12)=>tl.to('#host',{scale:s,duration:0.35,ease:'power3.out'},t);
  const SLAP=(sel,t,o={})=>tl.fromTo(sel,{opacity:0,y:o.y??-520,x:o.x??0,scale:o.s??1.25},{opacity:1,y:0,x:0,scale:o.e??1,duration:o.d??0.3,ease:'steps('+(o.n??4)+')',stagger:o.st??0},t);
  const STAMP=(sel,t,s=2.4)=>tl.fromTo(sel,{opacity:0,scale:s},{opacity:1,scale:1,duration:0.2,ease:'steps(3)'},t);
  const JOLT=(t,a=10)=>tl.fromTo('#world',{x:0,y:0},{keyframes:[{x:a,y:-a*0.6},{x:-a*0.7,y:a*0.4},{x:a*0.3,y:0},{x:0,y:0}],duration:0.25,ease:'steps(4)'},t);
  const DRAW=(sel,t,d=0.5,n=8,st=0)=>tl.to(sel,{strokeDashoffset:0,duration:d,ease:'steps('+n+')',stagger:st},t);
  const LETTERS=(id,t,gap=0.07)=>SLAP('#'+id+' .rz',t,{y:-160,n:2,d:0.12,st:gap});
  let cur=null, zc=1;
  const PAGE=(id,t)=>{ zc++; tl.set(id,{zIndex:zc,opacity:1},t-0.01); tl.fromTo(id,{y:-1150,rotation:-2},{y:0,rotation:0,duration:0.3,ease:'steps(4)'},t); if(cur){ const c=cur; tl.set(c,{opacity:0},t+0.32); } cur=id; };
  gsap.set('#hostwrap',HM.R);

  // ===== 0.0 七道悬赏百万美金的世纪难题
  tl.set('#s1',{opacity:1,zIndex:1},0); cur='#s1';
  gsap.set(['#prize','#one','#oai'],{opacity:0});
  SLAP('#np1',0.0,{y:300,n:3,d:0.25});
  SLAP('#ttl .rz:nth-child(-n+2)',0.05,{y:-200,n:3,d:0.2,st:0.18});
  [0,1,2,4,5,6,3].forEach((k,i)=>{ SLAP('#wp'+k,0.25+i*0.2,{y:-560,x:(i%2?80:-80),n:4,d:0.28}); JOLT(0.25+i*0.2+0.28,4); });
  SLAP('#prize',@{prize},{y:300,n:3,d:0.25});
  SLAP('#ttl .rz:nth-child(n+3)',@{century},{y:-200,n:3,d:0.18,st:0.12});
  STAMP('#solved',@{onlyone}); JOLT(@{onlyone+0.2},12); conf(@{onlyone+0.1},180,420);
  tl.to(['#wp1','#wp2','#wp3','#wp4','#wp5','#wp6'],{filter:'saturate(.6) brightness(.82)',duration:0.2,ease:'steps(2)'},@{onlyone+0.1});
  SLAP('#one',@{onlyone+0.2},{y:300,n:3,d:0.25});
  tl.to('#wp3',{scale:1.3,filter:'none',duration:0.3,ease:'steps(3)'},@{days+0.2});
  DRAW('#ring1',@{oai1-0.1},0.5,8);
  SLAP('#oai',@{oai1+0.2},{y:-300,x:-200,n:4,d:0.3}); JOLT(@{oai1+0.5},10); PUNCH(@{oai1});

  // ===== 6.7 全世界的密码银行国防地基
  PAGE('#s2',@{world-0.05}); PUNCH(@{world},1.0);
  [['pw',0],['bank',1],['def',2],['base',3]].forEach(([c,i])=>{ });
  SLAP('#ic0',@{pw},{y:-300,n:3,d:0.22,s:1.4}); STAMP('#pn0',@{pw+0.2},1.8); DRAW('#st0',@{pw+0.25},0.3,5); SLAP('#lb0',@{pw+0.15},{y:60,n:2,d:0.15});
  SLAP('#ic1',@{bank},{y:-300,n:3,d:0.22,s:1.4}); STAMP('#pn1',@{bank+0.2},1.8); DRAW('#st1',@{bank+0.25},0.3,5); SLAP('#lb1',@{bank+0.15},{y:60,n:2,d:0.15});
  SLAP('#ic2',@{def},{y:-300,n:3,d:0.22,s:1.4}); STAMP('#pn2',@{def+0.2},1.8); DRAW('#st2',@{def+0.25},0.3,5); SLAP('#lb2',@{def+0.15},{y:60,n:2,d:0.15});
  SLAP('#ic3',@{base},{y:-300,n:3,d:0.22,s:1.4}); STAMP('#pn3',@{base+0.2},1.8); DRAW('#st3',@{base+0.25},0.3,5); SLAP('#lb3',@{base+0.15},{y:60,n:2,d:0.15});
  SLAP('#relT',@{related},{y:200,n:3,d:0.25}); JOLT(@{related+0.25},14); PUNCH(@{related},1.1);
  // 11.7 two questions as sticky notes on the board
  SLAP('#q1',@{what-0.1},{y:-300,x:-100,n:3,d:0.25}); SLAP('#q2',@{what2},{y:-300,x:100,n:3,d:0.25}); PUNCH(@{what},1.0);

  // ===== 14.6 小白也能听懂 — he goes big, the page turns pink
  host('F',@{easy-0.2},0.5); BG('#bgPink',@{easy-0.2}); PUNCH(@{easy},1.1);
  PAGE('#s3',@{easy-0.1});
  LETTERS('xb',@{easy});
  SLAP(['#tbl'],@{easy+0.3},{y:300,n:3,d:0.25}); SLAP('#g1',@{easy+0.5},{y:300,n:3,d:0.25}); SLAP('#g2',@{easy+0.7},{y:300,n:3,d:0.25});
  SLAP('#bub1',@{date},{y:-200,n:3,d:0.2}); tl.to('#g1',{y:-14,duration:0.1,yoyo:true,repeat:5,ease:'steps(1)'},@{date});
  STAMP('#wow',@{dinner},1.8);
  LETTERS('ttsd',@{chat},0.05); JOLT(@{chat+0.3},16); conf(@{chat+0.2},500,820,34); PUNCH(@{chat},1.0);

  // ===== 19.9 P = NP ?  the whole screen
  PAGE('#s4',@{isp}); host('O',@{isp});
  SLAP('#bigq .rz',@{isp+0.1},{y:-400,n:3,d:0.2,st:0.1}); JOLT(@{isp+0.7},14);
  SLAP('#bigsub',@{neq},{y:100,n:2,d:0.15});
  BG('#bgPink',@{lock-0.4},false);

  // ===== 24.5 一把锁
  host('R',@{lock-0.3}); PAGE('#s5',@{lock-0.3});
  LETTERS('l5t',@{lock-0.2});
  gsap.set(['#sheetW','#tagFast','#tagLong','#clock'],{opacity:0});
  SLAP('#slipN',@{give+0.3},{y:-300,x:-200,n:3,d:0.25});
  tl.to('#slipN',{x:160,y:340,scale:0.4,opacity:0,duration:0.3,ease:'steps(3)'},@{input});
  tl.to('#shk',{y:-80,duration:0.2,ease:'steps(2)'},@{open}); tl.to('#shk',{rotation:-28,duration:0.25,ease:'steps(3)'},@{open+0.2});
  conf(@{open},370,560);
  STAMP('#tagFast',@{fast-0.3},2); JOLT(@{fast-0.1},8);
  tl.to('#tagFast',{opacity:0,duration:0.1},@{noone});
  tl.to('#shk',{y:0,rotation:0,duration:0.25,ease:'steps(3)'},@{noone});
  SLAP('#sheetW',@{noone+0.3},{y:-600,n:4,d:0.3,s:1});
  STAMP('#tagLong',@{long-0.1},2); JOLT(@{long+0.1},10);
  SLAP('#clock',@{long},{y:200,n:2,d:0.2}); tl.fromTo('#hand',{rotation:0},{rotation:2160,duration:2.4,ease:'steps(48)'},@{long});

  // ===== 37.8 P / NP
  PAGE('#s6',@{simple-0.2}); LETTERS('s6t',@{simple-0.1});
  SLAP('#cP',@{simple+0.3},{y:-600,x:-80,n:4,d:0.3}); SLAP('#cNP',@{simple+0.5},{y:-600,x:80,n:4,d:0.3});
  tl.to('#cNP',{opacity:0.45,duration:0.1},@{simple+1.2});
  tl.to('#cP',{scale:1.05,duration:0.2,ease:'steps(2)'},@{pfind-0.3});
  tl.to('#cP',{opacity:0.45,scale:1,duration:0.15},@{np}); tl.to('#cNP',{opacity:1,scale:1.05,duration:0.2,ease:'steps(2)'},@{np});
  tl.to(['#cP','#cNP'],{opacity:1,scale:1,duration:0.15},@{check.end});

  // ===== 44.8 the question as two hand-drawn circles
  PAGE('#s7',@{vs-1.2}); LETTERS('s7t',@{vs-1.1},0.04);
  gsap.set(['#vlNP','#vlP','#vq','#opt1','#opt2'],{opacity:0});
  DRAW('#vNP',@{vs-0.9},0.6,10); SLAP('#vlNP',@{vs-0.4},{y:40,n:2,d:0.15});
  DRAW('#vP',@{vs-0.3},0.5,8); SLAP('#vlP',@{vs},{y:40,n:2,d:0.15});
  tl.to('#vNP',{attr:{'stroke-width':14},duration:0.15,yoyo:true,repeat:3,ease:'steps(1)'},@{easycheck});
  tl.to('#vP',{attr:{rx:330,ry:310,cy:600},duration:1.0,ease:'steps(8)',yoyo:true,repeat:1,repeatDelay:0.3},@{alsoall});
  tl.to('#vlP',{y:-100,duration:1.0,ease:'steps(8)',yoyo:true,repeat:1,repeatDelay:0.3},@{alsoall});
  STAMP('#vq',@{alsoall+0.4},2);
  SLAP('#opt1',@{findfast},{y:-300,n:3,d:0.22}); SLAP('#opt2',@{findfast+0.35},{y:-300,n:3,d:0.22});

  // ===== 52.4 ETH: another poster
  PAGE('#s8',@{other-1.4});
  gsap.set(['#e2','#scaryT'],{opacity:0});
  SLAP('#e1',@{other-1.2},{y:-500,n:4,d:0.28,e:1.25}); SLAP('#e1n',@{other-0.8},{y:100,n:2,d:0.15});
  tl.to(['#e1','#e1n'],{filter:'saturate(.5) brightness(.85)',duration:0.15},@{other});
  SLAP('#e2',@{other},{y:-700,x:200,n:5,d:0.35}); JOLT(@{other+0.35},10);
  host('F',@{scary-0.3},0.5); BG('#bgRed',@{scary-0.3}); PUNCH(@{scary},1.12);
  tl.to(['#e1','#e1n'],{opacity:0,duration:0.1},@{scary-0.3});
  tl.to('#e2',{x:-460,y:120,rotation:-6,duration:0.3,ease:'steps(3)'},@{scary-0.3});
  tl.to('#s8 .sheet',{opacity:0,duration:0.1},@{scary-0.3});
  tl.set('#scaryT',{opacity:1},@{scary-0.15}); LETTERS('scaryT',@{scary-0.1},0.05);
  tl.to('#ethName',{keyframes:[{x:-10,rotation:-3},{x:10,rotation:3},{x:-8,rotation:-2},{x:8,rotation:2},{x:0,rotation:0}],duration:0.5,ease:'steps(5)'},@{scary+0.2});
  BG('#bgRed',@{plain-0.2},false);

  // ===== 58.5 computation explodes
  host('R',@{plain-0.2}); PUNCH(@{plain},1.0);
  PAGE('#s9',@{plain-0.1}); LETTERS('s9t',@{plain},0.04);
  gsap.set(['#stampETH','#gapTag','#stillTag'],{opacity:0});
  ['#bar0','#bar1','#bar2','#bar3'].forEach((b,i)=>{ const t=i===0?@{scale}:i===1?@{scale+0.5}:i===2?@{grow}:@{grow+0.6};
    tl.fromTo(b,{scaleY:0,transformOrigin:'50% 100%'},{scaleY:1,duration:i===3?0.6:0.3,ease:'steps('+(i===3?8:3)+')'},t);
    tl.fromTo('#bv'+i,{opacity:0},{opacity:1,duration:0.1},t+(i===3?0.6:0.3)); tl.fromTo('#bl'+i,{opacity:0},{opacity:1,duration:0.1},t); });
  JOLT(@{grow+1.2},14); conf(@{grow+1.2},1020,200,30);

  // ===== 62.3 keys and locks
  PAGE('#s10',@{onekey-0.1}); LETTERS('kT1',@{onekey},0.04);
  gsap.set('#kT2',{opacity:0});
  DRAW('#oneL',@{onekey+0.5},0.4,6); STAMP('#oneOk',@{onekey+1.0},2);
  tl.to(['#one','#kT1'],{opacity:0,duration:0.1},@{thousand});
  tl.set('#kT2',{opacity:1},@{thousand}); LETTERS('kT2',@{thousand},0.03);
  tl.to('#many',{opacity:1,duration:0.1},@{thousand+0.1});
  DRAW('.tg',@{thousand+0.6},0.3,4,0.03);
  host('F',@{howlong-0.2},0.5); BG('#bgYel',@{howlong-0.2}); PUNCH(@{howlong},1.12); tl.fromTo('#yelRays',{rotation:0},{rotation:20,duration:1.6,ease:'steps(10)'},@{howlong-0.2});
  tl.to('#s10 .sheet',{opacity:0.0,duration:0.1},@{howlong-0.2});
  STAMP('#qq',@{howlong+0.3},2.4); JOLT(@{howlong+0.5},12);
  BG('#bgYel',@{claim-0.2},false);

  // ===== 69.3 the AI curve, back on the chart page
  host('R',@{claim-0.2}); PUNCH(@{claim},1.0);
  PAGE('#s9',@{claim}); tl.set('#s9t',{opacity:0},@{claim});
  tl.to(['#bar0','#bar1','#bar2','#bar3','#bv0','#bv1','#bv2','#bv3'],{opacity:0.3,duration:0.1},@{claim});
  DRAW('#cvOld',@{claim+0.2},0.6,10); tl.to('#cvOldL',{opacity:1,duration:0.1},@{claim+0.8});
  DRAW('#cvAI',@{faster},0.7,10); tl.to('#cvAIL',{opacity:1,duration:0.1},@{faster+0.7});
  STAMP('#stampETH',@{overturn}); JOLT(@{overturn+0.2},12); conf(@{overturn+0.1},500,230,30);
  SLAP('#gapTag',@{before},{y:-200,n:3,d:0.2}); SLAP('#stillTag',@{before+0.8},{y:-200,n:3,d:0.2});

  // ===== 76.3 faster is not
  PAGE('#s11',@{notall-0.1}); LETTERS('s11t',@{notall-0.1});
  gsap.set(['#ne2','#ml0','#hammer','#safe'],{opacity:0});
  SLAP('#ne1',@{notall},{y:-300,n:3,d:0.22}); DRAW('#hit1',@{notall.end-0.2},0.3,5);
  SLAP('#ne2',@{notpw-0.1},{y:-300,n:3,d:0.22}); SLAP('#ml0',@{notpw-0.1},{y:300,n:3,d:0.22});
  tl.fromTo('#hammer',{opacity:0,rotation:50},{opacity:1,rotation:50,duration:0.1},@{notpw});
  tl.to('#hammer',{rotation:-35,duration:0.15,ease:'steps(2)'},@{notpw+0.35}); tl.to('#hammer',{rotation:30,duration:0.25,ease:'steps(3)'},@{notpw+0.5});
  JOLT(@{notpw+0.5},10);
  STAMP('#safe',@{crack+0.3},2); DRAW('#hit2',@{crack.end-0.6},0.3,5);

  // ===== 80.5 cardboard dominoes
  PAGE('#s12',@{rel-0.2}); LETTERS('s12t',@{rel-0.1},0.04);
  gsap.set(['#rule1','#rule2'],{opacity:0});
  SLAP(['#domA','#domB'],@{rel+0.2},{y:-500,n:3,d:0.25,st:0.15});
  tl.to('#domA',{rotation:16,duration:0.3,ease:'steps(3)'},@{alsofast});
  tl.to('#domB',{rotation:86,duration:0.4,ease:'steps(4)'},@{alsofast+0.3});
  tl.to('#domA',{rotation:56,duration:0.4,ease:'steps(4)'},@{alsofast+0.3});
  JOLT(@{alsofast+0.7},12); conf(@{alsofast+0.7},900,860,24);
  SLAP('#rule1',@{ethdown},{y:-200,n:3,d:0.2});
  tl.to(['#domA','#domB'],{rotation:0,duration:0.3,ease:'steps(3)'},@{but-0.2});
  tl.to('#rule1',{opacity:0.45,duration:0.1},@{but});
  tl.to('#domB',{rotation:86,duration:0.4,ease:'steps(4)'},@{but+0.5});
  tl.to('#domA',{keyframes:[{rotation:-3},{rotation:2},{rotation:0}],duration:0.4,ease:'steps(3)'},@{but+1.0});
  STAMP('#rule2',@{notmean},1.6); JOLT(@{notmean+0.2},12);
  host('F',@{understand-0.2},0.5); BG('#bgYel',@{understand-0.2}); PUNCH(@{understand},1.14);
  tl.to('#s12 .sheet',{opacity:0,duration:0.1},@{understand-0.2});
  tl.fromTo('#yelRays',{rotation:20},{rotation:34,duration:1,ease:'steps(8)'},@{understand-0.2});
  BG('#bgYel',@{why-0.2},false);

  // ===== 93.2 cryptography
  host('R',@{why-0.2}); PUNCH(@{why},1.0);
  PAGE('#s13',@{why-0.1}); LETTERS('s13t',@{why},0.04);
  gsap.set(['#ifTag','#relyT'],{opacity:0});
  SLAP(['#ml1','#ml2','#ml3'],@{why+0.3},{y:-400,n:3,d:0.22,st:0.15});
  STAMP('#ifTag',@{ifpnp},1.5);
  tl.to('#s13 .sh',{y:-60,duration:0.15,ease:'steps(2)',stagger:0.15},@{ifpnp+1.2});
  SLAP('#relyT',@{rely},{y:60,n:2,d:0.15});
  tl.fromTo('#s13 .ev',{opacity:0,scale:2},{opacity:1,scale:1,duration:0.2,ease:'steps(3)',stagger:0.2},@{reeval});

  // ===== 101.3 the accurate version
  PAGE('#s14',@{accurate-0.2}); LETTERS('s14t',@{accurate-0.1},0.05);
  gsap.set(['#f2s','#f1n'],{opacity:0});
  SLAP('#f1',@{accurate+0.2},{y:-500,n:4,d:0.28,e:1.75}); SLAP('#f2',@{oai2},{y:-500,n:4,d:0.28,e:1.75});
  STAMP('#f2s',@{important}); JOLT(@{important+0.2},10);
  SLAP('#f1n',@{noanswer-0.3},{y:200,n:3,d:0.2}); tl.to('#f1 .pic',{scale:1.25,duration:0.12,yoyo:true,repeat:3,ease:'steps(1)'},@{noanswer});

  // ===== 109.1 three words
  PAGE('#s15',@{sofar}); LETTERS('s15t',@{sofar+0.1},0.05);
  SLAP('#r1',@{three},{y:-600,x:-200,n:4,d:0.28}); SLAP('#r2',@{three+0.5},{y:-600,n:4,d:0.28}); SLAP('#r3',@{three+1.0},{y:-600,x:200,n:4,d:0.28});

  // ===== 113.7 marketing accounts
  host('F',@{said-0.2},0.5); PUNCH(@{fool},1.14);
  PAGE('#s16',@{said});
  ['#cp1','#cp2','#cp3'].forEach((c,i)=>SLAP(c,@{said+0.1}+i*0.5,{y:-600,x:(i%2?60:-60),n:5,d:0.42}));
  DRAW('#mark',@{fool-0.2},0.6,8);
  STAMP('#stampF',@{mkt-0.1}); JOLT(@{mkt+0.16},16); conf(@{mkt},780,520,40);
  SLAP('#ransom .rz',@{fool},{y:-60,n:3,d:0.18,st:0.09});

  // confetti
  CONF.forEach(([c,t,dx,dy,rot])=>{ tl.fromTo(c,{opacity:1,x:0,y:0,rotation:0},{x:dx,y:dy+420,rotation:rot,duration:1.1,ease:'steps(9)',immediateRender:false},t); tl.to(c,{opacity:0,duration:0.1},t+1.0); });

  // per-frame: lock digits, the 10,000-code sheet, = / ≠
  const LK=[0,1,2,3].map(i=>$('lk'+i)), cnt=$('tryCount'), eqs=$('eqs'), cv=$('codes'), cg=cv.getContext('2d');
  const RANK=new Float32Array(10000); for(let i=0;i<10000;i++) RANK[i]=rnd();
  const IN=@{input+0.1}, OPN=@{open-0.05}, NO=@{noone}, BR=@{noone+0.8}, BRE=@{simple}, NEQ=@{neq}, ENDG=@{lock-0.3};
  let lastN=-1;
  const paint=n=>{ if(n===lastN) return; lastN=n; cg.fillStyle='#FBF8F1'; cg.fillRect(0,0,460,460); const f=n/10000;
    for(let i=0;i<10000;i++){ const x=10+(i%100)*4.4, y=10+Math.floor(i/100)*4.4; cg.fillStyle=RANK[i]<f?'#D7262C':'#C9C1B0'; cg.fillRect(x,y,3.2,3.2); } };
  tl.to({},{duration:DUR,onUpdate(){ const t=tl.time();
    let code='0000';
    if(t>=IN&&t<NO){ code=''; const tgt='3815'; for(let i=0;i<4;i++){ const done=IN+(OPN-IN)*(i+1)/4; code+=t>=done?tgt[i]:String(Math.floor(t*12+i*3)%10); } }
    let n=0; if(t>=BR){ const p=Math.min(t,BRE)-BR; n=Math.floor(p*p*180+p*40); if(t<BRE) code=pad4(Math.floor(t*12)*137+n); }
    LK.forEach((el,i)=>{ el.textContent=code[i]; });
    cnt.textContent=n.toLocaleString('en-US'); paint(n);
    if(eqs) eqs.textContent=(t>=NEQ&&t<ENDG&&Math.floor((t-NEQ)/0.3)%2===1)?'≠':'=';
    $('fib').style.transform='translate('+(((Math.floor(t*12)*37)%5)-2)+'px,'+(((Math.floor(t*12)*53)%5)-2)+'px)';
  }},0);
  window.__timelines["main"]=tl;
})();
</script>
</body>
</html>
