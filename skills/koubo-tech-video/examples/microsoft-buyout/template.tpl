<!doctype html>
<html lang="zh">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=1920, height=1080" />
<title>微软主动离职 · 柳爷不迷糊</title>
<script src="assets/gsap.min.js"></script>
<style>
@font-face { font-family: "NSC"; src: url("assets/fonts/NotoSansSC.ttf"); font-weight: 100 900; }
@font-face { font-family: "Anton"; src: url("assets/fonts/Anton-Regular.ttf"); }
@font-face { font-family: "Geist"; src: url("assets/fonts/Geist.ttf"); font-weight: 100 900; }
@font-face { font-family: "GeistMono"; src: url("assets/fonts/GeistMono.ttf"); font-weight: 100 900; }
:root { --paper:#F4F2ED; --ink:#121417; --night:#0A0F1F; --blue:#2F6BFF; --coral:#FF4A2E; --hl:#FFD93B; --mute:#6B7080; }
body { margin:0; background:var(--night); font-family:"NSC", sans-serif; }
#root { position:relative; width:100%; height:100%; overflow:hidden; background:var(--night); }
.scene { position:absolute; inset:0; }
.bg { position:absolute; inset:0; z-index:1; }
.bg.dark { background: radial-gradient(1200px 700px at 50% 38%, #1B2A5C 0%, #0D1430 45%, #070A16 100%); }
.bg.light { background: radial-gradient(1400px 800px at 30% 20%, #FFFFFF 0%, #F4F2ED 55%, #E9E5DC 100%); }
.grain { position:absolute; inset:0; z-index:1; opacity:.6; background-image: radial-gradient(rgba(18,20,23,.07) 1.2px, transparent 1.3px); background-size: 28px 28px; }
.dark .grain, .grain.on-dark { background-image: radial-gradient(rgba(255,255,255,.05) 1.2px, transparent 1.3px); }
.back { z-index:2; }
.front { z-index:4; }
.abs { position:absolute; }
/* behind-the-host giant type */
.giant { position:absolute; left:0; right:0; top:300px; z-index:2; text-align:center; white-space:nowrap; font-weight:900; font-size:330px; line-height:1; letter-spacing:24px; color:#fff; }
.giant .c { color:var(--coral); } .giant .b { color:#6E9BFF; } .giant .y { color:var(--hl); }
.giant.sm { font-size:240px; top:340px; letter-spacing:16px; }
.giant.xs { font-size:190px; top:360px; letter-spacing:10px; }
.kicker { position:absolute; z-index:4; font-family:"GeistMono", monospace; font-size:24px; letter-spacing:4px; color:#9FB4FF; text-transform:uppercase; }
.title { position:absolute; z-index:4; font-weight:900; color:var(--ink); font-size:72px; line-height:1.15; letter-spacing:-1px; }
.label { position:absolute; z-index:4; font-weight:700; font-size:30px; color:var(--mute); }
.pill { position:absolute; z-index:4; padding:10px 26px; border-radius:999px; font-weight:800; font-size:40px; color:#fff; background:var(--coral); }
.card { position:absolute; z-index:4; border-radius:14px; overflow:hidden; box-shadow: 0 40px 80px rgba(10,15,31,.28), 0 6px 18px rgba(10,15,31,.18); background:#fff; }
.card img { display:block; width:100%; height:100%; object-fit:cover; }
.marker { position:absolute; background:rgba(255,217,59,.55); mix-blend-mode:multiply; transform-origin:0 50%; }
.ring { position:absolute; border:5px solid var(--coral); border-radius:10px; }
.num { font-family:"Anton", sans-serif; letter-spacing:1px; }

/* ---- v4: stage + rich right panels ---- */
#stage { position:absolute; inset:0; z-index:1; overflow:hidden; }
#floor { position:absolute; left:-600px; right:-600px; top:640px; height:900px; transform-origin:50% 0;
  background-image: linear-gradient(rgba(110,155,255,.22) 2px, transparent 2px), linear-gradient(90deg, rgba(110,155,255,.22) 2px, transparent 2px);
  background-size: 120px 120px; }
#floorFade { position:absolute; left:0; right:0; top:560px; height:520px; background:linear-gradient(180deg, #070A16 0%, rgba(7,10,22,0) 45%, rgba(7,10,22,.85) 100%); }
#glowA { position:absolute; left:900px; top:-260px; width:1200px; height:900px; border-radius:50%; background:radial-gradient(closest-side, rgba(47,107,255,.38), rgba(47,107,255,0)); }
#glowB { position:absolute; left:-300px; top:300px; width:900px; height:700px; border-radius:50%; background:radial-gradient(closest-side, rgba(255,74,46,.16), rgba(255,74,46,0)); }
#sweep { position:absolute; top:-200px; left:0; width:260px; height:1480px; z-index:8; background:linear-gradient(90deg, rgba(255,255,255,0), rgba(255,255,255,.55), rgba(255,255,255,0)); transform-origin:50% 50%; opacity:0; }
.hd { position:absolute; z-index:4; font-weight:900; font-size:96px; line-height:1.1; color:#fff; white-space:nowrap; letter-spacing:1px; }
.hd .c { color:var(--coral); } .hd .b { color:#6E9BFF; } .hd .y { color:var(--hl); }
.glass { position:absolute; z-index:4; border-radius:22px; background:linear-gradient(160deg, rgba(255,255,255,.14), rgba(255,255,255,.04)); border:1.5px solid rgba(255,255,255,.18); box-shadow:0 40px 90px rgba(0,0,0,.45), inset 0 1px 0 rgba(255,255,255,.25); }
.mail-h { position:absolute; left:40px; top:34px; right:40px; display:flex; align-items:center; gap:22px; color:#DDE4FF; font-size:26px; font-weight:600; }
.mail-h .av { width:64px; height:64px; border-radius:50%; background:#2F6BFF; color:#fff; font-family:"Geist"; font-weight:800; font-size:26px; display:flex; align-items:center; justify-content:center; }
.mail-h small { display:block; font-size:20px; color:#8A93AD; font-weight:500; margin-top:4px; }
.mail-s { position:absolute; left:40px; top:132px; font-family:"Geist"; font-weight:800; font-size:44px; color:#fff; }
.mail-s span { font-family:"NSC"; font-weight:700; font-size:30px; color:#9FB4FF; margin-left:14px; }
.ln { position:absolute; left:40px; height:14px; border-radius:7px; background:rgba(255,255,255,.14); transform-origin:0 50%; }
.quote { position:absolute; left:40px; right:40px; font-family:"Geist"; font-weight:600; font-size:30px; color:#C9D3F5; font-style:italic; }
.stamp { position:absolute; z-index:5; padding:10px 34px; border:8px solid var(--coral); color:var(--coral); border-radius:16px; font-weight:900; font-size:96px; line-height:1.1; background:rgba(10,15,31,.35); }
.ncard { position:absolute; z-index:4; width:420px; height:250px; border-radius:22px; display:flex; flex-direction:column; justify-content:center; padding:0 40px; box-sizing:border-box; }
.ncard b { font-family:"Anton"; font-size:96px; line-height:1; }
.ncard span { font-weight:800; font-size:40px; margin-top:12px; color:#fff; }
.btn { position:absolute; z-index:5; height:96px; border-radius:18px; display:flex; align-items:center; justify-content:center; font-weight:900; font-size:38px; }
.rcpt { position:absolute; z-index:5; width:560px; border-radius:18px; background:#F4F2ED; color:var(--ink); padding:30px 36px; box-sizing:border-box; box-shadow:0 30px 70px rgba(0,0,0,.5); }
.rcpt div { display:flex; justify-content:space-between; font-size:28px; font-weight:700; padding:12px 0; border-bottom:2px dashed #CFCBC0; }
.rcpt div:last-child { border-bottom:none; }
#cursor { position:absolute; z-index:6; width:54px; height:54px; }
.note { position:absolute; z-index:4; width:120px; height:58px; border-radius:6px; background:linear-gradient(135deg,#E8473C,#B71C1C); box-shadow:0 6px 14px rgba(0,0,0,.45); border:2px solid rgba(255,230,200,.5); }
.ppl { position:absolute; z-index:4; display:grid; grid-template-columns:repeat(10, 52px); gap:18px; }
.ppl i { display:block; width:52px; height:52px; border-radius:50%; background:#3A4566; position:relative; }
.ppl i.chip { border-radius:10px; background:#2F6BFF; box-shadow:0 0 18px rgba(47,107,255,.8); }
#s1plane i { display:block; aspect-ratio:1; border-radius:50%; background:#1B2550; }
/* captions */
.cap { position:absolute; left:0; right:0; bottom:58px; z-index:6; display:flex; justify-content:center; }
.cap span.t { display:inline-block; max-width:1500px; padding:8px 26px; border-radius:12px; background:rgba(8,10,20,.62); color:#fff; font-weight:700; font-size:40px; line-height:1.25; letter-spacing:1px; }
.cap em { font-style:normal; color:var(--hl); }
/* host */
#hostwrap { position:absolute; left:0; top:0; width:1080px; height:1920px; z-index:3; transform-origin:0 0; }
#frame { position:absolute; inset:0; border-radius:44px; overflow:hidden; background:#111; box-shadow:0 0 0 6px rgba(255,255,255,.14), 0 60px 120px rgba(0,0,0,.45); }
#host { width:100%; height:100%; display:block; object-fit:cover; }
#ring { position:absolute; left:108px; top:290px; width:800px; height:800px; border-radius:50%; box-sizing:border-box; border:20px solid rgba(255,255,255,.92); box-shadow:0 0 0 14px rgba(47,107,255,.55), 0 30px 80px rgba(0,0,0,.5); opacity:0; }
.fr-top { position:absolute; left:48px; right:48px; top:40px; display:flex; justify-content:space-between; font-family:"GeistMono"; font-size:40px; letter-spacing:6px; color:rgba(255,255,255,.85); text-shadow:0 2px 8px rgba(0,0,0,.5); }
.fr-top i { display:inline-block; width:22px; height:22px; border-radius:50%; background:#FF3B30; margin-right:14px; vertical-align:middle; }
.fr-bot { position:absolute; left:48px; bottom:44px; font-size:44px; color:rgba(255,255,255,.85); font-weight:600; letter-spacing:2px; text-shadow:0 2px 8px rgba(0,0,0,.6); }
.fr-bot b { color:#fff; font-weight:900; }
/* duo type on both sides of the centred frame */
.duo { position:absolute; left:0; right:0; top:330px; height:260px; z-index:4; font-weight:900; font-size:200px; line-height:260px; color:#fff; white-space:nowrap; }
.duo .L { position:absolute; right:1290px; text-align:right; }
.duo .R { position:absolute; left:1290px; }
.duo.sm { font-size:150px; }
.duo .c { color:var(--coral); } .duo .b { color:#6E9BFF; } .duo .y { color:var(--hl); }
/* programme chrome */
#chap { position:absolute; left:44px; top:30px; z-index:7; font-family:"GeistMono"; font-size:20px; letter-spacing:3px; color:#8A93AD; }
#tc { position:absolute; right:44px; top:30px; z-index:7; font-family:"GeistMono"; font-size:20px; letter-spacing:3px; color:#8A93AD; }
#prog { position:absolute; left:0; bottom:0; height:5px; width:1920px; z-index:7; background:var(--blue); transform-origin:0 50%; }
/* dots */
#dots { position:absolute; left:120px; top:220px; width:620px; height:620px; z-index:4; display:grid; grid-template-columns:repeat(10, 1fr); gap:14px; }
#dots i { display:block; border-radius:50%; background:#D6D2C8; }
#dots i.on { background:var(--blue); }
/* bars */
.bar { position:absolute; bottom:250px; width:200px; z-index:4; transform-origin:50% 100%; border-radius:10px 10px 0 0; }
.barv { position:absolute; z-index:4; width:320px; text-align:center; font-family:"Anton"; font-size:84px; color:#fff; }
.barl { position:absolute; z-index:4; width:320px; text-align:center; font-weight:700; font-size:30px; color:#C9D3F5; }
/* split */
.half { position:absolute; top:0; bottom:0; width:960px; z-index:4; overflow:hidden; }
.half h2 { position:absolute; left:110px; top:120px; margin:0; font-weight:900; font-size:150px; line-height:1; }
.item { position:absolute; left:110px; font-weight:800; font-size:58px; line-height:1.2; }
.item small { display:block; font-weight:600; font-size:28px; opacity:.7; margin-top:8px; }
/* tiles */
#tiles { position:absolute; left:110px; top:250px; width:1040px; z-index:4; display:grid; grid-template-columns:repeat(8, 1fr); gap:16px; }
#tiles i { display:block; height:92px; border-radius:10px; background:#E2DED4; position:relative; }
#tiles i.lit { background:var(--coral); }
#tiles i.first { background:var(--blue); }
/* steps */
.step { position:absolute; left:150px; z-index:4; display:flex; align-items:center; gap:28px; }
.step b { width:74px; height:74px; border-radius:50%; background:var(--ink); color:#fff; font-family:"Anton"; font-size:40px; display:flex; align-items:center; justify-content:center; }
.step span { font-weight:900; font-size:64px; color:var(--ink); }
.step.hot b { background:var(--blue); }
/* gpu */
#gpu { position:absolute; left:700px; top:330px; width:520px; height:250px; z-index:4; border-radius:18px; background:linear-gradient(135deg,#1A2140,#0B1024); box-shadow:0 0 80px rgba(47,107,255,.55); }
#gpu .fan { position:absolute; top:35px; width:180px; height:180px; border-radius:50%; background:repeating-conic-gradient(#2A3566 0 18deg, #141B38 18deg 36deg); border:6px solid #3A4A8A; }
#salary { position:absolute; left:120px; top:360px; width:460px; height:210px; z-index:4; border-radius:14px; background:#fff; box-shadow:0 20px 50px rgba(0,0,0,.15); }
/* follow card */
#follow { position:absolute; left:40px; top:700px; width:620px; height:170px; z-index:4; border-radius:22px; background:rgba(255,255,255,.96); display:flex; align-items:center; gap:24px; padding:0 28px; box-sizing:border-box; box-shadow:0 30px 60px rgba(0,0,0,.35); }
#follow img { width:110px; height:110px; border-radius:50%; object-fit:cover; }
#follow .nm { white-space:nowrap; font-weight:900; font-size:44px; color:var(--ink); }
#follow .sub { white-space:nowrap; font-weight:600; font-size:24px; color:var(--mute); }
#followBtn { white-space:nowrap; margin-left:auto; padding:16px 30px; border-radius:14px; background:#FE2C55; color:#fff; font-weight:900; font-size:34px; }
</style>
</head>
<body>
<div id="root" data-composition-id="main" data-start="0" data-width="1920" data-height="1080" data-duration="115.75">

  <div id="bgD" class="bg dark"><div id="stage"><div id="glowA"></div><div id="glowB"></div><div id="floor"></div><div id="floorFade"></div></div></div>
  <div id="bgL" class="bg light" style="opacity:0"></div>
  <div id="grain" class="grain"></div>

  <audio id="vo" src="assets/vo.m4a" data-start="0" data-duration="115.75" data-track-index="9" data-volume="1"></audio>

  <div id="hostwrap"><div id="frame"><video id="host" class="clip" src="assets/host.mp4" muted playsinline data-start="0" data-duration="115.75" data-track-index="3"></video>
    <div class="fr-top"><span>CAM 01 · 柳爷不迷糊</span><span><i></i>REC</span></div></div><div id="ring"></div></div>

  <!-- 1 hook -->
  <section id="sc1" class="clip scene" data-start="0" data-duration="6.43" data-track-index="1">
    <div id="s1space" class="abs back" style="left:0;top:0;width:1920px;height:1080px;perspective:1000px;perspective-origin:60% 30%;">
      <div id="s1plane" style="position:absolute;left:380px;top:80px;width:1500px;height:1500px;display:grid;grid-template-columns:repeat(24,1fr);gap:16px;transform-style:preserve-3d;"></div>
    </div>
    <div id="s1scan" class="abs back" style="left:0;top:0;width:1920px;height:8px;background:linear-gradient(90deg,rgba(110,155,255,0),rgba(110,155,255,.9),rgba(110,155,255,0));box-shadow:0 0 30px rgba(110,155,255,.9);"></div>
    <div id="s1cnt" class="abs front" style="left:780px;top:560px;white-space:nowrap;">
      <div class="num" style="font-size:180px;line-height:1;color:#fff;"><span id="s1n">0</span></div>
      <div style="font-weight:900;font-size:46px;color:#fff;margin-top:6px;">名员工收到离职邀请 · <span style="color:var(--coral);">约 1/4</span></div></div>
    <div id="s1logo" class="abs front" style="left:1240px;top:150px;width:300px;height:300px;perspective:900px;">
      <i id="lg1" style="position:absolute;left:0;top:0;width:144px;height:144px;background:#F25022;"></i>
      <i id="lg2" style="position:absolute;left:156px;top:0;width:144px;height:144px;background:#7FBA00;"></i>
      <i id="lg3" style="position:absolute;left:0;top:156px;width:144px;height:144px;background:#00A4EF;"></i>
      <i id="lg4" style="position:absolute;left:156px;top:156px;width:144px;height:144px;background:#FFB900;"></i></div>
    <div id="s1k" class="kicker" style="left:780px;top:120px;">MICROSOFT · 2026.10.26</div>
    <div id="s1gr" class="hd" style="left:780px;top:170px;color:#FF2E4D;mix-blend-mode:screen;">这招挺阴</div>
    <div id="s1gb" class="hd" style="left:780px;top:170px;color:#2EE6FF;mix-blend-mode:screen;">这招挺阴</div>
    <div id="s1h1" class="hd" style="left:780px;top:170px;">这招<span class="c">挺阴</span></div>
    <div id="s1h2" class="hd" style="left:780px;top:170px;">中国企业<span class="c">千万别学</span></div>
    <div id="s1cam" class="abs front" style="left:0;top:0;width:1920px;height:1080px;">
      <div id="s1mail" class="glass" style="left:780px;top:340px;width:960px;height:430px;"><div class="mail-h"><div class="av">AC</div><div>Amy Coleman · 首席人事官<small>发给：约 60,000 名微软员工 · 2026.10.26</small></div></div>
      <div class="mail-s">Voluntary Exit Offer<span>自愿离职方案</span></div>
      <div class="ln" style="top:220px;width:760px;"></div><div class="ln" style="top:252px;width:690px;"></div><div class="ln" style="top:284px;width:720px;"></div>
        <div class="quote" style="top:330px;">“The Voluntary Exit Offer is new for us.”</div></div>
      <div id="s1stamp" class="stamp" style="left:1440px;top:640px;">挺阴</div>
    </div>
    <div id="s1c1" class="ncard glass" style="left:780px;top:380px;"><b style="color:#6E9BFF;">01</b><span>微软在干什么</span></div>
    <div id="s1c2" class="ncard glass" style="left:1240px;top:380px;"><b style="color:var(--coral);">02</b><span>跟你有什么关系</span></div>
  </section>

  <!-- 2 news -->
  <section id="sc2" class="clip scene" data-start="@{s2+0.03}" data-duration="@{s3-s2-0.07}" data-track-index="1">
    <div id="s2tc" class="card" style="left:220px;top:250px;width:980px;height:551px;"><img src="assets/img/news-tc.png" alt=""></div>
    <div id="s2cn" class="card" style="left:90px;top:160px;width:1150px;height:647px;"><img src="assets/img/news-cnbc.png" alt="">
      <div id="s2m" class="marker" style="left:187px;top:251px;width:426px;height:43px;"></div>
      <div id="s2m2" class="marker" style="left:187px;top:215px;width:660px;height:40px;"></div>
    </div>
    <div id="s2k" class="label" style="left:112px;top:110px;color:var(--ink);">2026.10.26 · CNBC / TechCrunch</div>
  </section>

  <!-- 3 dots -->
  <section id="sc3" class="clip scene" data-start="@{s3-0.04}" data-duration="@{s4-s3+0.01}" data-track-index="1">
    <canvas id="s3c" class="abs back" width="760" height="760" style="left:40px;top:150px;width:760px;height:760px;z-index:2;"></canvas>
    <div id="s3n" class="abs front" style="left:800px;top:220px;"><div class="num" style="font-size:150px;color:var(--ink);line-height:1;"><span id="s3cnt">0</span></div><div style="font-weight:800;font-size:36px;color:var(--ink);margin-top:10px;">人收到邀请</div></div>
    <div id="s3q" class="abs front" style="left:800px;top:470px;font-weight:900;font-size:64px;color:var(--blue);">≈ 全员 1/4</div>
    <div id="s3s" class="abs front" style="left:800px;top:600px;font-weight:900;font-size:52px;color:var(--ink);white-space:nowrap;">收到邀请 ≠ <span style="position:relative;color:var(--coral);">被裁<i id="s3x" style="position:absolute;left:-6px;right:-6px;top:50%;height:7px;background:var(--coral);transform-origin:0 50%;"></i></span></div>
    <div id="s3t" class="abs front" style="left:800px;top:720px;display:flex;gap:18px;align-items:center;font-weight:800;font-size:36px;color:var(--ink);white-space:nowrap;"><span style="background:var(--ink);color:#fff;padding:8px 18px;border-radius:10px;">12月初 答复</span><span style="color:var(--mute);">→</span><span style="background:var(--coral);color:#fff;padding:8px 18px;border-radius:10px;">12.31 离开</span></div>
  </section>

  <!-- 4 hook2 -->
  <section id="sc4" class="clip scene" data-start="@{s4-0.03}" data-duration="@{s5-s4+0.06}" data-track-index="1">
    <div id="s4h1" class="hd" style="left:780px;top:150px;">跟你<span class="b">没关系</span>？</div>
    <div id="s4h2" class="hd" style="left:780px;top:150px;">混得<span class="c">不行</span>了？</div>
    <div id="s4logo" class="abs front" style="left:790px;top:360px;width:150px;height:150px;display:grid;grid-template-columns:1fr 1fr;gap:8px;">
      <i style="background:#F25022;"></i><i style="background:#7FBA00;"></i><i style="background:#00A4EF;"></i><i style="background:#FFB900;"></i></div>
    <div id="s4tk" class="abs front" style="left:980px;top:372px;font-family:'Geist';font-weight:800;font-size:64px;color:#fff;">MSFT</div>
    <div id="s4tk2" class="abs front" style="left:982px;top:452px;font-family:'GeistMono';font-size:26px;color:#8A93AD;">业绩 · 两年走势？</div>
    <svg id="s4svg" class="abs front" style="left:780px;top:560px;" width="1000" height="360" viewBox="0 0 1000 360">
      <line x1="0" y1="340" x2="1000" y2="340" stroke="rgba(255,255,255,.18)" stroke-width="2"/>
      <path id="s4path" d="M10 60 L180 90 L320 70 L470 160 L600 140 L760 260 L900 300" fill="none" stroke="#FF4A2E" stroke-width="8" stroke-linecap="round" stroke-linejoin="round" stroke-dasharray="14 16"/>
      <text id="s4q" x="930" y="300" fill="#FF4A2E" font-family="Anton" font-size="120">?</text>
    </svg>
  </section>

  <!-- 5 profit -->
  <section id="sc5" class="clip scene" data-start="@{s5+0.03}" data-duration="@{s6-s5+0.01}" data-track-index="1">
    <canvas id="s5c" class="abs back" width="1200" height="760" style="left:640px;top:100px;width:1200px;height:760px;z-index:2;"></canvas>
    <div id="s5stamp" class="abs front" style="left:780px;top:120px;font-weight:900;font-size:56px;color:#fff;background:var(--ink);padding:10px 28px;border-radius:12px;">恰恰相反</div>
    <div id="s5k" class="label" style="left:780px;top:235px;">微软 2026 财年 · 截至 6 月 · 净利润</div>
    <div id="s5num" class="abs front num" style="left:770px;top:270px;font-size:250px;line-height:1;color:var(--ink);"><span id="s5cnt">0</span><span style="font-family:'NSC';font-weight:900;font-size:80px;margin-left:16px;">亿美元</span></div>
    <div id="s5b1" class="abs front" style="left:790px;top:620px;height:56px;width:540px;background:#CFCBC0;border-radius:8px;transform-origin:0 50%;"></div>
    <div id="s5b2" class="abs front" style="left:790px;top:700px;height:56px;width:710px;background:var(--blue);border-radius:8px;transform-origin:0 50%;"></div>
    <div id="s5l1" class="label" style="left:790px;top:582px;font-size:26px;">上一财年 1018 亿</div>
    <div id="s5l2" class="label" style="left:790px;top:762px;font-size:26px;color:var(--blue);">本财年 1337 亿</div>
    <div id="s5p" class="pill" style="left:1530px;top:690px;">+31%</div>
  </section>

  <!-- 6 full host: per day -->
  <section id="sc6" class="clip scene" data-start="@{s6+0.04}" data-duration="@{s7-s6-0.1}" data-track-index="1">
    <div id="s6k" class="kicker" style="left:800px;top:130px;">每 一 天 · 净 赚 · 美 元</div>
    <div id="s6usd" class="abs front num" style="left:790px;top:180px;font-size:150px;line-height:1;color:#fff;">$<span id="s6cnt">0</span></div>
    <svg id="s6ring" class="abs front" style="left:1670px;top:175px;" width="170" height="170" viewBox="0 0 220 220">
      <circle cx="110" cy="110" r="96" fill="none" stroke="rgba(255,255,255,.12)" stroke-width="14"/>
      <circle id="s6arc" cx="110" cy="110" r="96" fill="none" stroke="#6E9BFF" stroke-width="14" stroke-linecap="round" stroke-dasharray="603" stroke-dashoffset="603" transform="rotate(-90 110 110)"/>
      <text x="110" y="124" text-anchor="middle" fill="#fff" font-family="GeistMono" font-size="34">24H</text></svg>
    <div id="s6eq" class="abs front" style="left:800px;top:420px;font-weight:900;font-size:110px;color:#fff;white-space:nowrap;">≈ ¥ <span style="color:var(--hl);">20多亿</span><span style="font-size:60px;margin-left:16px;color:#C9D3F5;">人民币 / 天</span></div>
    <div id="s6notes" class="abs front" style="left:800px;top:600px;width:1000px;height:300px;"></div>
    <div id="s6q" class="hd" style="left:800px;top:640px;font-size:110px;">这叫业绩<span class="c">不好</span>？</div>
  </section>

  <!-- 7 spending -->
  <section id="sc7" class="clip scene" data-start="@{s7-0.06}" data-duration="@{s8-s7+0.01}" data-track-index="1">
    <div id="s7ph" class="abs back" style="left:-60px;top:-40px;width:2040px;height:1160px;background:url(assets/img/04.jpg) center/cover;"></div>
    <div class="abs back" style="inset:0;background:linear-gradient(90deg, rgba(7,10,22,.95) 0%, rgba(7,10,22,.86) 50%, rgba(7,10,22,.75) 100%);"></div>
    <div id="s7t" class="abs front" style="left:110px;top:110px;font-weight:900;font-size:76px;color:#fff;">钱花在哪？<span style="color:#6E9BFF;">机房和芯片</span></div>
    <div id="s7k" class="kicker" style="left:112px;top:225px;">CAPEX · 购置房产与设备（亿美元）</div>
    <canvas id="s7c" class="abs back" width="1920" height="1080" style="left:0;top:0;width:1920px;height:1080px;z-index:2;"></canvas>
    <div id="s7v1" class="barv" style="left:200px;top:540px;"><span id="s7c1">0</span></div>
    <div id="s7v2" class="barv" style="left:560px;top:376px;"><span id="s7c2">0</span></div>
    <div id="s7v3" class="barv" style="left:920px;top:186px;color:var(--coral);"><span id="s7c3">0</span></div>
    <div id="s7l1" class="barl" style="left:200px;top:845px;">上一财年</div>
    <div id="s7l2" class="barl" style="left:560px;top:845px;">本财年</div>
    <div id="s7l3" class="barl" style="left:920px;top:845px;color:#FF8A75;">下一财年 · 预计</div>
    <div id="s7x" class="abs front" style="left:112px;top:285px;font-weight:900;font-size:52px;color:#fff;white-space:nowrap;line-height:1.4;">一年翻了<span style="color:var(--coral);">一倍</span><br>明年再涨<span style="color:var(--coral);">五成</span></div>
  </section>

  <!-- 8 salary vs gpu -->
  <section id="sc8" class="clip scene" data-start="@{s8-0.05}" data-duration="@{s9-s8+0.08}" data-track-index="1">
    <div id="s8t" class="title" style="left:120px;top:130px;">说白了</div>
    <div id="salary"><div style="position:absolute;left:30px;top:26px;font-weight:700;font-size:28px;color:var(--mute);">工资条 · 12个月</div><div style="position:absolute;left:30px;top:80px;font-weight:900;font-size:56px;color:var(--ink);white-space:nowrap;">你一年的工资</div></div>
    <div id="gpu"><div class="fan" style="left:50px;"></div><div class="fan" style="left:290px;"></div><div style="position:absolute;right:20px;bottom:12px;font-family:'GeistMono';font-size:20px;color:#7F95E8;">GPU</div></div>
    <div id="s8lt" class="abs front" style="left:604px;top:385px;font-family:'Anton';font-size:120px;color:var(--coral);">&lt;</div>
    <div id="s8c" class="abs front" style="left:120px;top:690px;font-weight:900;font-size:80px;color:var(--ink);">不如买块<span style="color:var(--blue);">显卡</span></div>
  </section>

  <!-- 9 old business -->
  <section id="sc9" class="clip scene" data-start="@{s9+0.03}" data-duration="@{s10-s9-0.03}" data-track-index="1">
    <div class="abs back" style="left:0;top:0;width:958px;height:1080px;overflow:hidden;"><div id="s9p1" style="position:absolute;left:-40px;top:-30px;width:1040px;height:1140px;background:url(assets/img/01.jpg) center/cover;"></div></div>
    <div class="abs back" style="left:962px;top:0;width:958px;height:1080px;overflow:hidden;"><div id="s9p2" style="position:absolute;left:-40px;top:-30px;width:1040px;height:1140px;background:url(assets/img/03.jpg) center/cover;"></div></div>
    <div class="abs back" style="inset:0;background:linear-gradient(0deg, rgba(7,10,22,.85) 0%, rgba(7,10,22,.1) 55%);"></div>
    <div id="s9k" class="kicker" style="left:110px;top:560px;color:#fff;">这次名单的目标</div>
    <div id="s9a" class="abs front" style="left:110px;top:610px;font-family:'Geist';font-weight:800;font-size:150px;color:#fff;letter-spacing:-3px;">Xbox</div>
    <div id="s9b" class="abs front" style="left:1060px;top:610px;font-family:'Geist';font-weight:800;font-size:150px;color:#fff;letter-spacing:-3px;">Windows</div>
    <div id="s9c" class="pill" style="left:110px;top:820px;background:var(--coral);">老业务</div>
    <div id="s9d" class="abs front" style="left:1060px;top:830px;font-weight:700;font-size:30px;color:#C9D3F5;">数据中心、销售团队 不在名单</div>
  </section>

  <!-- 10 voluntary -->
  <section id="sc10" class="clip scene" data-start="@{s10}" data-duration="@{s11-s10-0.06}" data-track-index="1">
    <div id="s10h1" class="hd" style="left:780px;top:120px;"><span class="b">自愿</span>离职？</div>
    <div id="s10h2" class="hd" style="left:780px;top:120px;">不走就<span class="b">安全</span>？</div>
    <div id="s10mail" class="glass" style="left:780px;top:290px;width:960px;height:560px;"><div class="mail-h"><div class="av">AC</div><div>Amy Coleman · 首席人事官<small>发给：约 60,000 名微软员工 · 2026.10.26</small></div></div>
      <div class="mail-s">Voluntary Exit Offer<span>自愿离职方案</span></div>
      <div class="ln" style="top:220px;width:760px;"></div><div class="ln" style="top:252px;width:690px;"></div><div class="ln" style="top:284px;width:720px;"></div>
      <div class="ln" style="top:316px;width:520px;"></div></div>
    <div id="s10ok" class="btn" style="left:820px;top:700px;width:420px;background:var(--blue);color:#fff;">接受 · 拿钱走</div>
    <div id="s10no" class="btn" style="left:1270px;top:700px;width:420px;background:rgba(255,255,255,.08);border:2px solid rgba(255,255,255,.3);color:#fff;">不接受</div>
    <div id="s10rc" class="rcpt" style="left:1180px;top:220px;"><div><span>遣散费</span><span>每满半年 1–2 周工资</span></div><div><span>股票</span><span>多兑现 6–12 个月</span></div><div><span>医保 · 再就业辅导</span><span>有</span></div><div style="color:var(--coral);font-size:40px;font-weight:900;"><span>总结</span><span>也不多</span></div></div>
    <svg id="cursor" viewBox="0 0 54 54" style="left:1100px;top:900px;"><path d="M6 4 L6 44 L17 34 L25 50 L32 47 L24 31 L40 31 Z" fill="#fff" stroke="#111" stroke-width="3"/></svg>
    <div id="s10bad" class="stamp" style="left:1240px;top:560px;font-size:120px;">不安全</div>
  </section>

  <!-- 11 split -->
  <section id="sc11" class="clip scene" data-start="@{s11-0.06}" data-duration="@{s12-s11}" data-track-index="1">
    <div id="s11L" class="half" style="left:0;background:#EAF0FF;">
      <h2 style="color:var(--blue);">走</h2>
      <div id="s11l1" class="item" style="top:380px;color:var(--ink);">有钱拿<small>遣散费 + 6–12个月股票</small></div>
      <div id="s11l2" class="item" style="top:560px;color:var(--ink);">名声好听<small>简历上写的是「主动离职」</small></div>
    </div>
    <div id="s11R" class="half" style="left:960px;background:#1A1013;">
      <h2 style="color:var(--coral);">不走</h2>
      <div id="s11r1" class="item" style="top:380px;color:#fff;">为啥我在名单上？</div>
      <div id="s11r2" class="item" style="top:540px;color:#fff;">以后强制遣散<br>怎么办？</div>
    </div>
    <div id="s11line" class="abs front" style="left:956px;top:0;width:8px;height:1080px;background:#fff;"></div>
  </section>

  <!-- 12 quote -->
  <section id="sc12" class="clip scene" data-start="@{s12-0.06}" data-duration="@{s13-s12+0.01}" data-track-index="1">
    <div id="s12q" class="abs front" style="left:120px;top:250px;font-weight:900;font-size:120px;line-height:1.25;color:#fff;">玩心态<br>这一套</div>
    <div id="s12b" class="abs front" style="left:120px;top:590px;font-weight:900;font-size:120px;color:var(--coral);">老板们别学</div>
    <div id="s12m" class="abs front" style="left:96px;top:80px;font-family:'Anton';font-size:200px;line-height:1;color:rgba(255,255,255,.12);">“</div>
  </section>

  <!-- 13 not isolated -->
  <section id="sc13" class="clip scene" data-start="@{s13-0.05}" data-duration="@{s14-s13-0.02}" data-track-index="1">
    <div id="s13t" class="title" style="left:110px;top:110px;">AI 时代，微软<span style="color:var(--coral);">不是个例</span></div>
    <div id="tiles"></div>
    <div id="s13r" class="abs front" style="left:110px;top:840px;display:flex;gap:16px;align-items:center;font-weight:900;font-size:52px;color:var(--ink);"><span id="s13bar" style="display:inline-block;width:380px;height:56px;background:var(--ink);transform-origin:0 50%;"></span>只是没爆出来</div>
  </section>

  <!-- 14 embrace -->
  <section id="sc14" class="clip scene" data-start="@{s14-0.07}" data-duration="@{s15-s14+0.09}" data-track-index="1">
    <div id="s14k" class="kicker" style="left:800px;top:110px;">应 对 方 案</div>
    <div id="s14h1" class="hd" style="left:790px;top:150px;">拥抱<span class="b">AI</span></div>
    <div id="s14h2" class="hd" style="left:790px;top:150px;">知道自己<span class="c">怎么没的</span></div>
    <div id="s14h3" class="hd" style="left:790px;top:150px;">就有<span class="y">预防能力</span></div>
    <div id="s14h4" class="hd" style="left:790px;top:150px;">不无助 · <span class="b">不迷茫</span></div>
    <svg id="s14net" class="abs front" style="left:820px;top:290px;" width="1000" height="760" viewBox="0 0 1000 760"><line class="nE" x1="120" y1="120" x2="330" y2="60" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="330" y1="60" x2="560" y2="140" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="560" y1="140" x2="790" y2="70" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="120" y1="120" x2="200" y2="320" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="330" y1="60" x2="440" y2="300" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="560" y1="140" x2="440" y2="300" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="560" y1="140" x2="680" y2="330" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="790" y1="70" x2="900" y2="260" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="200" y1="320" x2="440" y2="300" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="440" y1="300" x2="680" y2="330" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="680" y1="330" x2="900" y2="260" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="200" y1="320" x2="100" y2="520" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="200" y1="320" x2="330" y2="500" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="440" y1="300" x2="330" y2="500" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="440" y1="300" x2="580" y2="520" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="680" y1="330" x2="580" y2="520" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="680" y1="330" x2="820" y2="480" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="900" y1="260" x2="820" y2="480" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="100" y1="520" x2="330" y2="500" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="330" y1="500" x2="580" y2="520" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="580" y1="520" x2="820" y2="480" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="330" y1="500" x2="460" y2="680" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="580" y1="520" x2="460" y2="680" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="580" y1="520" x2="720" y2="660" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="820" y1="480" x2="720" y2="660" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><line class="nE" x1="460" y1="680" x2="720" y2="660" stroke="#6E9BFF" stroke-opacity=".55" stroke-width="3"/><circle class="nN" cx="120" cy="120" r="16" fill="#0D1430" stroke="#6E9BFF" stroke-width="5"/><circle class="nN" cx="330" cy="60" r="16" fill="#0D1430" stroke="#6E9BFF" stroke-width="5"/><circle class="nN" cx="560" cy="140" r="16" fill="#0D1430" stroke="#6E9BFF" stroke-width="5"/><circle class="nN" cx="790" cy="70" r="16" fill="#0D1430" stroke="#6E9BFF" stroke-width="5"/><circle class="nN" cx="200" cy="320" r="16" fill="#0D1430" stroke="#6E9BFF" stroke-width="5"/><circle class="nN" cx="440" cy="300" r="16" fill="#0D1430" stroke="#6E9BFF" stroke-width="5"/><circle class="nN" cx="680" cy="330" r="16" fill="#0D1430" stroke="#6E9BFF" stroke-width="5"/><circle class="nN" cx="900" cy="260" r="16" fill="#0D1430" stroke="#6E9BFF" stroke-width="5"/><circle class="nN" cx="100" cy="520" r="16" fill="#0D1430" stroke="#6E9BFF" stroke-width="5"/><circle class="nN" cx="330" cy="500" r="16" fill="#0D1430" stroke="#6E9BFF" stroke-width="5"/><circle class="nN" cx="580" cy="520" r="16" fill="#0D1430" stroke="#6E9BFF" stroke-width="5"/><circle class="nN" cx="820" cy="480" r="16" fill="#0D1430" stroke="#6E9BFF" stroke-width="5"/><circle class="nN" cx="460" cy="680" r="16" fill="#0D1430" stroke="#6E9BFF" stroke-width="5"/><circle class="nN" cx="720" cy="660" r="16" fill="#0D1430" stroke="#6E9BFF" stroke-width="5"/>
      <g id="s14radar" transform="translate(500 380)"><circle r="330" fill="none" stroke="rgba(255,217,59,.35)" stroke-width="3"/><circle r="200" fill="none" stroke="rgba(255,217,59,.2)" stroke-width="2"/>
        <path id="s14beam" d="M0 0 L330 0 A330 330 0 0 0 233 -233 Z" fill="rgba(255,217,59,.18)"/></g>
      <g id="s14shield" transform="translate(500 360)"><path d="M0 -150 L130 -100 L120 40 Q100 120 0 170 Q-100 120 -120 40 L-130 -100 Z" fill="rgba(47,107,255,.25)" stroke="#6E9BFF" stroke-width="8"/>
        <path id="s14chk" d="M-55 10 L-12 52 L62 -38" fill="none" stroke="#FFD93B" stroke-width="16" stroke-linecap="round" stroke-linejoin="round" stroke-dasharray="200" stroke-dashoffset="200"/></g>
    </svg>
  </section>

  <!-- 15 path + github -->
  <section id="sc15" class="clip scene" data-start="@{s15+0.02}" data-duration="@{s16-s15-0.02}" data-track-index="1">
    <div id="s15t" class="label" style="left:150px;top:150px;color:var(--ink);font-size:34px;">柳爷这两年</div>
    <div id="st1" class="step" style="top:240px;"><b>1</b><span>自媒体操盘手</span></div>
    <div id="st2" class="step hot" style="top:420px;"><b>2</b><span>用 AI 做开源项目</span></div>
    <div id="st3" class="step" style="top:600px;"><b>3</b><span>帮企业解决 AI 落地</span></div>
    <div id="s15g" class="card" style="left:90px;top:150px;width:1100px;height:619px;z-index:5;"><img src="assets/img/taishang.png" alt="">
      <div id="s15ring" class="ring" style="left:892px;top:124px;width:84px;height:38px;"></div>
    </div>
    <div id="s15gl" class="abs front" style="left:92px;top:800px;z-index:5;font-weight:800;font-size:34px;color:var(--ink);">太上老君 · AI 炼丹炉 <span style="color:var(--mute);font-weight:600;">GitHub 开源</span></div>
  </section>

  <!-- 16 ending -->
  <section id="sc16" class="clip scene" data-start="@{s16}" data-duration="7.75" data-track-index="1">
    <div id="s16h1" class="hd" style="left:790px;top:130px;">不是被算力<span class="c">换掉</span>的人</div>
    <div id="s16h2" class="hd" style="left:790px;top:130px;">你<span class="c">敢说</span>吗？</div>
    <div id="s16ppl" class="ppl" style="left:800px;top:300px;"></div>
    <div id="follow" style="left:1080px;top:770px;"><img src="assets/img/avatar.jpg" alt=""><div><div class="nm">柳爷不迷糊</div><div class="sub">每周拆一个大厂动作</div></div><div id="followBtn">+ 关注</div></div>
  </section>

  <div id="sweep"></div><div id="chap">01 · 钩子</div><div id="tc">00:00:00</div><div id="prog"></div>
  <!--CAPTIONS-->
</div>

<script>
(function(){
  // static generated pieces

  const tiles=document.getElementById('tiles');
  for(let i=0;i<40;i++){const d=document.createElement('i'); d.id='t'+i; if(i===0) d.className='first'; tiles.appendChild(d);}
  const plane=document.getElementById('s1plane');
  for(let i=0;i<576;i++){const d=document.createElement('i'); d.className='pt'+(((i*37)%100)<25?' q':''); plane.appendChild(d);}
  const notes=document.getElementById('s6notes');
  for(let i=0;i<14;i++){const n=document.createElement('i'); n.className='note'; n.style.left=(40+(i%7)*135)+'px'; n.style.top=(170-Math.floor(i/7)*64)+'px'; notes.appendChild(n);}
  const ppl=document.getElementById('s16ppl');
  for(let i=0;i<50;i++){const d=document.createElement('i'); d.id='pp'+i; ppl.appendChild(d);}

  const tl=gsap.timeline({paused:true});
  const E='power3.out';
  const IN=(s,t,o={})=>tl.fromTo(s,{opacity:0,y:o.y??50,scale:o.s??1},{opacity:1,y:0,scale:1,duration:o.d??0.55,ease:o.e??E},t);
  const OUT=(s,t,d=0.3)=>tl.to(s,{opacity:0,duration:d,ease:'power2.in'},t);
  const COUNT=(id,to,t,d=1.4,dec=0)=>{const el=document.getElementById(id);const o={v:0};tl.fromTo(o,{v:0},{v:to,duration:d,ease:'power2.out',onUpdate:()=>{el.textContent=o.v.toFixed(dec).replace(/\B(?=(\d{3})+(?!\d))/g,',');}},t);};

  // host placements
  const H={full:{zIndex:3,x:701,y:24,scale:0.48,opacity:1,rotationY:0}, stage:{zIndex:3,x:96,y:80,scale:0.48,opacity:1,rotationY:0}, big:{zIndex:3,x:96,y:62,scale:0.52,opacity:1,rotationY:0}, right:{zIndex:3,x:1370,y:110,scale:0.45,opacity:1,rotationY:0}, left:{zIndex:3,x:64,y:110,scale:0.45,opacity:1,rotationY:0}, pip:{x:1517,y:-76,scale:0.4,opacity:1,rotationY:0,zIndex:6}};
  let hostMode='stage';
  const BIG='circle(1500px at 508px 690px)', SMALL='circle(400px at 508px 690px)';
  const host=(m,t,d=0.7)=>{
    tl.to('#hostwrap',{...H[m],duration:d,ease:'power3.inOut'},t);
    if(m==='pip' && hostMode!=='pip'){
      tl.set('#frame',{clipPath:BIG},t);
      tl.to('#frame',{clipPath:SMALL,duration:d,ease:'power3.inOut'},t);
      tl.to('#ring',{opacity:1,duration:d*0.5},t+d*0.5);
    } else if(m!=='pip' && hostMode==='pip'){
      tl.to('#ring',{opacity:0,duration:d*0.4},t);
      tl.to('#frame',{clipPath:BIG,duration:d,ease:'power3.inOut'},t);
      tl.set('#frame',{clipPath:'none'},t+d);
    }
    hostMode=m;
  };
  const hide=(t,d=0.45)=>tl.to('#hostwrap',{opacity:0,duration:d,ease:'power2.inOut'},t);
  gsap.set('#hostwrap',{...H.stage,x:-700,transformPerspective:2600});
  // chrome
  const chapEl=document.getElementById('chap'); const chapT=[[0, '01 · 钩子'], [6.43, '02 · 新闻'], [10.2, '03 · 6万人'], [19.57, '04 · 反问'], [24.03, '05 · 业绩'], [31.8, '06 · 每天净赚'], [38.1, '07 · 钱去哪了'], [50.27, '08 · 说白了'], [54.83, '09 · 名单'], [60, '10 · 自愿离职'], [68.5, '11 · 走还是不走'], [77.7, '12 · 金句'], [80.83, '13 · 不是个例'], [89.13, '14 · 应对'], [100.9, '15 · 柳爷的路'], [108, '16 · 结尾']];
  const tcEl=document.getElementById('tc'); const clock={t:0};
  tl.fromTo(clock,{t:0},{t:115.75,duration:115.75,ease:'none',onUpdate:()=>{const t=clock.t; const f=Math.floor((t%1)*30); const sec=Math.floor(t); tcEl.textContent='00:'+String(Math.floor(sec/60)).padStart(2,'0')+':'+String(sec%60).padStart(2,'0')+':'+String(f).padStart(2,'0'); let c=chapT[0][1]; for(const [a,n] of chapT){ if(t>=a) c=n; } chapEl.textContent=c;}},0);
  tl.fromTo('#prog',{scaleX:0},{scaleX:1,duration:115.75,ease:'none'},0);

  tl.to('#bgL',{opacity:1,duration:0.3},@{s2-0.12});
  tl.to('#bgL',{opacity:0,duration:0.3},@{s4-0.18});
  tl.to('#bgL',{opacity:1,duration:0.3},@{s5-0.12}); tl.to('#bgL',{opacity:0,duration:0.3},@{s6-0.11});
  tl.to('#bgL',{opacity:1,duration:0.3},@{s8-0.2}); tl.to('#bgL',{opacity:0,duration:0.3},@{s9-0.12});
  tl.to('#bgL',{opacity:1,duration:0.3},@{s13-0.2}); tl.to('#bgL',{opacity:0,duration:0.3},@{s14-0.22});
  tl.to('#bgL',{opacity:1,duration:0.3},@{s15-0.13}); tl.to('#bgL',{opacity:0,duration:0.3},@{s16-0.15});


  // 1 hook — 3D crowd plane, logo assembly, glitch title, slam
  host('stage',@{s1a+0.29},@{s1a+0.64});
  tl.fromTo('#s1plane',{rotationX:64,rotationZ:-18,z:-900,y:260},{rotationX:58,rotationZ:-8,z:120,y:40,duration:6.4,ease:'power2.out'},0);
  tl.fromTo('#s1plane i',{opacity:0},{opacity:1,duration:0.25,stagger:{grid:[24,24],from:'center',amount:0.7}},0);
  tl.to('#s1plane i',{backgroundColor:'#2F6BFF',duration:0.2,stagger:{grid:[24,24],from:'center',amount:0.6}},@{s1a+0.09});
  tl.to('#s1plane i.q',{backgroundColor:'#FF4A2E',boxShadow:'0 0 14px rgba(255,74,46,.9)',duration:0.2,stagger:{each:0.002,from:'random'}},@{s1a+0.59});
  tl.to('#s1space',{opacity:0.28,duration:0.6},@{s1a+1.29});
  tl.fromTo('#s1scan',{y:-20,opacity:1},{y:1100,opacity:1,duration:0.9,ease:'power1.in'},@{s1a-0.06});
  tl.to('#s1scan',{opacity:0,duration:0.1},@{s1a+0.82});
  tl.set('#s1scan',{opacity:0},@{s1a+0.94});
  // counter flash
  tl.fromTo('#s1cnt',{opacity:0,y:30},{opacity:1,y:0,duration:0.3,ease:E},@{s1a+0.04}); COUNT('s1n',60000,@{s1a+0.04},@{s1a+0.59});
  tl.to('#s1cnt',{opacity:0,y:-30,duration:0.2},@{s1a+0.72});
  tl.set('#s1cnt',{opacity:0},@{s1a+0.94});
  // logo: four squares fly in from 3D and lock
  [['#lg1',-420,-260,-500,-180],['#lg2',380,-300,-400,160],['#lg3',-360,320,-600,140],['#lg4',420,260,-300,-200]].forEach(([id,x,y,z,r],i)=>
    tl.fromTo(id,{x,y,z,rotationX:r,rotationY:-r,opacity:0},{x:0,y:0,z:0,rotationX:0,rotationY:0,opacity:1,duration:0.55,ease:'power4.out'},@{s1a-0.11}+i*0.06));
  tl.fromTo('#s1logo',{filter:'drop-shadow(0 0 0px rgba(110,155,255,0))'},{filter:'drop-shadow(0 0 40px rgba(110,155,255,.9))',duration:0.3},@{s1a+0.44});
  tl.to('#s1logo',{x:260,y:-260,scale:0.4,opacity:0,duration:0.3,ease:'power3.in'},@{s1a+0.74});
  tl.set('#s1logo',{opacity:0},@{s1a+1.04});
  // glitch title
  IN('#s1k',@{s1a-0.06},{y:15});
  tl.fromTo('#s1h1',{opacity:0},{opacity:1,duration:0.05},@{s1a+0.14});
  tl.fromTo('#s1gr',{opacity:0,x:0},{opacity:0.9,x:-10,duration:0.05,repeat:5,yoyo:true},@{s1a+0.12});
  tl.fromTo('#s1gb',{opacity:0,x:0},{opacity:0.9,x:12,duration:0.05,repeat:5,yoyo:true},@{s1a+0.14});
  tl.set(['#s1gr','#s1gb'],{opacity:0},@{s1a+0.46});
  OUT('#s1h1',@{s1a+0.79},@{s1a-0.04});
  tl.fromTo('#s1h2',{opacity:0,y:40},{opacity:1,y:0,duration:0.4,ease:E},@{s1a+0.96});
  // mail + stamp slam with camera shake
  tl.fromTo('#s1mail',{opacity:0,rotationY:-35,rotationX:10,x:120,z:-200,transformPerspective:1800},{opacity:1,rotationY:0,rotationX:0,x:0,z:0,duration:0.7,ease:E},@{s1a+0.89});
  tl.fromTo('#s1mail .ln',{scaleX:0},{scaleX:1,duration:0.45,stagger:0.1,ease:E},@{s1a+1.24});
  tl.fromTo('#s1stamp',{opacity:0,scale:2.6,rotation:-30},{opacity:1,scale:1,rotation:-12,duration:0.3,ease:'power4.in'},@{s1a+1.59});
  tl.to('#s1cam',{x:-14,y:10,duration:0.05,repeat:5,yoyo:true,ease:'none'},@{s1b-0.03});
  tl.set('#s1cam',{x:0,y:0},@{s1b+0.27});
  tl.to('#s1mail',{scale:1.02,duration:1.4,ease:'none'},@{s1b+0.12});
  tl.to(['#s1mail','#s1stamp'],{opacity:0,y:-60,duration:0.4,ease:'power2.in'},@{s1c-0.08});
  OUT('#s1h2',@{s1c+0.02},@{s1a+0.04});
  tl.fromTo('#s1c1',{opacity:0,rotationY:90,transformPerspective:1400},{opacity:1,rotationY:0,duration:0.55,ease:'back.out(1.4)'},@{s1c+0.22});
  tl.fromTo('#s1c2',{opacity:0,rotationY:90,transformPerspective:1400},{opacity:1,rotationY:0,duration:0.55,ease:'back.out(1.4)'},@{s1c+0.52});

  // 2 news
  host('right',@{s2-0.2},@{s1a+0.54});
  tl.fromTo('#s2cn',{opacity:0,rotationY:-28,rotationX:8,x:-120,transformPerspective:1600},{opacity:1,rotationY:0,rotationX:0,x:0,duration:0.9,ease:E},@{s2+0.05});
  tl.to('#s2cn',{scale:1.03,duration:2.9,ease:'none'},@{s2+1});
  tl.fromTo('#s2tc',{opacity:0,x:200,rotation:4},{opacity:0.85,x:60,rotation:3,duration:0.8,ease:E},@{s2a+0.04});
  tl.fromTo('#s2m2',{scaleX:0},{scaleX:1,duration:0.5,ease:'power2.inOut'},@{s2+1});
  tl.fromTo('#s2m',{scaleX:0},{scaleX:1,duration:0.45,ease:'power2.inOut'},@{s2+1.6});
  IN('#s2k',@{s2+0.2},{y:20});

  // 3 dots
  IN('#s3n',@{s3+0.06},{y:30}); COUNT('s3cnt',60000,@{s3+0.16},@{s1a+1.04});
  IN('#s3q',@{s3+0.76},{y:30});
  IN('#s3s',@{s3a+0.05},{y:30}); tl.fromTo('#s3x',{scaleX:0},{scaleX:1,duration:0.35,ease:'power2.out'},@{s3a+1.5});
  IN('#s3t',@{s3c+0.02},{y:30});

  // 4 hook2
  host('stage',@{s4-0.2},@{s1a+0.44});
  tl.fromTo('#s4h1',{opacity:0,y:40},{opacity:1,y:0,duration:0.45,ease:E},@{s4});
  IN('#s4logo',@{s4+0.2},{s:0.6}); IN('#s4tk',@{s4+0.4},{y:20}); IN('#s4tk2',@{s4+0.6},{y:10});
  OUT('#s4h1',@{s4a+0.06},@{s1a+0.04});
  tl.fromTo('#s4h2',{opacity:0,y:40},{opacity:1,y:0,duration:0.45,ease:E},@{s4a+0.21});
  tl.fromTo('#s4path',{strokeDashoffset:1400,opacity:1},{strokeDashoffset:0,duration:1.2,ease:'power2.in'},@{s4a+0.26});
  tl.set('#s4path',{attr:{'stroke-dasharray':'2000'}},@{s4a+0.26});
  IN('#s4q',@{s4a+1.36},{y:-30});

  // 5 profit
  host('left',@{s5-0.15},@{s1a+0.49});
  tl.fromTo('#s5stamp',{opacity:0,scale:1.6,rotation:-6},{opacity:1,scale:1,rotation:-3,duration:0.4,ease:'back.out(2)'},@{s5+0.05});
  IN('#s5k',@{s5+0.7},{y:20});
  IN('#s5num',@{s5a-0.06},{y:40}); COUNT('s5cnt',1337,@{s5a+0.04},@{s1a+1.44});
  tl.fromTo('#s5b1',{scaleX:0},{scaleX:1,duration:0.7,ease:E},@{s5a+1.04}); IN('#s5l1',@{s5a+1.14},{y:10});
  tl.fromTo('#s5b2',{scaleX:0},{scaleX:1,duration:0.9,ease:E},@{s5b-0.28}); IN('#s5l2',@{s5b-0.08},{y:10});
  tl.fromTo('#s5p',{opacity:0,scale:0.4},{opacity:1,scale:1,duration:0.45,ease:'back.out(2.2)'},@{s5b+1.57});

  // 6 per-day (host big)
  host('big',@{s6-0.16},@{s1a+0.54});
  IN('#s6k',@{s6+0.09},{y:15});
  IN('#s6usd',@{s6+1.14},{y:40}); COUNT('s6cnt',370000000,@{s6+1.24},@{s1a+1.44});
  tl.fromTo('#s6arc',{attr:{'stroke-dashoffset':603}},{attr:{'stroke-dashoffset':0},duration:4.5,ease:'none'},@{s6+1.24});
  IN('#s6ring',@{s6+1.19},{s:0.6});
  tl.fromTo('#s6eq',{opacity:0,x:-60},{opacity:1,x:0,duration:0.5,ease:E},@{s6a+0.02});
  tl.fromTo('#s6notes .note',{opacity:0,y:-260,rotation:-25},{opacity:1,y:0,rotation:0,duration:0.5,ease:'bounce.out',stagger:0.07},@{s6a+0.32});
  tl.to('#s6notes',{opacity:0.25,duration:0.3},@{s6b+0.04});
  tl.fromTo('#s6q',{opacity:0,scale:1.3},{opacity:1,scale:1,duration:0.4,ease:'power4.out'},@{s6b+0.14});

  // 7 spending
  host('pip',@{s7-0.26},@{s1a+0.44});
  tl.fromTo('#s7ph',{scale:1.0},{scale:1.08,duration:12.2,ease:'none'},@{s7-0.06});
  IN('#s7t',@{s7+0.04},{y:30}); IN('#s7k',@{s7+0.44},{y:15});
  IN('#s7v1',@{s7a-0.02},{y:20}); COUNT('s7c1',646,@{s7a-0.12},@{s1a+0.84}); IN('#s7l1',@{s7+0.84},{y:10}); IN('#s7l2',@{s7+1.04},{y:10}); IN('#s7l3',@{s7+1.24},{y:10});
  IN('#s7v2',@{s7a+1.38},{y:20}); COUNT('s7c2',1159,@{s7a+1.28},@{s1a+0.94});
  IN('#s7x',@{s7b-0.03},{y:30});
  IN('#s7v3',@{s7b+1.02},{y:20}); COUNT('s7c3',1750,@{s7b+0.82},@{s1a+1.04});

  // 8 salary vs gpu
  host('right',@{s8-0.27},@{s1a+0.44});
  IN('#s8t',@{s8-0.02},{y:20});
  IN('#salary',@{s8+0.18},{y:30});
  tl.fromTo('#gpu',{opacity:0,scale:0.6},{opacity:1,scale:1,duration:0.6,ease:'back.out(1.6)'},@{s8a-0.28});
  tl.to('#salary',{scale:0.82,opacity:0.45,filter:'grayscale(1)',duration:0.5},@{s8a-0.28});
  IN('#s8lt',@{s8a+0.02},{y:0,s:0.5});
  IN('#s8c',@{s8a+0.32},{y:30});
  tl.to('#gpu .fan',{rotation:360,duration:2,ease:'none'},@{s8a-0.28});

  // 9 old business
  host('pip',@{s9-0.2},@{s1a+0.34});
  tl.fromTo('#s9p1',{scale:1.0,x:0},{scale:1.08,x:-20,duration:5.2,ease:'none'},@{s9+0.03});
  tl.fromTo('#s9p2',{scale:1.08,x:-20},{scale:1.0,x:0,duration:5.2,ease:'none'},@{s9+0.03});
  IN('#s9k',@{s9+0.2},{y:15}); IN('#s9a',@{s9a+0.02},{y:40}); IN('#s9b',@{s9a+1.02},{y:40});
  tl.fromTo('#s9c',{opacity:0,scale:0.5},{opacity:1,scale:1,duration:0.4,ease:'back.out(2)'},@{s9b+0.1});
  IN('#s9d',@{s9c-0.08},{y:10});

  // 10 voluntary
  host('stage',@{s10-0.2},@{s1a+0.44});
  tl.fromTo('#s10h1',{opacity:0,y:40},{opacity:1,y:0,duration:0.45,ease:E},@{s10+0.05});
  tl.fromTo('#s10mail',{opacity:0,rotationX:-30,y:100,transformPerspective:1800},{opacity:1,rotationX:0,y:0,duration:0.7,ease:E},@{s10+0.15});
  tl.fromTo('#s10mail .ln',{scaleX:0},{scaleX:1,duration:0.4,stagger:0.1,ease:E},@{s10+0.6});
  IN('#s10ok',@{s10+0.9},{y:30}); IN('#s10no',@{s10+1.05},{y:30});
  tl.fromTo('#s10rc',{opacity:0,x:200,rotation:6},{opacity:1,x:0,rotation:3,duration:0.6,ease:E},@{s10a-0.04});
  tl.to('#s10rc',{opacity:0,x:200,duration:0.35,ease:'power2.in'},@{s10b-0.06});
  tl.set('#s10rc',{opacity:0},@{s10b+0.34});
  OUT('#s10h1',@{s10b+0.19},@{s1a+0.04});
  tl.fromTo('#s10h2',{opacity:0,y:40},{opacity:1,y:0,duration:0.45,ease:E},@{s10b+0.34});
  tl.fromTo('#cursor',{opacity:0,x:0,y:0},{opacity:1,x:360,y:-160,duration:1.0,ease:'power2.inOut'},@{s10b+0.64});
  tl.to('#cursor',{scale:0.8,duration:0.1,yoyo:true,repeat:1},@{s10c-0.02});
  tl.to('#s10no',{backgroundColor:'rgba(255,74,46,.35)',duration:0.2},@{s10c+0.03});
  tl.to(['#s10mail','#s10ok','#s10no'],{opacity:0.25,filter:'blur(4px)',duration:0.4},@{s10c+1.58});
  tl.fromTo('#s10bad',{opacity:0,scale:2.6,rotation:-24},{opacity:1,scale:1,rotation:-10,duration:0.32,ease:'power4.in'},@{s10d-0.09});

  // 11 split
  host('pip',@{s11-0.26},@{s1a+0.34});
  tl.fromTo('#s11L',{xPercent:-100},{xPercent:0,duration:0.6,ease:E},@{s11-0.06});
  tl.fromTo('#s11R',{xPercent:100},{xPercent:0,duration:0.6,ease:E},@{s11-0.06});
  tl.fromTo('#s11line',{scaleY:0},{scaleY:1,duration:0.5,ease:E},@{s11+0.24});
  IN('#s11l1',@{s11a-0.02},{y:30}); IN('#s11l2',@{s11a+0.78},{y:30});
  IN('#s11r1',@{s11b-0.1},{y:30}); IN('#s11r2',@{s11c+0.06},{y:30});

  // 12 quote
  host('right',@{s12-0.26},@{s1a+0.44});
  IN('#s12m',@{s12-0.01},{y:0}); IN('#s12q',@{s12+0.04},{y:40}); tl.fromTo('#s12b',{opacity:0,scale:1.3},{opacity:1,scale:1,duration:0.4,ease:'power4.out'},@{s12a-0.08});

  // 13 not isolated
  IN('#s13t',@{s13+0.02},{y:30});
  IN('#tiles',@{s13+0.32},{y:30});
  tl.to('#t0',{scale:1.12,duration:0.3,yoyo:true,repeat:1},@{s13a-0.04});
  const order=[5,12,3,19,26,8,33,14,22,37,1,29,17,10,31,24,6,38,15,27];
  order.forEach((k,i)=>tl.to('#t'+k,{backgroundColor:'#FF4A2E',duration:0.15},@{s13b-0.1}+i*0.12));
  tl.fromTo('#s13r',{opacity:0},{opacity:1,duration:0.3},@{s13c-0.02});
  tl.fromTo('#s13bar',{scaleX:0},{scaleX:1,duration:0.4,ease:'power2.out'},@{s13c+0.08});

  // 14 embrace
  host('stage',@{s14-0.25},@{s1a+0.44});
  IN('#s14k',@{s14+0.1},{y:15});
  tl.fromTo('#s14net .nN',{opacity:0,scale:0,transformOrigin:'50% 50%'},{opacity:1,scale:1,duration:0.35,stagger:0.08,ease:'back.out(2)'},@{s14+0.2});
  tl.fromTo('#s14net .nE',{opacity:0},{opacity:1,duration:0.3,stagger:0.05},@{s14+1});
  tl.fromTo('#s14h1',{opacity:0,y:40},{opacity:1,y:0,duration:0.45,ease:E},@{s14a+0.14});
  tl.to('#s14net .nN',{attr:{fill:'#2F6BFF'},duration:0.2,stagger:0.05},@{s14a+0.24});
  OUT('#s14h1',@{s14b+0.08},@{s1a+0.04});
  tl.fromTo('#s14h2',{opacity:0,y:40},{opacity:1,y:0,duration:0.45,ease:E},@{s14b+0.28});
  tl.fromTo('#s14radar',{opacity:0},{opacity:1,duration:0.4},@{s14b+0.38});
  tl.fromTo('#s14beam',{rotation:0,svgOrigin:'0 0'},{rotation:720,svgOrigin:'0 0',duration:2.6,ease:'none'},@{s14b+0.38});
  tl.to('#s14radar',{opacity:0,duration:0.3},@{s14c});
  OUT('#s14h2',@{s14c+0.1},@{s1a+0.04});
  tl.fromTo('#s14h3',{opacity:0,y:40},{opacity:1,y:0,duration:0.45,ease:E},@{s14c+0.2});
  tl.to('#s14net .nE',{opacity:0.15,duration:0.3},@{s14c+0.2});
  tl.fromTo('#s14shield',{opacity:0,scale:0.4,svgOrigin:'500 360'},{opacity:1,scale:1,svgOrigin:'500 360',duration:0.5,ease:'back.out(1.6)'},@{s14c+0.3});
  tl.to('#s14chk',{attr:{'stroke-dashoffset':0},duration:0.5,ease:'power2.out'},@{s14c+0.8});
  OUT('#s14h3',@{s14d-0.07},@{s1a+0.04});
  tl.fromTo('#s14h4',{opacity:0,y:40},{opacity:1,y:0,duration:0.45,ease:E},@{s14d+0.08});

  // 15 path + github
  host('right',@{s15-0.18},@{s1a+0.44});
  IN('#s15t',@{s15+0.07},{y:15});
  IN('#st1',@{s15+0.22},{y:30});
  tl.fromTo('#s15g',{opacity:0,rotationY:-30,rotationX:10,y:80,transformPerspective:1800},{opacity:1,rotationY:0,rotationX:0,y:0,duration:0.8,ease:E},@{s15a-0.2});
  tl.to('#s15g',{scale:1.04,duration:3.2,ease:'none'},@{s15a+0.6});
  IN('#s15gl',@{s15a+0.1},{y:15});
  tl.fromTo('#s15ring',{opacity:0,scale:1.8},{opacity:1,scale:1,duration:0.4,ease:'back.out(2)'},@{s15a+1.2});
  tl.to(['#s15g','#s15gl'],{opacity:0,y:-40,duration:0.4,ease:'power2.in'},@{s15b-0.28});
  IN('#st2',@{s15b+0.02},{y:30});
  IN('#st3',@{s15b+0.32},{y:30});

  // 16 ending
  host('stage',@{s16-0.2},@{s1a+0.44});
  tl.fromTo('#s16h1',{opacity:0,y:40},{opacity:1,y:0,duration:0.45,ease:E},@{s16+0.1});
  tl.fromTo('#s16ppl i',{opacity:0,scale:0},{opacity:1,scale:1,duration:0.3,stagger:{each:0.012,from:'random'},ease:'back.out(2)'},@{s16+0.2});
  const swapIdx=[3,7,12,15,18,21,26,29,31,36,38,41,44,47,2,9,23,33];
  swapIdx.forEach((k,i)=>tl.to('#pp'+k,{borderRadius:10,backgroundColor:'#2F6BFF',boxShadow:'0 0 18px rgba(47,107,255,.8)',duration:0.2},@{s16+0.9}+i*0.06));
  tl.to('#pp24',{backgroundColor:'#FFD93B',scale:1.9,boxShadow:'0 0 40px rgba(255,217,59,.9)',zIndex:5,duration:0.6,ease:'back.out(2)'},@{s16a-0.04});
  OUT('#s16h1',@{s16b+0.04},@{s1a+0.04});
  tl.fromTo('#s16h2',{opacity:0,scale:1.3},{opacity:1,scale:1,duration:0.4,ease:'power4.out'},@{s16b+0.24});
  tl.to('#s16ppl',{opacity:0.35,duration:0.4},@{s16c});
  tl.fromTo('#follow',{opacity:0,y:80},{opacity:1,y:0,duration:0.6,ease:'back.out(1.4)'},@{s16c+0.2});
  tl.to('#followBtn',{scale:0.9,duration:0.12,yoyo:true,repeat:1},@{s16d+0.06});
  tl.to('#followBtn',{backgroundColor:'#3A3F4A',duration:0.2},@{s16d+0.26});

  // stage life + sweeps
  tl.fromTo('#floor',{rotationX:72,y:0,transformPerspective:900},{rotationX:72,y:120,transformPerspective:900,duration:115.75,ease:'none'},0);
  tl.fromTo('#glowA',{x:0,y:0},{x:-260,y:60,duration:115.75,ease:'sine.inOut'},0);
  [@{s2+0.03},@{s3-0.04},@{s4-0.03},@{s5+0.03},@{s6+0.04},@{s7-0.06},@{s8-0.05},@{s9+0.03},@{s10},@{s11-0.06},@{s12-0.06},@{s13-0.05},@{s14-0.07},@{s15+0.02},@{s16}].forEach(t=>{
    tl.fromTo('#sweep',{x:-400,opacity:0,skewX:-18},{x:2200,opacity:1,skewX:-18,duration:0.45,ease:'power2.inOut'},t-0.22);
    tl.to('#sweep',{opacity:0,duration:0.05},t+0.24);
  });

  window.__timelines = window.__timelines || {};
  window.__timelines["main"]=tl;
})();
</script>

<script type="importmap">{"imports":{"three":"./assets/three/three.module.js"}}</script>
<script type="module">
import * as THREE from "three";
const W=(a,b)=>{let t=a>>>0;return()=>{t+=0x6D2B79F5;let r=Math.imul(t^t>>>@{s3b+0.28},1|t);r^=r+Math.imul(r^r>>>7,61|r);return((r^r>>>14)>>>0)/4294967296;};};
const clamp=(x)=>Math.max(0,Math.min(1,x)); const eo=(x)=>1-Math.pow(1-clamp(x),3); const eio=(x)=>{x=clamp(x);return x<.5?4*x*x*x:1-Math.pow(-2*x+2,3)/2;};
function dotTex(){const c=document.createElement('canvas');c.width=c.height=@{s10b+0.24};const g=c.getContext('2d');const gr=g.createRadialGradient(32,32,0,32,32,32);gr.addColorStop(0,'rgba(255,255,255,1)');gr.addColorStop(.55,'rgba(255,255,255,1)');gr.addColorStop(.7,'rgba(255,255,255,.0)');g.fillStyle=gr;g.fillRect(0,0,64,64);const t=new THREE.CanvasTexture(c);return t;}
function glowTex(){const c=document.createElement('canvas');c.width=c.height=@{s10b+0.24};const g=c.getContext('2d');const gr=g.createRadialGradient(32,32,0,32,32,32);gr.addColorStop(0,'rgba(255,255,255,1)');gr.addColorStop(.25,'rgba(255,255,255,.8)');gr.addColorStop(1,'rgba(255,255,255,0)');g.fillStyle=gr;g.fillRect(0,0,64,64);return new THREE.CanvasTexture(c);}
const DOT=dotTex(), GLOW=glowTex();

/* ---------- S3: 400 particles converge into a 20x20 grid, top quarter turns blue and lifts ---------- */
const s3={r:new THREE.WebGLRenderer({canvas:document.getElementById('s3c'),alpha:true,antialias:true})};
s3.r.setPixelRatio(1); s3.r.setSize(760,760,false);
s3.scene=new THREE.Scene(); s3.cam=new THREE.PerspectiveCamera(30,1,0.1,100); s3.cam.position.set(0,0,22);
{const N=400,rnd=W(7); s3.from=new Float32Array(N*3); s3.to=new Float32Array(N*3); s3.del=new Float32Array(N);
 const pos=new Float32Array(N*3), col=new Float32Array(N*3);
 for(let i=0;i<N;i++){const r=i%20,c=Math.floor(i/20); s3.to.set([(r-9.5)*0.52,(9.5-c)*0.52,0],i*3);
  const th=rnd()*Math.PI*2, ph=Math.acos(2*rnd()-1), R=10+rnd()*8; s3.from.set([R*Math.sin(ph)*Math.cos(th),R*Math.sin(ph)*Math.sin(th),R*Math.cos(ph)-6],i*3); s3.del[i]=rnd()*0.5;}
 s3.geo=new THREE.BufferGeometry(); s3.geo.setAttribute('position',new THREE.BufferAttribute(pos,3)); s3.geo.setAttribute('color',new THREE.BufferAttribute(col,3));
 s3.pts=new THREE.Points(s3.geo,new THREE.PointsMaterial({size:26,sizeAttenuation:false,map:DOT,vertexColors:true,transparent:true,alphaTest:.3}));
 s3.g=new THREE.Group(); s3.g.add(s3.pts); s3.scene.add(s3.g);}
const GREY=new THREE.Color('#C9C4B8'), BLUE=new THREE.Color('#2F6BFF');
function s3At(t){const T=t-@{s3-0.04}; const p=s3.geo.attributes.position.array, c=s3.geo.attributes.color.array;
 for(let i=0;i<400;i++){const k=eio((T-s3.del[i])/1.1); const quarter=Math.floor(i/20)<5;
  const lift=quarter?eo((t-@{s3a+0.05})/0.6)*1.6:0;
  for(let j=0;j<3;j++) p[i*3+j]=s3.from[i*3+j]+(s3.to[i*3+j]-s3.from[i*3+j])*k;
  p[i*3+2]+=lift;
  const b=quarter?eo((t-@{s3+0.36}-Math.floor(i/20)*0.07-(i%20)*0.01)/0.25):0; const cc=GREY.clone().lerp(BLUE,b); c[i*3]=cc.r;c[i*3+1]=cc.g;c[i*3+2]=cc.b;}
 s3.geo.attributes.position.needsUpdate=true; s3.geo.attributes.color.needsUpdate=true;
 s3.g.rotation.y=0.55*(1-eo(T/2.2))+Math.sin(T*0.35)*0.08; s3.g.rotation.x=-0.25*(1-eo(T/2.2))+(t>@{s3a+0.05}?-0.18*eo((t-@{s3a+0.05})/1):0);
 s3.r.render(s3.scene,s3.cam);}

/* ---------- S5: particle burst behind 1337 ---------- */
const s5={r:new THREE.WebGLRenderer({canvas:document.getElementById('s5c'),alpha:true,antialias:true})};
s5.r.setPixelRatio(1); s5.r.setSize(1200,760,false);
s5.scene=new THREE.Scene(); s5.cam=new THREE.OrthographicCamera(-600,600,380,-380,0.1,1000); s5.cam.position.z=10;
{const N=520,rnd=W(11); s5.v=new Float32Array(N*2); s5.lag=new Float32Array(N);
 const pos=new Float32Array(N*3), col=new Float32Array(N*3);
 for(let i=0;i<N;i++){const a=rnd()*Math.PI*2, sp=180+rnd()*620; s5.v.set([Math.cos(a)*sp,Math.sin(a)*sp*0.6],i*2); s5.lag[i]=rnd()*0.15;
  const cc=new THREE.Color(rnd()<.7?'#2F6BFF':(rnd()<.5?'#FF4A2E':'#121417')); col.set([cc.r,cc.g,cc.b],i*3);}
 s5.geo=new THREE.BufferGeometry(); s5.geo.setAttribute('position',new THREE.BufferAttribute(pos,3)); s5.geo.setAttribute('color',new THREE.BufferAttribute(col,3));
 s5.mat=new THREE.PointsMaterial({size:13,sizeAttenuation:false,map:DOT,vertexColors:true,transparent:true,alphaTest:.3});
 s5.scene.add(new THREE.Points(s5.geo,s5.mat));}
function s5At(t){const T=t-@{s5a+0.04}; const p=s5.geo.attributes.position.array; const cx=-60, cy=40;
 for(let i=0;i<520;i++){const u=Math.max(0,T-s5.lag[i]); const d=(1-Math.exp(-2.6*u))/2.6; p[i*3]=cx+s5.v[i*2]*d; p[i*3+1]=cy+s5.v[i*2+1]*d+(u>0?u*u*-18:0); p[i*3+2]=0;}
 s5.geo.attributes.position.needsUpdate=true; s5.mat.opacity=T<0?0:Math.max(0,1-Math.max(0,T-1.2)/1.4); s5.r.render(s5.scene,s5.cam);}

/* ---------- S7: 3D capex bars, particle streams, orbiting camera, projected labels ---------- */
const s7={r:new THREE.WebGLRenderer({canvas:document.getElementById('s7c'),alpha:true,antialias:true})};
s7.r.setPixelRatio(1); s7.r.setSize(1920,1080,false);
s7.scene=new THREE.Scene(); s7.cam=new THREE.PerspectiveCamera(32,1920/1080,0.1,200);
s7.scene.add(new THREE.HemisphereLight(0xbfd4ff,0x0a0f1f,1.4)); const dl=new THREE.DirectionalLight(0xffffff,2.2); dl.position.set(4,9,6); s7.scene.add(dl);
const pl=new THREE.PointLight(0x2f6bff,30,20); pl.position.set(0,3,3); s7.scene.add(pl);
const grid=new THREE.GridHelper(30,60,0x2f6bff,0x1b2550); grid.material.transparent=true; grid.material.opacity=.55; s7.scene.add(grid);
const H=[646,1159,1750].map(v=>v/1750*4.6), X=[-2.6,0,2.6], T0=[@{s7a-0.22},@{s7a+1.18},@{s7b+0.72}], DUR=[0.9,1.0,1.1];
s7.bars=[]; const mats=[new THREE.MeshStandardMaterial({color:0x5a6896,metalness:.5,roughness:.3}),
 new THREE.MeshStandardMaterial({color:0x2f6bff,emissive:0x1a3cff,emissiveIntensity:.55,metalness:.4,roughness:.25}),
 new THREE.MeshStandardMaterial({color:0xff4a2e,transparent:true,opacity:.18,emissive:0xff4a2e,emissiveIntensity:.25})];
for(let i=0;i<3;i++){const g=new THREE.BoxGeometry(1.5,1,1.5); g.translate(0,.5,0); const m=new THREE.Mesh(g,mats[i]); m.position.x=X[i]; s7.scene.add(m);
 const e=new THREE.LineSegments(new THREE.EdgesGeometry(g),new THREE.LineBasicMaterial({color:i===2?0xff4a2e:0x9fb4ff,transparent:true,opacity:i===2?1:.6})); e.position.x=X[i]; s7.scene.add(e); s7.bars.push([m,e]);}
{const N=1800,rnd=W(23); s7.ph=new Float32Array(N); s7.off=new Float32Array(N*2); s7.bi=new Uint8Array(N); s7.sp=new Float32Array(N);
 const pos=new Float32Array(N*3), col=new Float32Array(N*3);
 for(let i=0;i<N;i++){const b=i%3; s7.bi[i]=b; s7.ph[i]=rnd(); s7.sp[i]=0.25+rnd()*0.35; const r=0.6+rnd()*2.2, a=rnd()*Math.PI*2; s7.off.set([Math.cos(a)*r,Math.sin(a)*r],i*2); s7.rr=s7.rr||new Float32Array(N); s7.rr[i]=r;
  const cc=new THREE.Color(b===2?'#FF6A4E':(rnd()<.5?'#6E9BFF':'#BFD0FF')); col.set([cc.r,cc.g,cc.b],i*3);}
 s7.geo=new THREE.BufferGeometry(); s7.geo.setAttribute('position',new THREE.BufferAttribute(pos,3)); s7.geo.setAttribute('color',new THREE.BufferAttribute(col,3));
 s7.mat=new THREE.PointsMaterial({size:0.24,map:GLOW,vertexColors:true,transparent:true,depthWrite:false,blending:THREE.AdditiveBlending});
 s7.scene.add(new THREE.Points(s7.geo,s7.mat));}
const v3=new THREE.Vector3(); const lab=(id,x,y,z,dx,dy)=>{const el=document.getElementById(id); if(!el) return; v3.set(x,y,z).project(s7.cam); el.style.left=((v3.x+1)/2*1920+dx)+'px'; el.style.top=((1-v3.y)/2*1080+dy)+'px';};
function s7At(t){const T=t-@{s7-0.06}, k=clamp(T/12.2); const ang=-0.42+0.28*eio(k);
 s7.cam.position.set(Math.sin(ang)*13.5+0.6,4.4+1.2*(1-eio(k)),Math.cos(ang)*13.5); s7.cam.lookAt(1.2,2.0,0);
 const g=[0,1,2].map(i=>eo((t-T0[i])/DUR[i]));
 for(let i=0;i<3;i++){const h=Math.max(0.001,H[i]*g[i]); s7.bars[i][0].scale.y=h; s7.bars[i][1].scale.y=h; s7.bars[i][0].visible=s7.bars[i][1].visible=g[i]>0.001;}
 const p=s7.geo.attributes.position.array;
 for(let i=0;i<1800;i++){const b=s7.bi[i]; const top=Math.max(0.5,H[b]*g[b]-0.05); const f=((T*s7.sp[i]+s7.ph[i])%1); const conv=eo(f*1.4);
  const fac=1-conv*(1-0.55/s7.rr[i]); p[i*3]=X[b]+s7.off[i*2]*fac; p[i*3+1]=f*top; p[i*3+2]=s7.off[i*2+1]*fac;}
 s7.geo.attributes.position.needsUpdate=true; s7.mat.opacity=clamp(T/0.8)*0.9;
 s7.r.render(s7.scene,s7.cam);
 for(let i=0;i<3;i++){lab('s7v'+(i+1),X[i],H[i]*g[i]+0.45,0,-160,-115); lab('s7l'+(i+1),X[i],0,1.4,-160,0);} }

function renderAt(t){ if(t>=@{s3-0.24}&&t<=@{s4+0.2}) s3At(t); if(t>=@{s5a-0.16}&&t<=@{s6+0.14}) s5At(t); if(t>=@{s7-0.26}&&t<=@{s8+0.18}) s7At(t); }
window.addEventListener('hf-seek',(e)=>renderAt(e.detail.time));
renderAt(window.__hfThreeTime||0);
</script>
</body>
</html>
