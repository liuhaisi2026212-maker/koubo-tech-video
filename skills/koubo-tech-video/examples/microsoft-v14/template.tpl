<!doctype html>
<html lang="zh">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=1920, height=1080" />
<title>微软主动离职 · 柳爷不迷糊</title>
<script src="assets/gsap.min.js"></script>
<style>
@font-face { font-family: "NSC"; src: url("assets/fonts/NotoSansSC.ttf"); font-weight: 100 900; }
@font-face { font-family: "Geist"; src: url("assets/fonts/Geist.ttf"); font-weight: 100 900; }
@font-face { font-family: "GeistMono"; src: url("assets/fonts/GeistMono.ttf"); font-weight: 100 900; }
:root { --acc:#4D8DFF; --acc-rgb:77,141,255; --warn:#FF4A36; --warn-rgb:255,74,54; --ink:#EEF1F6; --dim:#8A92A3; --mute:#5E6676; --bg:#040507; }
body { margin:0; background:var(--bg); font-family:"NSC", sans-serif; }
#root { position:relative; width:100%; height:100%; overflow:hidden; background:var(--bg); }
#world { position:absolute; inset:0; }
#bg3d { position:absolute; inset:0; width:1920px; height:1080px; z-index:1; }
#vig { position:absolute; inset:0; z-index:2; pointer-events:none;
  background: radial-gradient(120% 95% at 62% 45%, rgba(4,5,7,0) 45%, rgba(4,5,7,.5) 80%, rgba(4,5,7,.88) 100%),
              linear-gradient(90deg, rgba(4,5,7,.55) 0%, rgba(4,5,7,.2) 38%, rgba(4,5,7,0) 58%); }
#grain { position:absolute; inset:-64px; z-index:20; pointer-events:none; opacity:.08; mix-blend-mode:screen; }
#flash { position:absolute; inset:0; z-index:15; pointer-events:none; background:radial-gradient(closest-side, rgba(var(--warn-rgb),.0), rgba(var(--warn-rgb),.45)); opacity:0; }

/* full-screen presenter backdrop: the same footage, blurred, fills the frame */
.fxbg { position:absolute; inset:0; z-index:2; opacity:0; overflow:hidden; background:#07080c; }
.fxbg::after { content:""; position:absolute; inset:0; background:linear-gradient(90deg, rgba(4,5,7,.88) 0%, rgba(4,5,7,.55) 40%, rgba(4,5,7,0) 70%); }
.fxpat { position:absolute; left:-200px; top:-200px; width:2400px; height:1600px; display:grid; grid-template-columns:repeat(16,150px); grid-auto-rows:150px; font-family:"Geist"; font-weight:800; font-size:110px; line-height:150px; text-align:center; }
.gt { position:absolute; inset:0; z-index:8; opacity:0; overflow:hidden; background:#06070a; display:flex; flex-direction:column; justify-content:center; }
.gt .row { text-align:center; font-weight:900; font-size:230px; line-height:1.0; white-space:nowrap; color:transparent; -webkit-text-stroke:2px rgba(255,255,255,.18); }
.gt .row.hot { color:var(--ink); -webkit-text-stroke:0; font-size:300px; }
#hostbgw { position:absolute; inset:0; z-index:1; opacity:0; overflow:hidden; }
#hostbg { position:absolute; left:0; top:-420px; width:1920px; height:3413px; object-fit:cover; filter:blur(36px) brightness(.42) saturate(1.1); }
#hostbgw::after { content:""; position:absolute; inset:0; background:linear-gradient(90deg, rgba(4,5,7,.92) 0%, rgba(4,5,7,.7) 40%, rgba(4,5,7,.1) 70%); }

/* presenter */
#floorGlow { position:absolute; left:1150px; top:890px; width:524px; height:90px; z-index:2; border-radius:50%;
  background: radial-gradient(closest-side, rgba(var(--acc-rgb),.38), rgba(var(--acc-rgb),0)); opacity:0; }
#hostwrap { position:absolute; left:0; top:0; width:1080px; height:1920px; z-index:6; transform-origin:0 0; }
#glow { position:absolute; inset:0; border-radius:42px;
  box-shadow: 0 0 0 9px var(--acc), 0 0 60px 16px rgba(var(--acc-rgb),.75), 0 0 200px 60px rgba(var(--acc-rgb),.28); opacity:0; }
#frame { position:absolute; inset:0; border-radius:42px; overflow:hidden; background:#000; clip-path:circle(2400px at 580px 560px); }
#host { width:100%; height:100%; display:block; object-fit:cover; transform-origin:54% 30%; }
#edge { position:absolute; inset:-6px; width:1092px; height:1932px; overflow:visible; }
#edge rect { fill:none; stroke:#CFE0FF; stroke-width:9; }
#ring { position:absolute; left:-20px; top:-40px; width:1200px; height:1200px; border-radius:50%; box-sizing:border-box; border:18px solid #CFE0FF;
  box-shadow:0 0 50px 14px rgba(var(--acc-rgb),.8), inset 0 0 40px rgba(var(--acc-rgb),.5); opacity:0; }

/* content */
.beat { position:absolute; z-index:5; opacity:0; }
.col { left:120px; top:120px; width:960px; height:790px; display:flex; flex-direction:column; justify-content:center; }
.m { position:relative; overflow:hidden; padding:.06em 0 .12em; margin:-.06em 0 -.12em; }
.ln { display:block; }
.eb { font-family:"GeistMono", monospace; font-size:20px; letter-spacing:5px; color:var(--acc); text-transform:uppercase; margin-bottom:28px; white-space:nowrap; }
.eb::before { content:""; display:inline-block; width:34px; height:2px; background:var(--acc); vertical-align:middle; margin-right:16px; }
.h { font-weight:800; font-size:124px; line-height:1.12; color:var(--ink); letter-spacing:2px; white-space:nowrap; }
.h.s { font-size:96px; } .h.xs { font-size:80px; } .h.xl { font-size:170px; }
.a { color:var(--acc); text-shadow:0 0 34px rgba(var(--acc-rgb),.45); }
.w { color:var(--warn); text-shadow:0 0 34px rgba(var(--warn-rgb),.5); }
.d { color:#5A6273; }
.en { font-family:"Geist"; font-weight:600; font-size:22px; letter-spacing:7px; color:var(--mute); text-transform:uppercase; margin-top:24px; white-space:nowrap; }
.lab { font-weight:600; font-size:34px; color:var(--dim); letter-spacing:1px; white-space:nowrap; }
.lab b { font-weight:800; color:var(--ink); }
.num { font-family:"Geist"; font-weight:800; line-height:.95; color:var(--ink); letter-spacing:-5px; font-variant-numeric:tabular-nums; white-space:nowrap; }
.num small { font-family:"NSC"; font-weight:800; font-size:.3em; letter-spacing:0; color:var(--acc); margin-left:14px; }
.later { opacity:0; }
.wheel { display:inline-flex; align-items:baseline; font-variant-numeric:tabular-nums; }
.wheel .dg { position:relative; display:inline-block; height:1em; line-height:1em; overflow:hidden; }
.wheel .st { display:grid; }
.wheel .st span { height:1em; line-height:1em; }
.glass { border-radius:20px; background:linear-gradient(160deg, rgba(255,255,255,.09), rgba(255,255,255,.025)); border:1.5px solid rgba(var(--acc-rgb),.35);
  box-shadow:0 0 40px rgba(var(--acc-rgb),.14), 0 40px 90px rgba(0,0,0,.55); }
.pxcard { position:absolute; width:420px; padding:24px; box-sizing:border-box; background:#0e1424; border:6px solid #2b3a66; box-shadow:0 0 0 6px #0a0f1c, 0 30px 60px rgba(0,0,0,.5); }
.pxcard canvas { display:block; width:372px; height:260px; image-rendering:pixelated; }
.pxlab { font-family:"GeistMono"; font-weight:700; font-size:30px; color:#9fd0ff; letter-spacing:4px; margin-top:16px; text-align:center; }
.stk { position:absolute; padding:14px 30px; border-radius:18px; background:#F6F3EC; color:#151515; font-weight:900; font-size:44px; white-space:nowrap; border:7px solid #fff; box-shadow:0 14px 30px rgba(0,0,0,.5); }
.pol { position:absolute; width:500px; padding:18px 18px 70px; background:#fff; box-shadow:0 22px 40px rgba(0,0,0,.35); }
.pol img { display:block; width:464px; height:300px; object-fit:cover; }
.pol span { position:absolute; left:24px; bottom:16px; font-weight:900; font-size:36px; color:#1b1b1b; }
.pol .tape { position:absolute; top:-22px; width:170px; height:44px; background:rgba(255,236,170,.75); }
.walker { position:absolute; width:150px; height:118px; }
.walker .cd { position:absolute; left:0; top:0; width:150px; height:84px; border-radius:16px; background:#F4F2EC; display:flex; align-items:center; justify-content:center; font-weight:900; font-size:32px; box-shadow:0 10px 24px rgba(0,0,0,.45); }
.walker .eye { position:absolute; top:-12px; width:16px; height:16px; border-radius:50%; background:#fff; border:3px solid #1b1b1b; box-sizing:border-box; }
.walker .leg { position:absolute; top:82px; width:7px; height:34px; border-radius:4px; background:#E9E6DD; transform-origin:50% 0; }
.walker .wow { position:absolute; left:110px; top:-62px; font-family:Geist; font-weight:800; font-size:46px; color:#FF4A36; opacity:0; }
.stamp { display:inline-block; padding:0 22px; border:8px solid var(--warn); border-radius:16px; color:var(--warn); line-height:1.15; text-shadow:0 0 24px rgba(var(--warn-rgb),.6); box-shadow:0 0 30px rgba(var(--warn-rgb),.4), inset 0 0 20px rgba(var(--warn-rgb),.25); }
/* glitch word */
.gw { position:relative; display:inline-block; }
.gw i { font-style:normal; position:absolute; left:0; top:0; opacity:0; }
.gw .gc { color:#38E1FF; mix-blend-mode:screen; } .gw .gr { color:#FF2D55; mix-blend-mode:screen; }
/* cards 01 02 */
.tcard { width:600px; padding:26px 32px; margin-top:22px; display:flex; gap:26px; align-items:center; font-size:40px; font-weight:800; color:var(--ink); white-space:nowrap; }
.tcard i { font-style:normal; font-family:"Geist"; font-weight:800; font-size:54px; color:var(--acc); }
/* news */
.shot { position:relative; border-radius:14px; overflow:hidden; background:#fff;
  box-shadow: 0 0 0 1.5px rgba(var(--acc-rgb),.6), 0 0 60px rgba(var(--acc-rgb),.3), 0 50px 100px rgba(0,0,0,.65); }
.shot img { display:block; width:100%; height:100%; object-fit:cover; }
.hl { position:absolute; background:rgba(255,217,59,.55); mix-blend-mode:multiply; transform-origin:0 50%; border-radius:4px; transform:scaleX(0); }
/* dots */
#dots { display:grid; grid-template-columns:repeat(24, 22px); gap:12px; }
#dots i { display:block; width:22px; height:22px; border-radius:50%; background:#1C212B; }
#qbr { position:absolute; height:16px; border:3px solid var(--acc); border-bottom:none; border-radius:6px 6px 0 0; transform-origin:0 50%; }
/* timeline */
.tline { position:relative; width:860px; height:150px; margin-top:64px; }
.tline .rail { position:absolute; left:10px; right:10px; top:10px; height:2px; background:rgba(255,255,255,.14); }
.tline .fill { position:absolute; left:10px; width:840px; top:10px; height:3px; background:var(--acc); box-shadow:0 0 14px rgba(var(--acc-rgb),.9); transform-origin:0 50%; transform:scaleX(0); }
.tline .nd { position:absolute; top:0; width:22px; height:22px; border-radius:50%; background:#1A1E26; border:2px solid #3A414F; box-sizing:border-box; }
.tline .tx { position:absolute; top:46px; width:280px; }
.tline .tx b { display:block; font-family:"Geist"; font-weight:800; font-size:40px; color:var(--ink); }
.tline .tx span { font-size:28px; color:var(--dim); font-weight:600; }
.strike { position:absolute; left:-4%; top:52%; height:10px; width:108%; background:var(--warn); transform-origin:0 50%; transform:scaleX(0); border-radius:5px; box-shadow:0 0 18px rgba(var(--warn-rgb),.7); }
/* profit bars */
.hbar { position:relative; height:64px; border-radius:6px; transform-origin:0 50%; }
.hrow { display:flex; align-items:center; gap:28px; margin-top:22px; }
.hrow .k { width:150px; font-size:30px; font-weight:700; color:var(--dim); white-space:nowrap; }
.hrow .v { font-family:"Geist"; font-weight:800; font-size:44px; color:var(--ink); white-space:nowrap; }
.chip { display:inline-flex; align-items:center; gap:12px; padding:10px 24px; border:2px solid rgba(var(--acc-rgb),.75); border-radius:999px;
  font-family:"Geist"; font-weight:800; font-size:40px; color:var(--acc); background:rgba(4,5,7,.7); box-shadow:0 0 30px rgba(var(--acc-rgb),.35); white-space:nowrap; }
/* chip die */
#die { position:absolute; width:330px; height:330px; }
#die .pkg { position:absolute; inset:40px; border-radius:18px; background:linear-gradient(145deg,#1B2232,#0A0D14); border:2px solid rgba(var(--acc-rgb),.6);
  box-shadow:0 0 60px rgba(var(--acc-rgb),.45), inset 0 0 30px rgba(var(--acc-rgb),.2); }
#die .core { position:absolute; inset:95px; border-radius:8px; background:
  repeating-linear-gradient(0deg, rgba(var(--acc-rgb),.35) 0 2px, transparent 2px 14px), repeating-linear-gradient(90deg, rgba(var(--acc-rgb),.35) 0 2px, transparent 2px 14px), #0E1630;
  box-shadow:0 0 40px rgba(var(--acc-rgb),.8); }
#die .pins { position:absolute; inset:0; background:
  repeating-linear-gradient(90deg, transparent 0 62px, #8EA6D8 62px 70px, transparent 70px 84px) 0 0 / 100% 40px no-repeat,
  repeating-linear-gradient(90deg, transparent 0 62px, #8EA6D8 62px 70px, transparent 70px 84px) 0 100% / 100% 40px no-repeat,
  repeating-linear-gradient(0deg, transparent 0 62px, #8EA6D8 62px 70px, transparent 70px 84px) 0 0 / 40px 100% no-repeat,
  repeating-linear-gradient(0deg, transparent 0 62px, #8EA6D8 62px 70px, transparent 70px 84px) 100% 0 / 40px 100% no-repeat; opacity:.75; }
#die .lbl { position:absolute; left:0; right:0; bottom:-56px; text-align:center; font-family:"GeistMono"; font-size:20px; letter-spacing:5px; color:var(--dim); }
/* 3D bar labels */
.bv { position:absolute; width:240px; text-align:center; font-family:"Geist"; font-weight:800; font-size:62px; color:var(--ink); letter-spacing:-1px; text-shadow:0 0 20px rgba(0,0,0,.8); }
.bl { position:absolute; width:240px; text-align:center; font-family:"GeistMono"; font-size:20px; letter-spacing:3px; color:var(--dim); }
/* balance */
#bal { position:relative; width:960px; height:500px; }
#bal .post { position:absolute; left:474px; top:96px; width:12px; height:340px; background:linear-gradient(#5B6680,#262C38); border-radius:6px; }
#bal .foot { position:absolute; left:380px; top:430px; width:200px; height:14px; background:#3A4252; border-radius:7px; }
#beam { position:absolute; left:160px; top:90px; width:640px; height:12px; border-radius:6px; background:linear-gradient(90deg,#8EA6D8,#CFE0FF,#8EA6D8); transform-origin:50% 50%; box-shadow:0 0 20px rgba(var(--acc-rgb),.5); }
#bal .hub { position:absolute; left:466px; top:82px; width:28px; height:28px; border-radius:50%; background:var(--acc); box-shadow:0 0 20px var(--acc); }
.pan { position:absolute; top:96px; width:240px; height:230px; }
.pan .str { position:absolute; left:118px; top:0; width:2px; height:150px; background:rgba(207,224,255,.6); }
.pan .dish { position:absolute; left:0; top:150px; width:240px; height:16px; border-radius:0 0 120px 120px; background:#8EA6D8; box-shadow:0 0 16px rgba(var(--acc-rgb),.5); }
#slip { position:absolute; left:40px; top:52px; width:160px; height:96px; border-radius:8px; background:#F1EEE6; padding:12px 14px; box-sizing:border-box; font-size:22px; font-weight:800; color:#222; }
#slip i { display:block; height:6px; background:#CFC9BA; margin-top:8px; border-radius:3px; }
#gpu { position:absolute; left:8px; top:46px; width:224px; height:102px; border-radius:12px; background:linear-gradient(135deg,#232B40,#0B0F1A); border:2px solid rgba(var(--acc-rgb),.7); box-shadow:0 0 30px rgba(var(--acc-rgb),.6); }
#gpu b { position:absolute; top:12px; width:78px; height:78px; border-radius:50%; background:repeating-conic-gradient(#3A4A7A 0 20deg,#131A30 20deg 40deg); border:3px solid #4A5C94; }
/* legacy cards */
.lcard { position:absolute; width:520px; height:300px; display:flex; flex-direction:column; justify-content:center; padding:0 50px; box-sizing:border-box; }
.lcard b { font-family:"Geist"; font-weight:800; font-size:104px; letter-spacing:-3px; color:var(--ink); line-height:1; }
.lcard span { font-family:"GeistMono"; font-size:22px; letter-spacing:4px; color:var(--dim); margin-top:18px; }
#legacy { position:absolute; font-size:90px; font-weight:900; }
/* mail */
#mail { position:absolute; width:900px; padding:40px 44px; box-sizing:border-box; }
#mail .hd { display:flex; align-items:center; gap:20px; font-size:28px; font-weight:700; color:#DDE4FF; }
#mail .av { width:62px; height:62px; border-radius:50%; background:var(--acc); color:#fff; font-family:"Geist"; font-weight:800; font-size:26px; display:flex; align-items:center; justify-content:center; }
#mail .sub { font-size:22px; color:var(--dim); font-weight:500; }
#mail h4 { margin:30px 0 8px; font-family:"Geist"; font-weight:800; font-size:56px; color:#fff; letter-spacing:-1px; }
#mail h5 { margin:0 0 36px; font-size:32px; color:var(--dim); font-weight:700; }
.btn { display:inline-flex; align-items:center; justify-content:center; height:92px; border-radius:16px; font-weight:900; font-size:36px; white-space:nowrap; }
#acc { width:440px; background:var(--acc); color:#fff; box-shadow:0 0 30px rgba(var(--acc-rgb),.5); }
#rej { width:300px; margin-left:24px; background:#232833; color:#C9CFDA; border:2px solid #3A4252; box-sizing:border-box; }
#cash { position:absolute; left:44px; top:440px; transform-origin:0 0; }
#cursor { position:absolute; width:56px; height:56px; z-index:8; }
/* split */
.half { position:absolute; top:0; bottom:0; width:960px; }
.half h3 { position:absolute; top:470px; margin:0; font-weight:900; font-size:120px; line-height:1; }
.half .it { position:absolute; font-size:44px; font-weight:800; color:var(--ink); white-space:nowrap; display:flex; gap:20px; align-items:center; }
.half .it i { font-style:normal; font-family:"Geist"; font-size:34px; width:50px; height:50px; border-radius:50%; display:flex; align-items:center; justify-content:center; }
/* tiles */
#tiles { display:grid; grid-template-columns:repeat(8, 100px); gap:14px; margin-top:40px; perspective:900px; }
#tiles .t { position:relative; height:70px; transform-style:preserve-3d; }
#tiles .t b, #tiles .t u, #tiles .t s { position:absolute; inset:0; border-radius:10px; backface-visibility:hidden; text-decoration:none; }
#tiles .t b { background:#141922; border:1.5px solid #2A3140; }
#tiles .t b::after { content:""; position:absolute; left:34px; top:20px; width:32px; height:30px; border-radius:6px; background:#2A3140; }
#tiles .t u { background:linear-gradient(145deg,#FF5A44,#B3241A); transform:rotateY(180deg); box-shadow:0 0 20px rgba(var(--warn-rgb),.5); font-family:"Geist"; font-weight:800; font-size:22px; color:#fff; display:flex; align-items:center; justify-content:center; }
#tiles .t s { background:#2B303A; border:1.5px solid #3D4452; opacity:0; transform-origin:50% 0; }
/* network, shield */
svg.vis { position:absolute; overflow:visible; }
/* path */
.step { display:flex; align-items:center; gap:30px; height:130px; }
.step b { width:66px; height:66px; border-radius:50%; flex:none; border:2px solid #3A414F; color:var(--dim); font-family:"GeistMono"; font-weight:600; font-size:24px; display:flex; align-items:center; justify-content:center; box-sizing:border-box; background:#0B0D12; }
.step span { font-weight:900; font-size:56px; color:var(--ink); white-space:nowrap; }
#vr { position:absolute; left:32px; top:66px; width:2px; height:260px; background:var(--acc); transform-origin:50% 0; box-shadow:0 0 12px rgba(var(--acc-rgb),.9); }
#oss { position:absolute; width:760px; height:428px; border-radius:14px; overflow:hidden;
  box-shadow: 0 0 0 1.5px rgba(var(--acc-rgb),.6), 0 0 60px rgba(var(--acc-rgb),.3), 0 50px 100px rgba(0,0,0,.65); }
#oss img { width:100%; height:100%; object-fit:cover; display:block; }
/* people */
#ppl { display:grid; grid-template-columns:repeat(10, 70px); gap:18px 20px; margin-top:44px; }
#ppl .p { position:relative; width:70px; height:80px; }
#ppl .p svg { position:absolute; inset:0; }
/* follow */
.follow { display:flex; align-items:center; gap:30px; width:780px; padding:30px 34px; box-sizing:border-box; margin-top:50px; }
.follow img { width:120px; height:120px; border-radius:50%; object-fit:cover; box-shadow:0 0 0 3px var(--acc); }
.follow .nm { font-weight:900; font-size:50px; color:var(--ink); white-space:nowrap; }
.follow .sub { font-weight:600; font-size:28px; color:var(--dim); margin-top:6px; white-space:nowrap; }
#fbtn { margin-left:auto; padding:18px 34px; border-radius:16px; background:#FE2C55; color:#fff; font-weight:900; font-size:36px; white-space:nowrap; box-shadow:0 0 30px rgba(254,44,85,.5); }

.hud { position:absolute; z-index:17; font-family:"GeistMono"; font-size:19px; letter-spacing:3px; color:#7C8596; }
#chap { left:64px; top:52px; }
#brand { left:64px; bottom:50px; font-family:"NSC"; font-weight:800; font-size:24px; letter-spacing:1px; color:#C9CFDA; }
#brand i { display:inline-block; width:10px; height:10px; border-radius:50%; background:var(--acc); margin-right:12px; vertical-align:middle; box-shadow:0 0 12px var(--acc); }
#tc { right:64px; bottom:52px; }
#pips { right:250px; bottom:56px; display:flex; gap:6px; }
#pips i { display:block; width:10px; height:10px; border-radius:2px; background:#2A303B; }
</style>
</head>
<body>
<div id="root" data-composition-id="main" data-start="0" data-width="1920" data-height="1080" data-duration="115.75" data-fps="60">
<div id="world">
  <canvas id="bg3d" width="1920" height="1080"></canvas>
  <div id="vig"></div>
  <div id="fxMoney" class="fxbg"><div class="fxpat" id="fxMoneyPat"></div></div>
  <div id="fxComic" class="fxbg" style="background:radial-gradient(circle at 70% 45%, #FFD23F 0%, #FF8A3D 45%, #E8372C 100%);"><div style="position:absolute;inset:-50%;background:repeating-conic-gradient(from 0deg at 62% 48%, rgba(255,255,255,.22) 0deg 6deg, rgba(255,255,255,0) 6deg 14deg);" id="fxRays"></div><div style="position:absolute;inset:0;background-image:radial-gradient(rgba(120,20,10,.35) 3px, transparent 3.5px);background-size:22px 22px;"></div></div>
  <div id="fxQ" class="fxbg"><div class="fxpat" id="fxQPat"></div></div>
  <div id="hostbgw"><video id="hostbg" class="clip" src="assets/host.mp4" muted playsinline data-start="0" data-duration="115.75" data-track-index="4"></video></div>
  <audio id="vo" src="assets/vo.m4a" data-start="0" data-duration="115.75" data-track-index="9" data-volume="1"></audio>

  <div id="floorGlow"></div>
  <div id="hostwrap"><div id="glow"></div><div id="frame"><video id="host" class="clip" src="assets/host.mp4" muted playsinline data-start="0" data-duration="115.75" data-track-index="3"></video></div>
    <svg id="edge" viewBox="0 0 1092 1932"><rect id="edgeR" x="6" y="6" width="1080" height="1920" rx="42" ry="42" pathLength="1000"/></svg><div id="ring"></div></div>

  <!-- 0.0 这招挺阴的 -->
  <div class="beat col" id="b1" style="justify-content:flex-start;padding-top:10px;"><div class="eb fx">Microsoft · Voluntary Exit Offer</div>
    <div class="h s"><div class="m"><span class="ln">这一招</span></div><div class="m"><span class="ln">挺<span class="gw" id="yin"><span id="yin0">阴</span><i class="gc">阴</i><i class="gr">阴</i></span>的</span></div></div>
    <div class="en fx">A shady move</div></div>
  <!-- 1.4 中国企业千万别学 -->
  <div class="beat col" id="b2" style="justify-content:flex-start;padding-top:10px;"><div class="eb fx">To every boss in China</div>
    <div class="h s"><div class="m"><span class="ln">中国企业</span></div><div class="m" style="overflow:visible"><span class="ln">千万<span id="stamp1" style="color:#FF4A36;text-shadow:0 0 30px rgba(255,74,54,.5);">别学</span></span></div></div></div>
  <!-- 3.0 两件事 -->
  <div class="beat col" id="b3" style="justify-content:flex-start;padding-top:10px;">
    <div class="h s"><div class="m"><span class="ln">这条新闻里</span></div><div class="m"><span class="ln">我看到<span class="a">两件事</span></span></div></div>
    </div>


  <!-- opening theatre: a smiling exit-offer envelope whose shadow is a shark; Chinese companies walk up to copy it and get stamped back -->
  <div id="op" style="position:absolute;left:0;top:0;width:1920px;height:1080px;z-index:4;">
   <div id="opS" style="position:absolute;left:0;top:0;width:1150px;height:1080px;">
    <div id="spot" style="position:absolute;left:180px;top:300px;width:900px;height:560px;border-radius:50%;background:radial-gradient(closest-side, rgba(255,244,220,.42), rgba(255,244,220,.14) 62%, rgba(255,244,220,0));"></div>
    <div style="position:absolute;left:0;top:800px;width:1150px;height:2px;background:linear-gradient(90deg,rgba(255,255,255,0),rgba(255,255,255,.25),rgba(255,255,255,0));"></div>
    <svg id="shadow" viewBox="0 0 400 300" style="position:absolute;left:350px;top:360px;width:520px;height:390px;overflow:visible;filter:blur(2px);">
      <rect id="shEnv" x="70" y="150" width="250" height="150" rx="12" fill="rgba(0,0,0,.7)"/>
      <g id="shShark" opacity="0" fill="rgba(2,2,4,.92)">
        <path d="M400 135 C350 80 280 55 250 55 L215 -10 L180 62 C130 70 80 95 30 128 L100 140 C150 150 260 160 400 150 Z"/><path d="M38 131.0 L44 146.0 L50 133.0 Z"/><path d="M50 132.9 L56 147.4 L62 134.9 Z"/><path d="M62 134.8 L68 148.8 L74 136.8 Z"/><path d="M74 136.7 L80 150.2 L86 138.7 Z"/><path d="M86 138.6 L92 151.6 L98 140.6 Z"/>
        <g id="jawL"><path d="M40 162 L100 146 C160 156 260 166 400 158 L400 168 C360 182 300 200 240 205 C160 212 80 195 40 162 Z"/><path d="M46 160.0 L51 146.0 L56 158.0 Z"/><path d="M57 157.6 L62 144.4 L67 155.6 Z"/><path d="M68 155.2 L73 142.8 L78 153.2 Z"/><path d="M79 152.8 L84 141.2 L89 150.8 Z"/><path d="M90 150.4 L95 139.6 L100 148.4 Z"/></g>
        <circle cx="122" cy="104" r="8" fill="#FF3B2A"/></g></svg>
    <svg id="env" viewBox="0 0 340 240" style="position:absolute;left:390px;top:560px;width:340px;height:240px;overflow:visible;">
      <rect x="10" y="30" width="320" height="200" rx="14" fill="#F4F2EC"/>
      <path d="M12 40 L170 150 L328 40" fill="none" stroke="#D6D0C2" stroke-width="4"/>
      <g id="eyesNice"><circle cx="118" cy="182" r="9" fill="#1b1b1b"/><circle cx="222" cy="182" r="9" fill="#1b1b1b"/><path d="M138 200 Q170 222 202 200" fill="none" stroke="#1b1b1b" stroke-width="6" stroke-linecap="round"/></g>
      <g id="eyesSly" opacity="0"><path d="M104 182 L134 186" stroke="#1b1b1b" stroke-width="8" stroke-linecap="round"/><path d="M206 186 L236 182" stroke="#1b1b1b" stroke-width="8" stroke-linecap="round"/><path d="M96 166 L136 176" stroke="#1b1b1b" stroke-width="6" stroke-linecap="round"/><path d="M204 176 L244 166" stroke="#1b1b1b" stroke-width="6" stroke-linecap="round"/><path d="M132 204 Q178 214 214 194" fill="none" stroke="#1b1b1b" stroke-width="6" stroke-linecap="round"/></g>
      <path id="flap" d="M10 42 Q10 30 24 30 L316 30 Q330 30 330 42 L170 150 Z" fill="#E8E3D7"/>
      <g id="seal"><rect x="150" y="116" width="19" height="19" fill="#F25022"/><rect x="171" y="116" width="19" height="19" fill="#7FBA00"/><rect x="150" y="137" width="19" height="19" fill="#00A4EF"/><rect x="171" y="137" width="19" height="19" fill="#FFB900"/></g>
      <path d="M20 22 C -6 0 6 -18 30 6 C 40 -18 64 -8 40 22 Z" fill="#E8372C"/>
    </svg>
    <div id="letter" style="position:absolute;left:420px;top:560px;width:280px;height:92px;border-radius:6px;overflow:hidden;opacity:0;box-shadow:0 20px 50px rgba(0,0,0,.5);"><img src="assets/img/news-crop.png" alt="" style="width:100%;height:100%;object-fit:cover;"></div>
    <div id="walkers"></div>
    <div id="stampOp" style="position:absolute;left:250px;top:640px;opacity:0;"><span class="stamp" style="font-size:96px;display:inline-block;">别学</span></div>
   </div>
    <div class="tcard glass" id="tc1" style="position:absolute;left:120px;top:690px;margin:0;opacity:0;"><i>01</i>微软到底在干什么</div>
    <div class="tcard glass" id="tc2" style="position:absolute;left:800px;top:690px;margin:0;opacity:0;"><i>02</i>这事跟你有什么关系</div>
  </div>
  <!-- 6.4 news (presenter in the circle) -->
  <div class="beat" id="b4" style="left:120px;top:150px;width:1300px;height:760px;">
    <div class="eb fx">2026.10.26 · CNBC</div>
    <div class="shot" id="news" style="width:1240px;height:403px;"><img src="assets/img/news-crop.png" alt="">
      <div class="hl" id="hl60" style="left:31px;top:158px;width:574px;height:58px;"></div>
      <div class="hl" id="hlvb" style="left:729px;top:86px;width:364px;height:58px;"></div></div>
    <div class="lab later" id="b4l" style="margin-top:40px;font-size:40px;"><b class="a">6 万</b>名员工 · 收到<b>“自愿买断”</b>邀请</div></div>
  <!-- 10.2 60,000 / 1/4 -->
  <div class="beat" id="b5" style="left:0;top:0;width:1920px;height:1080px;">
    <div style="position:absolute;left:50%;top:640px;transform:translateX(-50%);padding:26px 56px 30px;border-radius:28px;background:rgba(4,5,7,.72);box-shadow:0 0 60px rgba(0,0,0,.6);text-align:center;">
      <div class="num" style="font-size:150px;"><span class="wheel" id="n60" data-value="60,000"></span><small>人</small></div>
      <div class="lab later" id="b5q" style="margin-top:10px;">差不多是微软全员的 <b style="color:#FFC04D">1/4</b></div></div>
    <div id="dots" style="display:none"></div><div id="qbr" style="display:none"></div><div id="qlab" style="display:none"></div></div>
  <!-- 12.8 not laid off -->
  <div class="beat col" id="b6"><div class="eb fx">注意</div>
    <div class="h"><div class="m"><span class="ln">收到<span class="a">邀请</span></span></div><div class="m"><span class="ln later" id="b6b" style="position:relative;display:inline-block;">已经被裁<span class="strike" id="strk6"></span></span></div></div>
    <div class="en fx">Invited · not laid off</div></div>
  <!-- 16.5 timeline -->
  <div class="beat col" id="b7">
    <div class="h s"><div class="m"><span class="ln">走不走</span></div><div class="m"><span class="ln"><span class="a">你自己定</span></span></div></div>
    <div class="tline fx"><div class="rail"></div><div class="fill" id="tfill"></div>
      <div class="nd" id="nd1" style="left:0"></div><div class="nd" id="nd2" style="left:419px"></div><div class="nd" id="nd3" style="left:838px"></div>
      <div class="tx" style="left:0"><b>10.26</b><span>收到邀请</span></div>
      <div class="tx later" id="tx2" style="left:330px;text-align:center;width:200px;"><b>12 月初</b><span>给答复</span></div>
      <div class="tx later" id="tx3" style="left:700px;text-align:right;width:160px;"><b>12.31</b><span>走人</span></div></div></div>
  <!-- 19.6 跟你有关系 -->
  <div class="beat col" id="b8">
    <div class="h"><div class="m"><span class="ln">先别觉得</span></div><div class="m"><span class="ln">跟你<span class="a">没关系</span></span></div></div>
    <div class="lab later" id="b8s" style="margin-top:34px;">你听我说完</div></div>
  <!-- 22.1 混得不行？→ 24.0 恰恰相反 -->
  <div class="beat col" id="b9">
    <div style="position:relative;height:300px;">
      <div class="h s" id="h9" style="position:absolute;left:0;top:0;"><div class="m"><span class="ln">微软这两年</span></div><div class="m"><span class="ln">混得<span class="w">不行</span>了？</span></div></div>
      <div class="h xl" id="h10" style="position:absolute;left:0;top:-20px;"><div class="m"><span class="ln later" id="h10a">恰恰<span class="a">相反</span></span></div></div></div>
    <svg class="vis" style="left:0;top:520px;" width="880" height="300" viewBox="0 0 880 300">
      <line x1="0" y1="290" x2="880" y2="290" stroke="rgba(255,255,255,.15)" stroke-width="2"/>
      <path id="pdown" d="M0,60 C120,70 200,110 300,140 S500,190 600,230 S780,270 860,282" fill="none" stroke="#FF4A36" stroke-width="7" stroke-linecap="round" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000" style="filter:drop-shadow(0 0 10px rgba(255,74,54,.8))"/>
      <path id="pup" d="M0,250 C120,240 200,215 300,190 S500,120 600,90 S780,30 860,14" fill="none" stroke="#4D8DFF" stroke-width="8" stroke-linecap="round" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000" style="filter:drop-shadow(0 0 12px rgba(77,141,255,.9))"/>
      <circle id="pupdot" cx="860" cy="14" r="12" fill="#CFE0FF" opacity="0" style="filter:drop-shadow(0 0 12px #4D8DFF)"/>
    </svg></div>
  <!-- 24.7 profit -->
  <div class="beat" id="b11" style="left:120px;top:130px;width:1380px;height:800px;">
    <div class="eb fx">微软 2026 财年财报原文</div>
    <div class="shot" id="er" style="width:1240px;height:323px;"><img src="assets/img/ms-fy26-hi.png" alt="" style="object-fit:contain;background:#fff;">
      <div class="hl" id="mkni" style="left:75px;top:185px;width:330px;height:32px;"></div></div>
    <div style="display:flex;align-items:baseline;gap:40px;margin-top:40px;">
      <div class="num" style="font-size:170px;">$<span class="wheel" id="n1337" data-value="1,337"></span><small>亿美元</small></div>
      <span class="chip later" id="up31" style="margin-top:0;">▲ 31% 比上一年</span></div></div>
  <!-- 31.8 per day -->
  <div class="beat" id="b12" style="left:120px;top:200px;width:1380px;height:700px;">
    <svg class="vis" id="dialsvg" style="left:0;top:40px;" width="420" height="420" viewBox="0 0 420 420">
      <circle cx="210" cy="210" r="180" fill="none" stroke="rgba(255,255,255,.08)" stroke-width="16"/>
      <g id="ticks"></g>
      <circle id="dial" cx="210" cy="210" r="180" fill="none" stroke="#4D8DFF" stroke-width="16" stroke-linecap="round" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000" transform="rotate(-90 210 210)" style="filter:drop-shadow(0 0 12px rgba(77,141,255,.9))"/>
      <text x="210" y="226" text-anchor="middle" font-family="Geist" font-weight="800" font-size="56" fill="#EEF1F6">24h</text></svg>
    <div style="position:absolute;left:480px;top:200px;">
      <div class="lab fx">每一天 · 净赚</div>
      <div class="num" id="tickNum" style="font-size:124px;margin-top:20px;letter-spacing:-4px;">$<span id="tick">0</span></div>
      <div class="lab fx" style="margin-top:22px;">≈ <b class="a">3.7 亿</b>美元 / 天</div></div></div>
  <!-- 34.9 full screen: 20+ 亿 / 业绩不好？ -->
  <div class="beat col" id="b13" style="width:900px;">
    <div class="lab fx">折合人民币，一天</div>
    <div class="num" style="font-size:240px;margin-top:20px;">¥20<small>多亿</small></div></div>
  <div class="beat col" id="b13b" style="width:900px;">
    <div class="h"><div class="m"><span class="ln">这叫</span></div><div class="m"><span class="ln">业绩<span class="a">不好</span>？</span></div></div></div>
  <!-- 38.1 chips -->
  <div class="beat col" id="b14">
    <div class="eb fx">Where the money goes</div>
    <div class="h s"><div class="m"><span class="ln">钱都花在了</span></div><div class="m"><span class="ln later" id="b14b"><span class="a">机房和芯片</span></span></div></div>
    <div class="bl later" id="chiplbl" style="left:670px;top:600px;font-size:20px;">GPU · DATACENTER</div></div>
  <!-- 42.1 capex 3D bars (bars are in the 3D scene, labels here) -->
  <div class="beat" id="b15" style="left:0;top:0;width:1920px;height:1080px;">
    <div class="eb fx" style="position:absolute;left:120px;top:110px;">资本开支 · 亿美元</div>
    <div class="bv later" id="bv1" style="left:90px;top:520px;"><span class="wheel" id="v1" data-value="646"></span></div>
    <div class="bv later" id="bv2" style="left:354px;top:300px;"><span class="wheel" id="v2" data-value="1,159"></span></div>
    <div class="bv later" id="bv3" style="left:619px;top:46px;"><span class="wheel" id="v3" data-value="1,750"></span></div>
    <div class="bl" style="left:90px;top:912px;">上一财年</div><div class="bl" style="left:354px;top:912px;">这一财年</div><div class="bl" style="left:619px;top:912px;">下一年 · 预计</div>
    <div class="chip later" id="x2" style="position:absolute;left:236px;top:420px;">×2</div>
    <div style="position:absolute;left:960px;top:560px;">
      <div class="h xs later" id="b15h"><span class="a">一年翻一倍</span></div>
      <div class="lab later" id="b15s" style="margin-top:20px;">明年预计再多 <b>五成</b></div></div></div>
  <!-- 50.3 salary vs GPU -->
  <div class="beat col" id="b16" style="justify-content:flex-start;padding-top:20px;">
    <div class="h xs"><div class="m"><span class="ln d" id="b16a">付你一年工资</span></div><div class="m"><span class="ln later" id="b16b">不如<span class="a">买块显卡</span></span></div></div>
    <div id="bal" style="margin-top:20px;"><div class="post"></div><div class="foot"></div>
      <div class="pan" id="panL" style="left:40px;"><div class="str"></div><div class="dish"></div><div id="slip" class="later">一年工资<i></i><i style="width:70%"></i><i style="width:50%"></i></div></div>
      <div class="pan" id="panR" style="left:680px;"><div class="str"></div><div class="dish"></div><div id="gpu" class="later"><b style="left:22px"></b><b style="left:122px"></b></div></div>
      <div id="beam"></div><div class="hub"></div></div></div>
  <!-- 54.8 legacy -->
  <div class="beat" id="b17" style="left:0;top:0;width:1920px;height:1080px;">
    <div style="position:absolute;left:120px;top:120px;"><div class="eb fx">名单的目标</div><div class="h xs fx">都是这些<span class="a">老业务</span></div></div>
    <div class="pxcard later" id="lx" style="left:150px;top:390px;"><canvas id="pxPad" width="40" height="28"></canvas><div class="pxlab">XBOX · 游戏</div></div>
    <div class="pxcard later" id="lw" style="left:640px;top:390px;"><canvas id="pxWin" width="40" height="28"></canvas><div class="pxlab">WINDOWS · 系统</div></div>
    <canvas id="pxOver" class="later" width="64" height="12" style="position:absolute;left:230px;top:740px;width:768px;height:144px;image-rendering:pixelated;"></canvas></div>
  <!-- 60.0 mail -->
  <div class="beat" id="b18" style="left:120px;top:150px;width:960px;height:760px;">
    <div id="mail" class="glass" style="left:0;top:40px;">
      <div class="hd"><div class="av">AC</div><div>Amy Coleman · 首席人事官<div class="sub">发给：约 60,000 名微软员工</div></div></div>
      <h4>Voluntary Exit Offer</h4><h5>“自愿离职”方案</h5>
      <div style="display:flex;"><div class="btn" id="acc">接受 · 拿遣散费</div><div class="btn" id="rej">不接受</div></div></div>
    <div id="cash" class="later" style="top:560px;"><span class="chip" style="color:#FFD93B;border-color:rgba(255,217,59,.7);box-shadow:0 0 30px rgba(255,217,59,.3);">+ 一笔遣散费</span>
      <span class="lab later" id="cashs" style="margin-left:24px;">也不多</span></div>
    <svg id="cursor" class="later" viewBox="0 0 24 24" style="left:700px;top:600px;"><path d="M3 2 L3 20 L8 15 L11.5 22 L14.5 20.5 L11 13.8 L18 13.8 Z" fill="#fff" stroke="#111" stroke-width="1.2"/></svg>
    <div id="unsafe" class="later" style="position:absolute;left:150px;top:200px;"><span class="stamp" style="font-size:150px;transform:rotate(-8deg);display:inline-block;">不安全</span></div></div>
  <!-- 68.6 split -->
  <div class="beat" id="b19" style="left:110px;top:130px;width:960px;height:820px;">
    <div class="stk later" id="g0" style="left:0;top:0;background:#4D8DFF;color:#fff;font-size:72px;transform:rotate(-4deg);">走？</div>
    <div class="stk later" id="g1" style="left:40px;top:150px;transform:rotate(3deg);">✓ 算自愿离职</div>
    <div class="stk later" id="g2" style="left:300px;top:250px;transform:rotate(-2deg);">✓ 还有钱拿</div>
    <div class="stk later" id="g3" style="left:60px;top:350px;transform:rotate(2deg);">✓ 找工作名声也好听</div>
    <div class="stk later" id="s0" style="left:420px;top:470px;background:#FF4A36;color:#fff;font-size:72px;transform:rotate(5deg);">不走？</div>
    <div class="stk later" id="s1" style="left:0;top:610px;transform:rotate(-3deg);">❓ 为啥我在名单里</div>
    <div class="stk later" id="s2" style="left:330px;top:710px;transform:rotate(2deg);">❓ 以后强制遣散怎么办</div></div>
  <!-- 77.7 full screen: 玩心态 / 老板们别学 -->
  <div class="beat col" id="b20" style="width:900px;">
    <div class="h"><div class="m"><span class="ln">玩<span class="a">心态</span></span></div><div class="m"><span class="ln">这一套</span></div></div></div>
  <div class="beat col" id="b21" style="width:900px;">
    <div class="h"><div class="m"><span class="ln">老板们</span></div><div class="m" style="overflow:visible"><span class="ln"><span class="stamp" id="stamp2">别学</span></span></div></div></div>
  <!-- 80.9 tiles -->
  <div class="beat col" id="b22">
    <div class="h xs"><div class="m"><span class="ln">微软裁员</span></div><div class="m"><span class="ln later" id="b22b">已经<span class="a">不是个例</span></span></div></div>
    <div id="tiles" style="display:none"></div>
    <div class="lab later" id="b22h" style="margin-top:30px;">大大小小的公司里 · 只是<b class="a">没爆出来</b></div></div>
  <!-- 89.2 network -->
  <div class="beat col" id="b23" style="justify-content:flex-start;padding-top:30px;">
    <div class="eb fx">What to do</div>
    <div class="h xs"><div class="m"><span class="ln">应对方案</span></div><div class="m"><span class="ln later" id="b23b">尽量<span class="a">拥抱 AI</span></span></div></div>
    <svg class="vis" id="net" style="left:0;top:330px;" width="960" height="460" viewBox="0 0 960 460"></svg></div>
  <!-- 94.2 question -->
  <div class="beat col" id="b24">
    <div class="h s"><div class="m"><span class="ln d">不知道怎么来的</span></div><div class="m"><span class="ln later" id="b24b">还不知道<span class="a">怎么没</span>？</span></div></div>
    <div id="qmark" class="later" style="position:absolute;left:620px;top:-120px;font-family:Geist;font-weight:800;font-size:520px;line-height:1;color:transparent;-webkit-text-stroke:4px rgba(var(--acc-rgb),.85);filter:drop-shadow(0 0 20px rgba(77,141,255,.6));">?</div></div>
  <!-- 96.6 shield -->
  <div class="beat col" id="b25" style="justify-content:flex-start;padding-top:40px;">
    <div class="h xs"><div class="m"><span class="ln">知道怎么没的</span></div><div class="m"><span class="ln">就有<span class="a">预防能力</span></span></div></div>
    <svg class="vis" style="left:240px;top:300px;" width="420" height="480" viewBox="0 0 420 480">
      <path id="shield" d="M210,20 L380,80 C380,250 320,380 210,450 C100,380 40,250 40,80 Z" fill="rgba(77,141,255,.08)" stroke="#4D8DFF" stroke-width="8" stroke-linejoin="round" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000" style="filter:drop-shadow(0 0 16px rgba(77,141,255,.9))"/>
      <path id="check" d="M140,240 L195,295 L290,185" fill="none" stroke="#EEF1F6" stroke-width="16" stroke-linecap="round" stroke-linejoin="round" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000" style="filter:drop-shadow(0 0 12px rgba(77,141,255,.9))"/></svg>
    <div class="lab later" id="b25s" style="position:absolute;left:0;bottom:-10px;">不再无助 · 不再迷茫</div></div>
  <!-- 100.9 path -->
  <div class="beat" id="b26" style="left:0;top:0;width:1920px;height:1080px;">
    <div id="paper" style="position:absolute;inset:0;background:#E9E2D2;"></div>
    <div class="abs" style="left:110px;top:90px;font-weight:900;font-size:64px;color:#1b1b1b;">我这两年 · <span style="background:#FFD23F;padding:0 12px;">从做号到做 AI</span></div>
    <div class="pol later" id="c1" style="left:120px;top:250px;transform:rotate(-6deg);"><img src="assets/img/me-still.jpg" alt=""><span>01 自媒体操盘手</span><i class="tape" style="left:150px;"></i></div>
    <div class="pol later" id="c2" style="left:690px;top:300px;transform:rotate(3deg);"><img src="assets/img/taishang.png" alt="" style="object-position:left top;"><span>02 用 AI 做开源</span><i class="tape" style="left:160px;transform:rotate(6deg);"></i></div>
    <div class="pol later" id="c3" style="left:1260px;top:230px;transform:rotate(-2deg);"><img src="assets/img/office.jpg" alt=""><span>03 帮企业 AI 落地</span><i class="tape" style="left:140px;transform:rotate(-5deg);"></i></div>
    <svg class="vis later" id="arr" style="left:0;top:0;" width="1920" height="1080"><path d="M560 640 C620 720 650 720 700 660" fill="none" stroke="#E8372C" stroke-width="7" stroke-linecap="round" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000" id="arr1"/><path d="M1150 660 C1200 740 1230 720 1270 640" fill="none" stroke="#E8372C" stroke-width="7" stroke-linecap="round" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000" id="arr2"/></svg></div>
  <!-- 108 people -> chips -->
  <div class="beat col" id="b27">
    <div class="h xs"><div class="m"><span class="ln">我肯定不是</span></div><div class="m"><span class="ln later" id="b27b">被算力<span class="w">换掉</span>的人</span></div></div>
    <div id="ppl" style="display:none"></div></div>
  <!-- 110.9 你敢说吗 (full) -->
  <div class="beat col" id="b28" style="width:900px;">
    <div class="h xl"><div class="m"><span class="ln">你<span class="a">敢说</span></span></div><div class="m"><span class="ln">吗？</span></div></div></div>
  <!-- 111.7 follow -->
  <div class="beat col" id="b29">
    <div class="h s"><div class="m"><span class="ln">用我的时间</span></div><div class="m"><span class="ln"><span class="a">帮到你</span></span></div></div>
    <div class="follow glass later" id="fcard"><img src="assets/img/avatar.jpg" alt=""><div><div class="nm">柳爷不迷糊</div><div class="sub">每周拆一个大厂动作</div></div><div id="fbtn">+ 关注</div></div></div>

  <div class="gt" id="gtOpp"><div class="row" id="go1">恰恰相反 恰恰相反 恰恰相反 恰恰相反</div><div class="row hot" id="go2" style="color:#4D8DFF;text-shadow:0 0 60px rgba(77,141,255,.6);">恰恰相反</div><div class="row" id="go3">恰恰相反 恰恰相反 恰恰相反 恰恰相反</div></div>
  <div class="gt" id="gtUns" style="background:#1a0605;"><div class="row" id="gu1" style="-webkit-text-stroke:2px rgba(255,90,60,.3);">不安全 不安全 不安全 不安全 不安全</div><div class="row hot" id="gu2" style="color:#FF4A36;text-shadow:0 0 70px rgba(255,74,54,.7);">不安全</div><div class="row" id="gu3" style="-webkit-text-stroke:2px rgba(255,90,60,.3);">不安全 不安全 不安全 不安全 不安全</div></div>
  <div id="flash"></div>
  <div id="meTile" style="position:absolute;left:740px;top:416px;width:440px;height:248px;z-index:5;opacity:0;border:5px solid #FFC04D;border-radius:8px;overflow:hidden;box-shadow:0 0 40px rgba(255,192,77,.9),0 0 120px rgba(255,192,77,.45);"><video id="meVid" class="clip" src="assets/host.mp4" muted playsinline data-start="0" data-duration="115.75" data-track-index="5" style="position:absolute;left:0;top:-170px;width:440px;height:782px;object-fit:cover;"></video></div>
  <img id="atlasWall" src="assets/img/atlas-wall.jpg" alt="" style="position:absolute;width:1px;height:1px;opacity:0;">
  <img id="atlasLogo" src="assets/img/atlas-logo.png" alt="" style="position:absolute;width:1px;height:1px;opacity:0;">
</div>
  <div id="chap" class="hud">// 01 — 钩子</div>
  <div id="brand" class="hud"><i></i>柳爷不迷糊</div>
  <div id="pips" class="hud"><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i></div>
  <div id="tc" class="hud">00:00:00</div>
  </div>

<!-- registry: extended-keyframe (EK ease) -->
<script>
  // Extended ease helpers for deterministic, direction-agnostic GSAP motion.
  window.EK =
    window.EK ||
    (() => {
      const DEFAULTS = {
        reach: 0.87, // fraction of the distance covered by time `at` (AE frame-10 insertion gives 0.74; 0.87 reads tighter)
        at: 0.2, // fraction of the duration the fast phase takes (15 f of 75)
        ramp: 0.04, // fraction of the duration for velocity to rise from zero (3 f of 75)
        slow: 0.1, // share of the distance carried by the slow component (the creep)
        tau2: 0.29, // slow component's time constant, fraction of the duration (22 f of 75)
        samples: 512,
      };
      function table(o, tau) {
        const N = o.samples,
          v = new Float64Array(N + 1),
          pr = new Float64Array(N + 1);
        const c = (o.slow / (1 - o.slow)) * (tau / o.tau2);
        for (let i = 0; i <= N; i++) {
          const t = i / N;
          v[i] = (1 - Math.exp(-t / o.ramp)) * (Math.exp(-t / tau) + c * Math.exp(-t / o.tau2));
        }
        for (let i = 1; i <= N; i++) pr[i] = pr[i - 1] + (v[i - 1] + v[i]) / 2;
        const T = pr[N];
        for (let i = 0; i <= N; i++) pr[i] /= T;
        return pr;
      }
      function build(opts) {
        const o = Object.assign({}, DEFAULTS, opts || {});
        let lo = 0.005,
          hi = 5; // bisect tau so that progress(at) = reach
        const k = Math.round(o.at * o.samples);
        for (let i = 0; i < 60; i++) {
          const mid = (lo + hi) / 2;
          if (table(o, mid)[k] > o.reach) lo = mid;
          else hi = mid;
        }
        return { table: table(o, (lo + hi) / 2), tau: (lo + hi) / 2, opts: o };
      }
      function ease(opts) {
        const { table: T, opts: o } = build(opts),
          N = o.samples;
        return (p) => {
          if (p <= 0) return 0;
          if (p >= 1) return 1;
          const f = p * N,
            i = Math.floor(f),
            u = f - i;
          return T[i] + (T[i + 1] - T[i]) * u;
        };
      }
      // when the FOLLOWING move may start: inside the tail, at 60% of this move's duration (tail is still moving)
      function next(duration) {
        return duration * 0.6;
      }
      // numeric gate: velocity per frame must rise, peak once, and decay with no step; returns { ok, report }
      function gate(fn, frames) {
        const v = [];
        for (let f = 1; f <= frames; f++) v.push(fn(f / frames) - fn((f - 1) / frames));
        const peak = Math.max(...v),
          pi = v.indexOf(peak);
        let maxDrop = 0,
          rises = 0;
        for (let i = pi + 1; i < v.length; i++) {
          const r = v[i] / v[i - 1];
          if (r > 1.001) rises++;
          maxDrop = Math.max(maxDrop, 1 - r);
        }
        const mean = 1 / frames,
          minTail = Math.min(...v.slice(pi));
        const ok = rises === 0 && maxDrop < 0.5 && minTail > 0;
        return {
          ok,
          peakOverMean: peak / mean,
          peakFrame: pi + 1,
          maxFrameToFrameDrop: maxDrop,
          risesAfterPeak: rises,
          minTailVelocity: minTail,
          report: `peak ${(peak / mean).toFixed(1)}x mean at f${pi + 1}; max step drop ${(maxDrop * 100).toFixed(0)}%; rises after peak ${rises}; tail min ${(minTail * frames).toFixed(4)} of distance/frame`,
        };
      }
      return { ease, build, next, gate, DEFAULTS };
    })();

  // ===== arrival choreography =====
  (function () {
    var D = {
      at: 0,
      duration: 2.5,
      exit: true,
      exitDuration: 0.5,
      fadeIn: 0.25,
      blur: true,
      ease: null,
    };
    var FPS = 30,
      SHUTTER = 240 / 360 / FPS;
    function mirror(from) {
      var out = {};
      if ("x" in from) out.x = -from.x;
      if ("y" in from) out.y = -from.y;
      if ("scale" in from) out.scale = from.scale < 1 ? 2 : 0.4;
      return out;
    }
    function scaleAt(el, t) {
      var tw = gsap.getTweensOf(el).filter(function (x) {
        return x.vars && ("scale" in x.vars || (x.vars.css && "scale" in x.vars.css));
      });
      var v = 1;
      for (var i = 0; i < tw.length; i++) {
        var st = tw[i].startTime();
        if (t >= st) {
          tw[i].render(Math.min(t - st, tw[i].duration()), true, true);
          v = gsap.getProperty(el, "scale");
        }
      }
      return v;
    }
    window.attachExtendedArrival = function (target, tl, opts) {
      var el = typeof target === "string" ? document.querySelector(target) : target;
      if (!el) {
        console.warn("[extended-keyframe] no element for", target);
        return null;
      }
      var o = Object.assign({}, D, opts || {});
      var from = Object.assign({}, o.from || { x: -1400 });
      var easeFn = EK.ease(o.ease || undefined);
      var rest = { x: 0, y: 0, scale: 1 };
      var start = Object.assign({ x: 0, y: 0, scale: 1 }, from);
      tl.fromTo(
        el,
        Object.assign({ opacity: 0 }, start),
        Object.assign({ duration: o.duration, ease: easeFn }, rest),
        o.at,
      );
      tl.fromTo(el, { opacity: 0 }, { opacity: 1, duration: o.fadeIn, ease: "none" }, o.at);
      var exitAt = o.at + EK.next(o.duration),
        end = o.exit ? exitAt + o.exitDuration : o.at + o.duration;
      if (o.exit) {
        var to = o.exitTo || mirror(from);
        tl.to(el, Object.assign({ duration: o.exitDuration, ease: "power2.in" }, to), exitAt);
        tl.to(
          el,
          { opacity: 0, duration: o.exitDuration * 0.8, ease: "power1.in" },
          exitAt + o.exitDuration * 0.2,
        );
      }
      if (o.blur) {
        if ("x" in from || "y" in from)
          attachMotionBlurFilter(el, tl, { shutterAngle: 240, samplesPerFrame: 32 });
        if ("scale" in from) {
          var halfW = el.getBoundingClientRect().width / 2 || 400,
            clock = { t: 0 };
          tl.to(
            clock,
            {
              t: end - o.at,
              duration: end - o.at,
              ease: "none",
              onUpdate: function () {
                var t = tl.time();
                var s0 = scaleAt(el, t - SHUTTER / 2),
                  s1 = scaleAt(el, t + SHUTTER / 2);
                scaleAt(el, t);
                var px = Math.abs(s1 - s0) * halfW * 0.5;
                gsap.set(el, { filter: px >= 0.5 ? "blur(" + px.toFixed(2) + "px)" : "none" });
              },
            },
            o.at,
          );
        }
      }
      return { end: end, exitAt: exitAt, easeFn: easeFn };
    };
  })();
</script>

<script>
  // ===== bundled house shutter blur (feOffset filter; translation) → window.attachMotionBlurFilter =====

  (function () {
    var nextUid = 0;

    // The renderer injects its frame rate into the page before any composition
    // script runs. The HTML compiler treats inline scripts that spell out that
    // config's name as runtime bootstrap code and strips them, so the key is
    // assembled here instead of written literally.
    var RENDER_CONFIG_KEY = ["__HF_EXPORT", "RENDER_SEEK_CONFIG"].join("_");

    function resolveFps(optionFps) {
      var explicit = Number(optionFps);
      if (explicit > 0) return explicit;

      var cfg = window[RENDER_CONFIG_KEY];
      var renderFps = cfg ? Number(cfg.fps) : 0;
      if (renderFps > 0) return renderFps;

      var root = document.querySelector("[data-composition-id][data-fps]");
      var rootFps = root ? Number(root.getAttribute("data-fps")) : 0;
      if (rootFps > 0) return rootFps;

      return 30;
    }

    function numOption(value, fallback) {
      return value !== undefined ? Number(value) : fallback;
    }

    // objectBoundingBox percentage for a px offset plus padding.
    function regionPercent(offset, size, padPercent) {
      return ((offset / size) * 100 + padPercent).toFixed(2) + "%";
    }

    window.attachMotionBlurFilter = function (selector, tl, opts) {
      opts = opts || {};
      var shutterAngle = numOption(opts.shutterAngle, 180);
      var shutterPhase = numOption(opts.shutterPhase, -90);
      var requestedSamples = numOption(opts.samplesPerFrame, 16);
      // Rounded to a power of two (2..64): the averaging tree below pairs inputs level by level.
      var samples = Number.isFinite(requestedSamples)
        ? Math.pow(2, Math.round(Math.log2(Math.max(2, Math.min(64, requestedSamples)))))
        : 16;
      var axis = opts.axis || "both";
      var fps = resolveFps(opts.fps);
      var useX = axis !== "y";
      var useY = axis !== "x";

      // Untransformed box size; SVG elements have no offsetWidth, so use the
      // same bbox GSAP uses to resolve their percent transforms.
      function boxSize(el, horizontal) {
        var box = typeof el.offsetWidth === "number" ? el : el.getBBox ? el.getBBox() : null;
        var size = box
          ? horizontal
            ? box.offsetWidth || box.width
            : box.offsetHeight || box.height
          : 0;
        return size || el.getBoundingClientRect()[horizontal ? "width" : "height"] || 1;
      }

      // GSAP x/y may carry a % unit and xPercent/yPercent is a separate term;
      // resolve both against the element's own box so samples are in px.
      function readAxis(el, prop, percentProp, size) {
        var px = parseFloat(gsap.getProperty(el, prop, "px")) || 0;
        var percent = parseFloat(gsap.getProperty(el, percentProp)) || 0;
        return px + (percent * size) / 100;
      }

      function readPosition(el) {
        return {
          x: useX ? readAxis(el, "x", "xPercent", boxSize(el, true)) : 0,
          y: useY ? readAxis(el, "y", "yPercent", boxSize(el, false)) : 0,
        };
      }

      // CSS filters run in the element's pre-transform space while GSAP x/y are
      // post-transform, so a displacement is mapped through the inverse of the
      // element's own scale/rotation. Ancestor transforms are not compensated.
      function toFilterSpace(el, dx, dy) {
        var sx = parseFloat(gsap.getProperty(el, "scaleX")) || 1;
        var sy = parseFloat(gsap.getProperty(el, "scaleY")) || 1;
        var theta = ((parseFloat(gsap.getProperty(el, "rotation")) || 0) * Math.PI) / 180;
        var cos = Math.cos(theta);
        var sin = Math.sin(theta);
        return { dx: (dx * cos + dy * sin) / sx, dy: (-dx * sin + dy * cos) / sy };
      }

      var items = Array.isArray(selector) ? selector : [selector];
      var targets = items.reduce(function (acc, s) {
        if (typeof s === "string") {
          document.querySelectorAll(s).forEach(function (el) {
            acc.push(el);
          });
        } else if (s instanceof Element) {
          acc.push(s);
        }
        return acc;
      }, []);

      // Read motion from the source element so a fixed-size container owns the bounded filter region.
      var srcEl = opts.motionSource
        ? typeof opts.motionSource === "string"
          ? document.querySelector(opts.motionSource)
          : opts.motionSource
        : null;

      var ns = "http://www.w3.org/2000/svg";

      // One SVG filter per target: N offset copies of SourceGraphic averaged
      // with equal weight. Averaging in sRGB matches AE's default (non-linear)
      // 8-bpc working space.
      var state = targets.map(function (el) {
        var uid = "hf-mbf-" + ++nextUid;
        var svg = document.createElementNS(ns, "svg");
        svg.setAttribute("style", "position:absolute;width:0;height:0;overflow:hidden;");

        var filter = document.createElementNS(ns, "filter");
        filter.id = uid;
        filter.setAttribute("color-interpolation-filters", "sRGB");

        var offsets = [];
        for (var k = 0; k < samples; k++) {
          var feOff = document.createElementNS(ns, "feOffset");
          feOff.setAttribute("in", "SourceGraphic");
          feOff.setAttribute("dx", "0");
          feOff.setAttribute("dy", "0");
          feOff.setAttribute("result", "s" + k);
          filter.appendChild(feOff);
          offsets.push(feOff);
        }

        // Build a balanced averaging tree so each level rounds once before the final filter output.
        var level = offsets.map(function (_, i) {
          return "s" + i;
        });
        var depth = 0;
        while (level.length > 1) {
          var next = [];
          for (var pi = 0; pi < level.length; pi += 2) {
            var feComp = document.createElementNS(ns, "feComposite");
            feComp.setAttribute("operator", "arithmetic");
            feComp.setAttribute("in", level[pi]);
            feComp.setAttribute("in2", level[pi + 1]);
            feComp.setAttribute("k1", "0");
            feComp.setAttribute("k2", "0.5");
            feComp.setAttribute("k3", "0.5");
            feComp.setAttribute("k4", "0");
            if (level.length > 2) {
              var name = "l" + depth + "_" + pi / 2;
              feComp.setAttribute("result", name);
              next.push(name);
            }
            filter.appendChild(feComp);
          }
          level = next;
          depth++;
        }

        svg.appendChild(filter);
        document.body.appendChild(svg);

        return {
          el: el,
          src: srcEl || el,
          offsets: offsets,
          filter: filter,
          filterId: uid,
          svg: svg,
          xs: [],
          ys: [],
        };
      });

      // The element may carry its own inline filter (authored or tweened by
      // GSAP); the blur is appended to that chain and removed from it, never
      // written over it.
      var OWN_FILTER = /\s*url\(["\']?#hf-mbf-\d+["\']?\)/g;

      function baseFilter(el) {
        return el.style.filter.replace(OWN_FILTER, "").trim();
      }

      function clearBlur(s) {
        s.el.style.filter = baseFilter(s.el);
      }

      var scheduled = false;
      var disposed = false;

      function cleanup() {
        disposed = true;
        state.forEach(function (s) {
          clearBlur(s);
          s.svg.remove();
        });
      }

      function applyShutter() {
        if (disposed) return;
        var shutterTime = shutterAngle / 360 / fps;
        if (!(shutterTime > 0)) {
          state.forEach(clearBlur);
          return;
        }

        var t0 = tl.time();
        var duration = tl.duration();
        var windowStart = t0 + shutterPhase / 360 / fps;

        // Sample target tweens directly instead of seeking the full timeline, preserving video hooks.
        var toLocal = function (anim, tlTime) {
          var chain = [];
          for (var a = anim; a && a !== tl; a = a.parent) chain.unshift(a);
          var t = tlTime;
          for (var i = 0; i < chain.length; i++)
            t = (t - chain[i].startTime()) * chain[i].timeScale();
          return t;
        };
        // EVERY tween of the source element is replayed, not just the x/y ones: a multi-property tween
        // ({ y, scale }) re-rendered alone would leave `scale` at ITS value while a later scale-only tween
        // (never replayed) owned the real one — the c2v outro mark landed at 0.9 instead of 0.52 that way.
        var isReplayable = function (tw) {
          return !tw._mbTracker;
        };
        state.forEach(function (s) {
          if (!s.tweens || s.tweenStamp !== duration) {
            s.tweens = gsap.getTweensOf(s.src).filter(isReplayable);
            s.tweens.sort(function (p, q) {
              return p.globalTime(0) - q.globalTime(0);
            });
            s.tweenStamp = duration;
          }
        });
        // Render, in start order, every tween that has STARTED by tlTime (finished ones at their
        // end). A tween that has not started yet is skipped: rendering it at 0 would snap the
        // element to that tween's recorded start value and erase the active tween's motion.
        var renderAt = function (tlTime) {
          state.forEach(function (s) {
            for (var i = 0; i < s.tweens.length; i++) {
              var tw = s.tweens[i];
              var lt = toLocal(tw, tlTime);
              if (lt < 0) continue;
              tw.render(Math.min(tw.totalDuration(), lt), true, true);
            }
          });
        };
        var sampleAt = function (k, slot) {
          var tk = windowStart + ((k + 0.5) / samples) * shutterTime;
          renderAt(Math.min(duration, Math.max(0, tk)));
          state.forEach(function (s) {
            var pos = readPosition(s.src);
            s.xs[slot] = pos.x;
            s.ys[slot] = pos.y;
          });
        };
        var moving = false;
        try {
          sampleAt(0, 0);
          sampleAt(samples - 1, samples - 1);
          for (var m = 0; m < state.length && !moving; m++) {
            var sm = state[m];
            if (
              Math.abs(sm.xs[samples - 1] - sm.xs[0]) >= 0.5 ||
              Math.abs(sm.ys[samples - 1] - sm.ys[0]) >= 0.5
            )
              moving = true;
          }
          if (moving) {
            for (var k = 1; k < samples - 1; k++) sampleAt(k, k);
          }
        } finally {
          renderAt(t0); // put every sampled tween back exactly where the frame left it
        }
        if (!moving) {
          state.forEach(clearBlur);
          return;
        }
        state.forEach(function (s) {
          var current = readPosition(s.src);
          var minDx = Infinity;
          var maxDx = -Infinity;
          var minDy = Infinity;
          var maxDy = -Infinity;
          for (var i = 0; i < samples; i++) {
            var d = toFilterSpace(s.el, s.xs[i] - current.x, s.ys[i] - current.y);
            var dx = d.dx;
            var dy = d.dy;
            s.offsets[i].setAttribute("dx", dx.toFixed(3));
            s.offsets[i].setAttribute("dy", dy.toFixed(3));
            if (dx < minDx) minDx = dx;
            if (dx > maxDx) maxDx = dx;
            if (dy < minDy) minDy = dy;
            if (dy > maxDy) maxDy = dy;
          }

          // Below half a pixel of smear the average is indistinguishable from
          // the source — render sharp instead of paying for the filter.
          if (maxDx - minDx < 0.5 && maxDy - minDy < 0.5) {
            clearBlur(s);
            return;
          }

          // Grow the filter region to cover every copy (objectBoundingBox
          // units, 10% padding so anti-aliased edges are not clipped).
          var w = boxSize(s.el, true);
          var h = boxSize(s.el, false);
          s.filter.setAttribute("x", regionPercent(minDx, w, -10));
          s.filter.setAttribute("width", regionPercent(maxDx - minDx, w, 120));
          s.filter.setAttribute("y", regionPercent(minDy, h, -10));
          s.filter.setAttribute("height", regionPercent(maxDy - minDy, h, 120));
          var base = baseFilter(s.el);
          s.el.style.filter = (base ? base + " " : "") + "url(#" + s.filterId + ")";
        });
      }

      // tl.eventCallback("onUpdate") is unavailable under the HyperFrames runtime proxy, so a
      // tracker tween's onUpdate fires on every seek. Sampling is deferred to a microtask:
      // seeking GSAP from inside its own render reads stale tween state, while the microtask
      // runs after the seek returns and before the frame is captured or painted.
      var _proxy = { t: 0 };
      // gsap.to() returns the TWEEN (tl.to() would return the timeline), so the tracker can be tagged and added at 0.
      var _tracker = gsap.to(_proxy, {
        t: 1,
        duration: Math.max(tl.duration(), 0.1),
        ease: "none",
        onUpdate: function () {
          if (scheduled) return;
          scheduled = true;
          Promise.resolve().then(function () {
            scheduled = false;
            applyShutter();
          });
        },
        onInterrupt: cleanup,
      });
      _tracker._mbTracker = true;
      tl.add(_tracker, 0);
    };
  })();
</script>

<script>window.__draft=false;</script>
<script>
(function(){
  const DUR=115.75;
  { const c=document.createElement('canvas'); c.width=c.height=256; const g=c.getContext('2d'); const im=g.createImageData(256,256);
    let s=7; const rnd=()=>{s=(s*1664525+1013904223)>>>0; return s/4294967296;};
    for(let i=0;i<im.data.length;i+=4){const v=rnd()*255; im.data[i]=im.data[i+1]=im.data[i+2]=v; im.data[i+3]=255;}
    }
  const $=id=>document.getElementById(id), mk=(tag,cls)=>{const e=document.createElement(tag); if(cls) e.className=cls; return e;};
  // generated pieces
  for(let r=0;r<10;r++) for(let c=0;c<24;c++){ const d=mk('i'); d.id='d'+r+'_'+c; $('dots').appendChild(d); }
  { const g=$('ticks'); for(let i=0;i<24;i++){ const a=i/24*Math.PI*2, l=document.createElementNS('http://www.w3.org/2000/svg','line');
      l.setAttribute('x1',210+Math.sin(a)*150); l.setAttribute('y1',210-Math.cos(a)*150); l.setAttribute('x2',210+Math.sin(a)*(i%6?140:128)); l.setAttribute('y2',210-Math.cos(a)*(i%6?140:128));
      l.setAttribute('stroke','rgba(255,255,255,.3)'); l.setAttribute('stroke-width',i%6?2:4); g.appendChild(l);} }
  const TL=['MSFT','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''];
  for(let i=0;i<40;i++){ const t=mk('div','t'); t.id='tl'+i; t.innerHTML='<b></b><u>'+(i===0?'MSFT':'')+'</u><s></s>'; $('tiles').appendChild(t); }
  const PERSON='<svg viewBox="0 0 70 80"><circle cx="35" cy="20" r="14" fill="currentColor"/><path d="M8 78 C8 52 20 42 35 42 C50 42 62 52 62 78 Z" fill="currentColor"/></svg>';
  const CHIPI='<svg viewBox="0 0 70 80"><rect x="12" y="17" width="46" height="46" rx="6" fill="#0E1630" stroke="#4D8DFF" stroke-width="3"/><rect x="24" y="29" width="22" height="22" rx="3" fill="#4D8DFF"/>'+
    [22,32,42,52].map(v=>'<rect x="'+(v-2)+'" y="9" width="4" height="8" fill="#8EA6D8"/><rect x="'+(v-2)+'" y="63" width="4" height="8" fill="#8EA6D8"/><rect x="4" y="'+(v+3)+'" width="8" height="4" fill="#8EA6D8"/><rect x="58" y="'+(v+3)+'" width="8" height="4" fill="#8EA6D8"/>').join('')+'</svg>';
  for(let i=0;i<30;i++){ const p=mk('div','p'); p.id='pp'+i; p.innerHTML='<div class="hm" style="position:absolute;inset:0;color:'+(i===14?'#EEF1F6':'#3A4252')+'">'+PERSON+'</div><div class="cp" style="position:absolute;inset:0;opacity:0">'+CHIPI+'</div>'; $('ppl').appendChild(p); }
  // network
  const NS='http://www.w3.org/2000/svg', net=$('net'), C=[480,230], nodes=[];
  let ns=5; const nr=()=>{ns=(ns*1664525+1013904223)>>>0; return ns/4294967296;};
  for(let i=0;i<16;i++){ const a=i/16*Math.PI*2+nr()*0.3, rr=170+nr()*240; nodes.push([C[0]+Math.cos(a)*rr*1.05, C[1]+Math.sin(a)*rr*0.5]); }
  nodes.forEach((p,i)=>{ const l=document.createElementNS(NS,'line'); l.setAttribute('x1',p[0]); l.setAttribute('y1',p[1]); l.setAttribute('x2',C[0]); l.setAttribute('y2',C[1]);
    l.setAttribute('stroke','#4D8DFF'); l.setAttribute('stroke-width','2'); l.setAttribute('pathLength','1000'); l.setAttribute('stroke-dasharray','1000'); l.setAttribute('stroke-dashoffset','1000'); l.id='nl'+i; l.setAttribute('opacity','.8'); net.appendChild(l); });
  nodes.forEach((p,i)=>{ const c=document.createElementNS(NS,'circle'); c.setAttribute('cx',p[0]); c.setAttribute('cy',p[1]); c.setAttribute('r',i%3?7:11); c.setAttribute('fill','#8EA6D8'); c.id='nn'+i; c.setAttribute('opacity','0'); net.appendChild(c); });
  { const c=document.createElementNS(NS,'circle'); c.setAttribute('cx',C[0]); c.setAttribute('cy',C[1]); c.setAttribute('r','64'); c.setAttribute('fill','#0E1630'); c.setAttribute('stroke','#4D8DFF'); c.setAttribute('stroke-width','4'); c.id='nc'; c.setAttribute('style','filter:drop-shadow(0 0 20px rgba(77,141,255,.9))'); net.appendChild(c);
    const t=document.createElementNS(NS,'text'); t.setAttribute('x',C[0]); t.setAttribute('y',C[1]+18); t.setAttribute('text-anchor','middle'); t.setAttribute('font-family','Geist'); t.setAttribute('font-weight','800'); t.setAttribute('font-size','52'); t.setAttribute('fill','#EEF1F6'); t.textContent='AI'; t.id='nt'; net.appendChild(t); }

  document.querySelectorAll('.wheel').forEach((el,k)=>{ const v=el.dataset.value; el.textContent='';
    [...v].forEach((ch,i)=>{ if(!/\d/.test(ch)){ el.append(document.createTextNode(ch)); return; }
      const stops=10+Number(ch), f=mk('span','dg'), st=mk('span','st'); st.id='ws'+k+'_'+i; st.dataset.stops=stops;
      for(let j=0;j<=stops;j++){ const d=mk('span'); d.textContent=String(j%10); st.appendChild(d); }
      f.appendChild(st); el.appendChild(f); }); });
  const tl=gsap.timeline({paused:true});
  const E=EK.ease();
  // presenter placements: R right frame · C circle top-right · CC circle top-centre · F big frame on a blurred full-screen backdrop
  const HM={R:{x:1180,y:96,scale:0.43}, C:{x:1530,y:120,scale:0.3}, CC:{x:786,y:96,scale:0.3}, F:{x:1090,y:8,scale:0.555}};
  const BIG='circle(2400px at 580px 560px)', SMALL='circle(560px at 580px 560px)';
  let hm='R';
  const host=(m,t,d=0.8)=>{
    if(m==='O'){ tl.to('#hostwrap',{scale:0.001,opacity:0,duration:0.4,ease:'power2.in'},t); tl.to(['#ring','#floorGlow','#hostbgw'],{opacity:0,duration:0.3},t); hm='O'; return; }
    if(hm==='O'){ tl.set('#hostwrap',{...HM[m],scale:HM[m].scale*0.6,opacity:0},t-0.01); tl.to('#hostwrap',{...HM[m],opacity:1,duration:0.5,ease:'power3.out'},t);
      if(m==='C'||m==='CC'){ tl.set('#frame',{clipPath:SMALL},t); tl.set(['#glow','#edge'],{opacity:0},t); tl.to('#ring',{opacity:1,duration:0.3},t+0.2); }
      else { tl.set('#frame',{clipPath:BIG},t); tl.set(['#glow','#edge'],{opacity:1},t); tl.set('#ring',{opacity:0},t); if(m==='F') tl.to('#hostbgw',{opacity:1,duration:0.5},t); if(m==='R') tl.to('#floorGlow',{opacity:1,duration:0.5},t); }
      hm=m; return; }
    tl.to('#hostwrap',{...HM[m],opacity:1,duration:d,ease:'power3.inOut'},t);
    const circ=(m==='C'||m==='CC'), was=(hm==='C'||hm==='CC');
    if(circ&&!was){ tl.to('#frame',{clipPath:SMALL,duration:d,ease:'power3.inOut'},t); tl.to(['#glow','#edge','#floorGlow'],{opacity:0,duration:d*0.4},t); tl.to('#ring',{opacity:1,duration:d*0.5},t+d*0.5); }
    if(!circ&&was){ tl.to('#ring',{opacity:0,duration:d*0.3},t); tl.to('#frame',{clipPath:BIG,duration:d,ease:'power3.inOut'},t); tl.to(['#glow','#edge'],{opacity:1,duration:d*0.5},t+d*0.5); }
    if(m==='F'&&hm!=='F'){ tl.to('#hostbgw',{opacity:1,duration:d},t); tl.to('#floorGlow',{opacity:0,duration:0.3},t); }
    if(m!=='F'&&hm==='F'){ tl.to('#hostbgw',{opacity:0,duration:d},t); }
    if(m==='R'&&hm!=='R'){ tl.to('#floorGlow',{opacity:1,duration:0.6},t+d*0.6); }
    hm=m;
  };
  const PUNCH=(t,s=1.16,d=0.5)=>tl.to('#host',{scale:s,duration:d,ease:'power3.out'},t);
  const SHAKE=(t,a=14)=>tl.fromTo('#world',{x:0,y:0},{keyframes:[{x:a,y:-a*0.6},{x:-a*0.8,y:a*0.5},{x:a*0.5,y:a*0.3},{x:-a*0.3,y:-a*0.2},{x:0,y:0}],duration:0.32,ease:'none'},t);
  const FLASH=(t)=>tl.fromTo('#flash',{opacity:0},{keyframes:[{opacity:1,duration:0.08},{opacity:0,duration:0.5}]},t);

  let cur=null;
  const SHOW=(id,t)=>{
    if(cur){ tl.to(cur,{opacity:0,y:-16,duration:0.24,ease:'power2.in'},t-0.26); }
    tl.set(id,{opacity:1,y:0},t-0.02);
    tl.fromTo(id+' .ln:not(.later)',{yPercent:115},{yPercent:0,duration:1.0,ease:E,stagger:0.09},t);
    tl.fromTo(id+' .fx',{opacity:0,y:18},{opacity:1,y:0,duration:0.6,ease:'power3.out',stagger:0.07},t+0.12);
    cur=id;
  };
  const LINE=(sel,t)=>{ tl.set(sel,{opacity:1},t); tl.fromTo(sel,{yPercent:115},{yPercent:0,duration:1.0,ease:E},t); };
  const ADD=(sel,t,o={})=>tl.fromTo(sel,{opacity:0,y:o.y??40,x:o.x??0,scale:o.s??1},{opacity:1,y:0,x:0,scale:1,duration:o.d??0.9,ease:o.e??E},t);
  const COUNT=(id,to,t,d=1.2,dec=0)=>{const el=$(id);const o={v:0};
    tl.fromTo(o,{v:0},{v:to,duration:d,ease:'power3.out',onUpdate:()=>{el.textContent=o.v.toFixed(dec).replace(/\B(?=(\d{3})+(?!\d))/g,',');}},t);};
  const WHEEL=(sel,t,d=1.2)=>{ const sts=[...document.querySelectorAll(sel+' .st')]; sts.reverse().forEach((st,i)=>tl.fromTo(st,{y:0},{y:-Number(st.dataset.stops)+'em',duration:d+i*0.12,ease:'power3.inOut'},t)); };
  const DRAW=(sel,t,d=0.8,e='power2.inOut')=>tl.to(sel,{strokeDashoffset:0,duration:d,ease:e},t);
  const LIGHT=(sel,t,c='#4D8DFF')=>tl.to(sel,{backgroundColor:c,borderColor:'#9CC0FF',boxShadow:'0 0 18px rgba(77,141,255,.9)',duration:0.3},t);

  const CH=[[0,'01 — 钩子'],[@{date-0.3},'02 — 事件'],[@{yours-0.1},'03 — 财报'],[@{spend-0.3},'04 — 钱去哪了'],[@{key-0.1},'05 — 名单'],
            [@{old+0.5},'06 — 心态'],[@{aidev-0.3},'07 — 不是个例'],[@{plan-0.5},'08 — 怎么办'],[@{mcn-0.6},'09 — 我的路'],[@{dare-0.1},'10 — 结尾']];
  window.__chapters=CH.map(c=>c[0]);

  // ===== TEST: one element carries the cut, giant type punches, styled full-screen backdrops
  { const pm=$('fxMoneyPat'); for(let i=0;i<176;i++){ const d=mk('div'); d.textContent=i%3?'¥':'$'; d.style.color=i%5?'rgba(242,190,80,.28)':'rgba(242,190,80,.6)'; pm.appendChild(d); }
    const pq=$('fxQPat'); for(let i=0;i<176;i++){ const d=mk('div'); d.textContent='?'; d.style.color=i%4?'rgba(77,141,255,.22)':'rgba(77,141,255,.5)'; pq.appendChild(d); } }
  // backdrops follow the full-screen beats
  tl.to('#fxMoney',{opacity:1,duration:0.5},@{day-0.2}); tl.fromTo('#fxMoneyPat',{y:0},{y:-300,duration:4,ease:'none'},@{day-0.2}); tl.to('#fxMoney',{opacity:0,duration:0.4},@{spend-0.3});
  tl.to('#fxComic',{opacity:1,duration:0.4},@{go-0.3}); tl.fromTo('#fxRays',{rotation:0},{rotation:40,duration:12.5,ease:'none'},@{go-0.3}); tl.to('#fxComic',{opacity:0,duration:0.4},@{aidev-0.4});
  tl.to('#fxQ',{opacity:1,duration:0.4},@{how-0.2}); tl.fromTo('#fxQPat',{y:0,x:0},{y:-200,x:-100,duration:3,ease:'none'},@{how-0.2}); tl.to('#fxQ',{opacity:0,duration:0.4},@{know-0.3});
  // giant type: 恰恰相反
  tl.set('#gtOpp',{opacity:1},@{opposite});
  tl.fromTo('#go1',{x:-300},{x:-60,duration:0.8,ease:'power2.out'},@{opposite}); tl.fromTo('#go3',{x:200},{x:-20,duration:0.8,ease:'power2.out'},@{opposite});
  tl.fromTo('#go2',{scale:2.2,opacity:0},{scale:1,opacity:1,duration:0.28,ease:'power4.in'},@{opposite}); SHAKE(@{opposite+0.28},10);
  tl.to('#gtOpp',{opacity:0,duration:0.2},@{fiscal-0.25});
  // giant type: 不安全
  tl.set('#gtUns',{opacity:1},@{unsafe+0.35});
  tl.fromTo('#gu1',{x:200},{x:-40,duration:0.7,ease:'power2.out'},@{unsafe+0.35}); tl.fromTo('#gu3',{x:-300},{x:-80,duration:0.7,ease:'power2.out'},@{unsafe+0.35});
  tl.fromTo('#gu2',{scale:2.2,opacity:0},{scale:1,opacity:1,duration:0.26,ease:'power4.in'},@{unsafe+0.35}); SHAKE(@{unsafe+0.6},16);
  tl.to('#gtUns',{opacity:0,duration:0.2},@{go-0.35});
  // handoff 1: the 1,337 figure flies into the 24h dial
  tl.to('#b11 .num',{x:-190,y:-190,scale:0.3,opacity:0,duration:0.38,ease:'power3.in'},@{perday-0.5});
  tl.fromTo('#dialsvg',{scale:0.25,opacity:0,transformOrigin:'50% 50%'},{scale:1,opacity:1,duration:0.6,ease:'back.out(1.6)'},@{perday-0.12});
  // handoff 2: the per-day counter slides into the ¥ figure of the full-screen beat
  tl.to('#tickNum',{x:-480,y:90,scale:1.6,opacity:0,duration:0.4,ease:'power3.in'},@{day-0.25});
  tl.fromTo('#b13 .num',{scale:0.6,x:120,transformOrigin:'0% 50%'},{scale:1,x:0,duration:0.5,ease:'power3.out'},@{day+0.1});
  // handoff 3: the live tile in the wall grows into the full-screen frame
  tl.to('#meTile',{left:1090,top:8,width:600,height:1066,scale:1,borderRadius:22,duration:0.6,ease:'power3.inOut'},@{you-0.6});
  tl.to('#meVid',{top:0,width:600,height:1066,duration:0.6,ease:'power3.inOut'},@{you-0.6});
  tl.to('#meTile',{opacity:0,duration:0.25},@{you+0.5});
  window.__chip={on:@{chips-0.3}, hot:@{chips+0.2}, off:@{capex+0.1}};
  window.__hero={wallOn:@{sixty-0.3}, wallOff:@{notice-0.45}, quarter:@{quarter}, dcOn:@{spend+0.1}, dcOff:@{chips-0.1}, galOn:@{aidev+0.1}, galOff:@{plan-0.6}, firms:@{firms}, hidden:@{hidden}, flipOn:@{dare+0.1}, flipOff:@{you-0.5}, replaced:@{replaced-0.1}};
  window.__bars={on:@{capex-0.2}, b1:@{bar1}, b2:@{bar2}, b3:@{bar3}, off:@{plain+0.45}};
  const chapEl=$('chap'), tcEl=$('tc'), pips=[...document.querySelectorAll('#pips i')], grain=$('grain'), fbtn=$('fbtn'), tick=$('tick');
  const T0=@{perday+0.3}, T1=@{day-0.2};
  tl.to({},{duration:DUR,onUpdate(){const t=tl.time(); let k=0; CH.forEach((c,i)=>{if(t>=c[0])k=i;});
    chapEl.textContent='// '+CH[k][1]; pips.forEach((p,i)=>p.style.background=i<k?'#3B4250':(i===k?'#4D8DFF':'#1E232C'));
    const s=Math.floor(t), f=Math.floor((t-s)*60); tcEl.textContent='00:'+String(Math.floor(s/60)).padStart(2,'0')+':'+String(s%60).padStart(2,'0')+':'+String(f).padStart(2,'0');
    const p=Math.max(0,Math.min(1,(t-T0)/(T1-T0))); tick.textContent=Math.floor(370000000*(1-Math.pow(1-p,2.2))+ (p>0&&p<1?(Math.floor(t*997)%1000):0)).toString().replace(/\B(?=(\d{3})+(?!\d))/g,',');
    fbtn.textContent=t>=@{bye-0.7}?'已关注':'+ 关注';
   }},0);

  gsap.set('#hostwrap',HM.R); gsap.set('#qbr',{scaleX:0}); gsap.set('#vr',{scaleY:0});

  // ===== 01 hook: he is there at frame 0; the frame lights; the room powers on
  DRAW('#edgeR',0,1.0);
  tl.fromTo('#glow',{opacity:0},{opacity:1,duration:0.9,ease:'power2.out'},0.35);
  tl.fromTo('#floorGlow',{opacity:0},{opacity:1,duration:1.0},0.5);
  SHOW('#b1',0.05);
  { // shark-jaw shadow paths
    const teeth=(y0,dir,x0,x1,n,h)=>{ let d=''; const w=(x1-x0)/n; for(let i=0;i<n;i++){ const a=x0+i*w; d+=` L${a+w*0.5} ${y0+dir*h} L${a+w} ${y0}`; } return d; };
    const W=$('walkers'); const co=[['腾讯','#1E6FFF'],['阿里巴巴','#FF6A00'],['字节跳动','#325AB4'],['百度','#2932E1'],['京东','#E1251B'],['小米','#FF6900']];
    co.forEach(([n,c],i)=>{ const w=mk('div','walker'); w.id='wk'+i; w.innerHTML=`<div class="leg" id="wl${i}a" style="left:48px"></div><div class="leg" id="wl${i}b" style="left:95px"></div><div class="cd" style="color:${c}">${n}</div><div class="eye" style="left:96px"></div><div class="eye" style="left:118px"></div><div class="wow" id="ww${i}">!</div>`; W.appendChild(w); });
  }
  // beat 1 · 这招挺阴的: a friendly envelope under a warm spot; on 阴 the light turns and its shadow is a shark
  gsap.set('#opS',{scale:1.35,transformOrigin:'0px 820px',x:-40});
  tl.fromTo('#env',{y:60,opacity:0,rotation:-6},{y:0,opacity:1,rotation:0,duration:0.6,ease:'back.out(1.6)'},0.05);
  tl.fromTo('#shadow',{opacity:0},{opacity:1,duration:0.5},0.15);
  tl.to('#env',{y:-8,duration:0.25,yoyo:true,repeat:1,ease:'sine.inOut'},0.4);
  tl.to('#spot',{background:'radial-gradient(closest-side, rgba(255,120,100,.42), rgba(255,60,40,.16) 62%, rgba(255,60,40,0))',duration:0.12},@{yin-0.05});
  tl.fromTo('#spot',{opacity:1},{keyframes:[{opacity:.3,duration:.05},{opacity:1,duration:.05},{opacity:.5,duration:.05},{opacity:1,duration:.1}]},@{yin-0.05});
  tl.to('#shEnv',{opacity:0,duration:0.15},@{yin});
  tl.fromTo('#shShark',{opacity:0,scale:0.75,svgOrigin:'220 150'},{opacity:1,scale:1.05,svgOrigin:'220 150',duration:0.35,ease:'back.out(2)'},@{yin});
  tl.fromTo('#jawL',{rotation:0,svgOrigin:'100 146'},{rotation:-16,svgOrigin:'100 146',duration:0.22,ease:'power2.out',yoyo:true,repeat:5},@{yin+0.2});
  tl.to('#eyesNice',{opacity:0,duration:0.1},@{yin}); tl.to('#eyesSly',{opacity:1,duration:0.1},@{yin});
  tl.to('#yin0',{color:'#FF4A36',textShadow:'0 0 34px rgba(255,74,54,.6)',duration:0.1},@{yin-0.05});
  tl.fromTo('#yin .gc',{opacity:0,x:0},{keyframes:[{opacity:.9,x:-12,duration:.05},{x:9,duration:.05},{x:-6,duration:.05},{opacity:0,x:0,duration:.1}]},@{yin-0.05});
  tl.fromTo('#yin .gr',{opacity:0,x:0},{keyframes:[{opacity:.9,x:12,duration:.05},{x:-9,duration:.05},{x:6,duration:.05},{opacity:0,x:0,duration:.1}]},@{yin-0.05});
  PUNCH(@{yin-0.1},1.14,0.45); SHAKE(@{yin+0.05},8);
  // beat 2 · 中国企业千万别学: companies walk up to copy the trick, the stamp slams, they jump back
  for(let i=0;i<6;i++){ const x0=-200-i*150, x1=70+i*52-(i>2?40:0), y=i%2?650:700;
    tl.fromTo('#wk'+i,{x:x0,y:y,opacity:1,rotation:0},{x:x1,y:y,duration:1.0,ease:'power1.out'},@{dont-0.35}+i*0.04);
    tl.fromTo(['#wl'+i+'a','#wl'+i+'b'],{rotation:-25},{rotation:25,duration:0.12,repeat:7,yoyo:true,ease:'none',stagger:0.06},@{dont-0.35}+i*0.04);
    tl.to('#wk'+i,{y:y-70,rotation:-18-i*4,x:x1-60-i*10,duration:0.35,ease:'power2.out'},@{dont+0.95});
    tl.to('#wk'+i,{y:i===2?y+40:y,rotation:i===2?-90:-8,duration:0.45,ease:'bounce.out'},@{dont+1.3});
    tl.fromTo('#ww'+i,{opacity:0,y:10},{opacity:1,y:0,duration:0.15},@{dont+0.98}); }
  SHOW('#b2',@{dont});
  PUNCH(@{dont},1.0,0.5);
  tl.fromTo('#stampOp',{scale:2.6,opacity:0,rotation:-16},{scale:1,opacity:1,rotation:-7,duration:0.24,ease:'power4.in'},@{dont+0.7});
  SHAKE(@{dont+0.94},18);
  // beat 3 · 两件事: the envelope opens, the letter inside is the news, it splits into the two questions
  host('C',@{two-1.7},0.8);
  tl.to('#walkers',{opacity:0,x:-80,duration:0.4},@{two-1.6}); tl.to(['#stampOp','#shadow'],{opacity:0,duration:0.3},@{two-1.6});
  tl.to('#spot',{x:420,duration:0.8,ease:'power3.inOut'},@{two-1.6});
  tl.to('#env',{x:330,y:-40,scale:1.2,duration:0.8,ease:'power3.inOut',transformOrigin:'50% 50%'},@{two-1.6});
  tl.to('#eyesSly',{opacity:0,duration:0.2},@{two-1.0}); tl.to('#eyesNice',{opacity:1,duration:0.2},@{two-1.0});
  tl.fromTo('#flap',{scaleY:1,svgOrigin:'170 30'},{scaleY:-1,svgOrigin:'170 30',duration:0.45,ease:'power2.inOut'},@{two-0.9});
  tl.set('#letter',{opacity:1,x:330,y:-20,scale:1.2},@{two-0.6});
  tl.fromTo('#letter',{y:-20},{y:-170,scale:1.9,duration:0.7,ease:'back.out(1.4)'},@{two-0.55});
  SHOW('#b3',@{two-1.5});
  tl.to('#letter',{opacity:0,scale:2.4,duration:0.25},@{two+0.05});
  tl.fromTo('#tc1',{opacity:0,x:560,y:-220,scale:0.6},{opacity:1,x:0,y:0,scale:1,duration:0.6,ease:'power3.out'},@{two+0.05});
  tl.fromTo('#tc2',{opacity:0,x:-120,y:-220,scale:0.6},{opacity:1,x:0,y:0,scale:1,duration:0.6,ease:'power3.out'},@{two+0.25});
  tl.to('#env',{opacity:0,y:40,duration:0.4},@{two+0.05});
  tl.to(['#tc1','#tc2'],{scale:1.06,duration:0.2,yoyo:true,repeat:1,stagger:0.15},@{share});
  tl.to('#op',{opacity:0,duration:0.3},@{date-0.4});

  // ===== 02 the news
  host('C',@{date-0.5});
  SHOW('#b4',@{date-0.1});
  tl.fromTo('#news',{rotationX:28,y:80,transformPerspective:1600,transformOrigin:'50% 100%'},{rotationX:0,y:0,duration:1.0,ease:'power3.out'},@{date});
  tl.to('#hl60',{scaleX:1,duration:0.6,ease:'power2.inOut'},@{date+1.3});
  tl.to('#hlvb',{scaleX:1,duration:0.6,ease:'power2.inOut'},@{invite});
  ADD('#b4l',@{invite+0.2});
  host('O',@{sixty-0.5});
  tl.to('#b4',{opacity:0,duration:0.3},@{sixty-0.35});
  SHOW('#b5',@{sixty+0.3});
  for(let c=0;c<24;c++) for(let r=0;r<10;r++){ if(c<6) tl.to('#d'+r+'_'+c,{backgroundColor:'#4D8DFF',boxShadow:'0 0 12px rgba(77,141,255,.9)',duration:0.25},@{sixty+0.1}+c*0.12+r*0.025); }
  WHEEL('#n60',@{sixty+0.1},1.3);
  ADD('#b5q',@{quarter});
  host('R',@{notice-0.5});
  SHOW('#b6',@{notice});
  LINE('#b6b',@{notlaid-0.3});
  tl.to('#strk6',{scaleX:1,duration:0.4,ease:'power3.inOut'},@{notlaid+0.5});
  SHOW('#b7',@{choose});
  LIGHT('#nd1',@{choose+0.3});
  tl.to('#tfill',{scaleX:0.5,duration:0.6,ease:'power2.inOut'},@{dec-0.4}); LIGHT('#nd2',@{dec}); ADD('#tx2',@{dec});
  tl.to('#tfill',{scaleX:1,duration:0.6,ease:'power2.inOut'},@{monthend-0.4}); LIGHT('#nd3',@{monthend}); ADD('#tx3',@{monthend});

  // ===== 03 the numbers
  host('F',@{yours-0.4},0.8);
  SHOW('#b8',@{yours});
  ADD('#b8s',@{hear}); PUNCH(@{hear},1.15,0.5); PUNCH(@{bad-1.0},1.0,0.5);
  host('C',@{bad-1.0},0.8);
  SHOW('#b9',@{bad-0.8});
  tl.set('#h10',{opacity:1},0); tl.set('#h10a',{yPercent:115},0);
  DRAW('#pdown',@{bad-0.4},1.4,'power1.in');
  // 恰恰相反: the falling line turns over and climbs
  tl.to('#h9 .ln',{yPercent:-115,duration:0.35,ease:'power3.in',stagger:0.04},@{opposite-0.2});
  tl.set('#h10a',{opacity:1},@{opposite+0.05}); tl.fromTo('#h10a',{yPercent:115},{yPercent:0,duration:0.8,ease:E},@{opposite+0.05});
  tl.to('#pdown',{opacity:0,duration:0.3},@{opposite});
  DRAW('#pup',@{opposite},0.9,'power3.out');
  tl.fromTo('#pupdot',{opacity:0,scale:0.4,transformOrigin:'50% 50%'},{opacity:1,scale:1,duration:0.4,ease:'back.out(3)'},@{opposite+0.8});
  SHAKE(@{opposite+0.05},8);
  SHOW('#b11',@{fiscal});
  WHEEL('#n1337',@{profit+0.3},1.5);
  tl.fromTo('#er',{rotationX:24,y:50,transformPerspective:1600,transformOrigin:'50% 100%'},{rotationX:0,y:0,duration:0.9,ease:'power3.out'},@{fiscal});
  tl.fromTo('#mkni',{scaleX:0},{scaleX:1,duration:0.6,ease:'power2.inOut'},@{profit-0.2});
  ADD('#up31',@{up31},{x:-30,y:0,e:'back.out(2)'});
  SHOW('#b12',@{perday-0.1});
  DRAW('#dial',@{perday+0.3},3.0,'none');
  // 20 多亿: full screen — his gestures carry this line
  host('F',@{day-0.3},0.9);
  SHOW('#b13',@{day+0.1});
  SHOW('#b13b',@{notbad});
  PUNCH(@{notbad},1.1,0.6);
  PUNCH(@{spend-0.3},1.0,0.5);
  host('R',@{spend-0.3},0.9);

  // ===== 04 where the money goes
  SHOW('#b14',@{spend+0.2});
  ADD('#chiplbl',@{spend+1.8});
  LINE('#b14b',@{chips-0.2});
      host('C',@{capex-0.6});
  SHOW('#b15',@{capex-0.2});
  ADD('#bv1',@{bar1+0.5}); WHEEL('#v1',@{bar1+0.2},1.0);
  ADD('#bv2',@{bar2+0.5}); WHEEL('#v2',@{bar2+0.2},1.1);
  ADD('#x2',@{double},{s:0.5,y:0,e:'back.out(2.5)'}); ADD('#b15h',@{double+0.1});
  ADD('#bv3',@{bar3}); WHEEL('#v3',@{bar3-0.1},0.9); ADD('#b15s',@{bar3+0.4});
  host('R',@{plain+0.4});
  SHOW('#b16',@{plain+0.75});
  gsap.set('#beam',{rotation:0});
  ADD('#slip',@{salary},{y:-120,d:0.6,e:'bounce.out'});
  tl.to('#beam',{rotation:-6,duration:0.7,ease:'power2.out'},@{salary+0.45});
  tl.to('#panL',{y:33,duration:0.7,ease:'power2.out'},@{salary+0.45}); tl.to('#panR',{y:-33,duration:0.7,ease:'power2.out'},@{salary+0.45});
  ADD('#gpu',@{gpu},{y:-160,d:0.6,e:'power2.in'});
  tl.to('#beam',{rotation:16,duration:0.9,ease:'back.out(1.6)'},@{gpu+0.55});
  tl.to('#panL',{y:-88,duration:0.9,ease:'back.out(1.6)'},@{gpu+0.55}); tl.to('#panR',{y:88,duration:0.9,ease:'back.out(1.6)'},@{gpu+0.55});
  LINE('#b16b',@{gpu+0.1});
  SHAKE(@{gpu+0.6},6);

  // ===== 05 the list
  host('C',@{key-0.4});
  SHOW('#b17',@{key});
  { // pixel sprites, drawn once at low resolution and scaled up
    const px=(id,rows,pal)=>{ const g=$(id).getContext('2d'); rows.forEach((r,y)=>[...r].forEach((c,x)=>{ if(c!=='.'){ g.fillStyle=pal[c]; g.fillRect(x,y,1,1);} })); };
    const pad=['........................................','........................................','........................................','.........kkkkkkkkkkkkkkkkkkkkkk..........','.......kkwwwwwwwwwwwwwwwwwwwwwwkk........','......kwwwwwwwwwwwwwwwwwwwwwwwwwwk.......','.....kwwwwkkwwwwwwwwwwwwwwwwgwwwwwk......','....kwwwwkkkkwwwwwwwwwwwwwwyyrwwwwwk.....','....kwwwkkkkkkwwwwwwggwwwwbbwrrwwwwk.....','....kwwwwkkkkwwwwwwwggwwwwwbwrwwwwwk.....','....kwwwwwkkwwwwwwwwwwwwwwwwbwwwwwwk.....','...kwwwwwwwwwwwwkkkkkkkkwwwwwwwwwwwwk....','...kwwwwwwwwwwwkk......kkwwwwwwwwwwwk....','...kwwwwwwwwwwk..........kwwwwwwwwwwk....','..kwwwwwwwwwwk............kwwwwwwwwwwk...','..kwwwwwwwwwk..............kwwwwwwwwwk...','..kwwwwwwwwk................kwwwwwwwwk...','...kwwwwwwk..................kwwwwwwk....','....kkkkkk....................kkkkkk.....'];
    px('pxPad',pad.map(r=>r.padEnd(40,'.')),{k:'#1c2440',w:'#e8eef8',g:'#3fbf5a',y:'#f5c242',r:'#e8473c',b:'#4d8dff'});
    const win=[]; for(let y=0;y<28;y++){ let r=''; for(let x=0;x<40;x++){ const inW=x>=6&&x<34&&y>=2&&y<26; const bar=inW&&y<6; const pane=inW&&!bar&&(x===19||x===20||y===14||y===15);
      r+= !inW?'.':(bar?'t':(pane?'k':((x<20)?(y<14?'r':'b'):(y<14?'g':'y')))); } win.push(r); }
    px('pxWin',win,{t:'#2b3a66',k:'#0e1424',r:'#f25022',g:'#7fba00',b:'#00a4ef',y:'#ffb900'});
    const go=$('pxOver').getContext('2d'); go.fillStyle='#ff4a36'; go.font='bold 10px monospace'; go.textBaseline='top'; go.fillText('LEGACY',1,1); go.fillText('老业务',40,1);
  }
  tl.fromTo('#lx',{opacity:0,y:-300},{opacity:1,y:0,duration:0.5,ease:'steps(6)'},@{xbox-0.15});
  tl.fromTo('#lw',{opacity:0,y:-300},{opacity:1,y:0,duration:0.5,ease:'steps(6)'},@{windows-0.15});
  tl.to(['#lx','#lw'],{filter:'grayscale(1) brightness(.8)',duration:0.3,ease:'steps(3)'},@{old+0.2});
  tl.fromTo('#pxOver',{opacity:0},{keyframes:[{opacity:1,duration:0.01},{opacity:0,duration:0.12,delay:0.12},{opacity:1,duration:0.01,delay:0.12},{opacity:0,duration:0.01,delay:0.12},{opacity:1,duration:0.01,delay:0.12}]},@{old});
  SHAKE(@{old+0.1},10);

  // ===== 06 the mind game
  host('R',@{old+0.3});
  SHOW('#b18',@{old+0.6});
  tl.fromTo('#mail',{rotationX:20,transformPerspective:1400,y:40},{rotationX:0,y:0,duration:0.9,ease:'power3.out'},@{old+0.6});
  ADD('#cash',@{sev-0.2},{y:-30});
  tl.to('#cash .chip',{scale:0.62,transformOrigin:'0 50%',duration:0.5,ease:'power3.inOut'},@{notmuch}); ADD('#cashs',@{notmuch+0.1});
  tl.fromTo('#cursor',{opacity:0,x:200,y:160},{opacity:1,x:0,y:0,duration:0.9,ease:'power3.out'},@{notvol});
  tl.to('#cursor',{x:-40,y:-120,duration:0.8,ease:'power2.inOut'},@{notvol+1.2});
  tl.to('#rej',{borderColor:'#FF4A36',color:'#fff',duration:0.3},@{notvol+1.9});
  tl.to('#cursor',{scale:0.82,duration:0.08,yoyo:true,repeat:1},@{unsafe-0.1});
  tl.to('#rej',{backgroundColor:'#FF4A36',duration:0.1},@{unsafe});
  FLASH(@{unsafe}); SHAKE(@{unsafe+0.25},18);
  tl.to('#mail',{opacity:0.3,duration:0.3},@{unsafe+0.1}); tl.to('#cash',{opacity:0,duration:0.3},@{unsafe+0.1});
  tl.fromTo('#unsafe',{opacity:0,scale:2.4},{opacity:1,scale:1,duration:0.26,ease:'power4.in'},@{unsafe+0.05});
  PUNCH(@{unsafe},1.14,0.4); PUNCH(@{go-0.5},1.0,0.4);
  host('F',@{go-0.5},0.9);
  SHOW('#b19',@{go});
  const POP=(sel,t)=>tl.fromTo(sel,{opacity:0,scale:1.6},{opacity:1,scale:1,duration:0.32,ease:'back.out(2.6)'},t);
  POP('#g0',@{go+0.1}); POP('#g1',@{go+0.6}); POP('#g2',@{money}); POP('#g3',@{name});
  tl.to(['#g0','#g1','#g2','#g3'],{opacity:0.35,duration:0.4},@{stay});
  POP('#s0',@{stay+0.1}); POP('#s1',@{list-0.4}); POP('#s2',@{force});
  PUNCH(@{list},1.1,0.5); PUNCH(@{mind-0.4},1.0,0.4);
  SHOW('#b20',@{mind-0.3});
  SHOW('#b21',@{bosses-0.1});
  tl.fromTo('#stamp2',{scale:2.4,opacity:0,rotation:-14},{scale:1,opacity:1,rotation:-6,duration:0.28,ease:'power4.in'},@{bosses+0.45});
  SHAKE(@{bosses+0.73},16); PUNCH(@{bosses+0.4},1.12,0.4); PUNCH(@{aidev-0.4},1.0,0.4);

  // ===== 07 not alone
  host('C',@{aidev-0.4},0.9);
  SHOW('#b22',@{aidev});
  LINE('#b22b',@{notone-0.3});
  tl.to('#tl0',{rotationY:180,duration:0.6,ease:'power3.inOut'},@{notone});
  const flip=[9,17,3,26,12,31,6,21,38,14,28,1,35,19,24,10,33,5,29,15,37,22,8,27];
  flip.forEach((k,i)=>tl.to('#tl'+k,{rotationY:180,duration:0.5,ease:'power3.inOut'},@{firms-1.2}+i*0.07));
  flip.slice(0,20).forEach((k,i)=>tl.fromTo('#tl'+k+' s',{opacity:0,scaleY:0},{opacity:1,scaleY:1,duration:0.3,ease:'power2.out'},@{hidden}+i*0.035));
  ADD('#b22h',@{hidden+0.1});

  // ===== 08 what to do
  SHOW('#b23',@{plan-0.5});
  nodes.forEach((p,i)=>tl.to('#nn'+i,{opacity:1,duration:0.3},@{plan}+i*0.05));
  tl.fromTo(['#nc','#nt'],{opacity:0,scale:0.3,transformOrigin:'480px 230px'},{opacity:1,scale:1,duration:0.6,ease:'back.out(2)'},@{alltime});
  nodes.forEach((p,i)=>DRAW('#nl'+i,@{alltime+0.4}+i*0.06,0.6));
  LINE('#b23b',@{embrace-0.5});
  tl.to('#nc',{attr:{r:84},duration:0.4,ease:'back.out(3)'},@{embrace});
  nodes.forEach((p,i)=>tl.to('#nn'+i,{attr:{fill:'#4D8DFF'},duration:0.3},@{embrace}+i*0.02));
  host('F',@{how-0.4},0.7);
  SHOW('#b24',@{how});
  PUNCH(@{how},1.15,0.5);
  LINE('#b24b',@{how+1.1});
  tl.fromTo('#qmark',{opacity:0,scale:0.6,rotation:-12},{opacity:1,scale:1,rotation:0,duration:0.7,ease:'back.out(2)'},@{how+1.2});
  PUNCH(@{know-0.2},1.0,0.5);
  host('C',@{know-0.3},0.7);
  SHOW('#b25',@{know});
  DRAW('#shield',@{know+0.3},1.1);
  DRAW('#check',@{know+1.3},0.5,'power3.out');
  ADD('#b25s',@{lost-0.3});

  // ===== 09 my path: a collage of what I actually did
  host('O',@{mcn-0.8});
  SHOW('#b26',@{mcn-0.6});
  tl.fromTo('#paper',{clipPath:'inset(0 100% 0 0)'},{clipPath:'inset(0 0% 0 0)',duration:0.5,ease:'steps(5)'},@{mcn-0.6});
  const DROP=(sel,t,r)=>tl.fromTo(sel,{opacity:0,y:-500,rotation:r-14},{opacity:1,y:0,rotation:r,duration:0.42,ease:'steps(5)'},t);
  DROP('#c1',@{mcn-0.2},-6); DROP('#c2',@{oss-0.2},3); DROP('#c3',@{biz-0.2},-2);
  tl.set('#arr',{opacity:1},@{oss-0.4}); DRAW('#arr1',@{oss-0.4},0.4); DRAW('#arr2',@{biz-0.4},0.4);
  tl.to('#c2',{scale:1.12,duration:0.3,ease:'steps(3)',yoyo:true,repeat:1},@{oss+0.8});

  // ===== 10 ending
  host('O',@{dare-0.2});
  tl.fromTo('#meTile',{opacity:0,scale:0.8},{opacity:1,scale:1,duration:0.5,ease:'power3.out'},@{dare+0.1});
  tl.to('#meTile',{scale:1.18,duration:0.5,ease:'back.out(2)'},@{replaced+0.8});
  SHOW('#b27',@{dare});
  tl.fromTo('#ppl .p',{opacity:0,y:20},{opacity:1,y:0,duration:0.4,stagger:0.015,ease:'power2.out'},@{dare+0.2});
  LINE('#b27b',@{replaced-0.4});
  for(let i=0;i<30;i++){ if(i===14) continue; const d=@{replaced}+((i*7)%30)*0.02;
    tl.to('#pp'+i+' .hm',{opacity:0,duration:0.25},d); tl.fromTo('#pp'+i+' .cp',{opacity:0,scale:0.6},{opacity:1,scale:1,duration:0.3,ease:'back.out(2)'},d); }
  tl.to('#pp14 .hm',{color:'#FFFFFF',filter:'drop-shadow(0 0 12px #4D8DFF) drop-shadow(0 0 24px #4D8DFF)',duration:0.4},@{replaced+0.6});
  tl.to('#pp14',{scale:1.3,duration:0.5,ease:'back.out(2)'},@{replaced+0.6});
  host('F',@{you},0.7);
  SHOW('#b28',@{you});
  PUNCH(@{you},1.18,0.6);
  PUNCH(@{help-0.3},1.0,0.5);
  host('R',@{help-0.3},0.8);
  SHOW('#b29',@{help});
  ADD('#fcard',@{help+1.2},{y:40,d:0.7});
  tl.to('#fbtn',{scale:0.9,duration:0.12,yoyo:true,repeat:1},@{bye-0.9});
  tl.to('#fbtn',{backgroundColor:'#2A303B',boxShadow:'0 0 0 rgba(0,0,0,0)',duration:0.2},@{bye-0.75});

  const MB='{"samplesPerFrame":8,"shutterAngle":360,"shutterPhase":-180}';
  document.querySelectorAll('.ln, .wheel .st, .tcard, #news, #x2, #up31, #cursor, #slip, #gpu, #legacy, #unsafe, #lx, #lw, #oss, #qmark, #fcard, #mail, #cash, .half .it, .step, #b15h, #b4l')
    .forEach(el=>{ if(!window.__draft) el.setAttribute('data-hf-motion-blur',MB); });
  window.__timelines["main"]=tl;
})();
</script>

<!-- registry: motion-blur -->
<script>
  (function () {
    /* SHUTTER_SNIPPET_START */
    if (!window._hfMbUid) window._hfMbUid = 0;
    if (!window._hfMbAttached) window._hfMbAttached = new WeakSet();
    if (!window._hfMbSkipped) window._hfMbSkipped = new WeakSet();
    if (!window._hfMbProxies) window._hfMbProxies = new WeakSet();
    if (!window._hfMbTimeline) window._hfMbTimeline = new WeakMap();
    if (!window._hfMbWarned) window._hfMbWarned = new WeakSet();

    // The declarative form. A copy of a target must not carry it, or the copy is swept
    // as a target of its own; the group's own marker is `data-hf-motion-blur-group`.
    var SWEEP_ATTR = "data-hf-motion-blur";
    // About eight seconds. Long enough for an asynchronously mounted sub-composition, short
    // enough that a page with a genuine mistake in it reports before anyone stops watching.
    var POLL_MS = 32;
    var POLL_TICKS = 250;
    var SWEEP_SELECTOR = "[" + SWEEP_ATTR + "]";
    var OPTION_KEYS = ["shutterAngle", "shutterPhase", "samplesPerFrame", "fps", "sharp"];

    // A copy is a deep clone, so the attribute rides along on the root AND on every marked
    // descendant. Any one left behind is swept as a target of its own, which clones again.
    var COPY_STRIP = [SWEEP_ATTR, "data-composition-id", "data-fps"];

    // sharp 0 hides a moving target through this marker rather than its own visibility,
    // which the author's timeline (autoAlpha) may be writing too.
    var HIDE_ATTR = "data-hf-motion-blur-hiding";

    function installHideRule() {
      if (document.getElementById("hf-mb-hide")) return;
      var rule = document.createElement("style");
      rule.id = "hf-mb-hide";
      rule.textContent = "[" + HIDE_ATTR + "]{visibility:hidden!important}";
      (document.head || document.documentElement).appendChild(rule);
    }

    function stripAttrs(el) {
      for (var a = 0; a < COPY_STRIP.length; a++) el.removeAttribute(COPY_STRIP[a]);
    }

    function stripCopyAttrs(root) {
      stripAttrs(root);
      var inner = root.querySelectorAll("[" + COPY_STRIP.join("],[") + "]");
      for (var i = 0; i < inner.length; i++) stripAttrs(inner[i]);
    }

    // Shutter length is measured in frames, so the snippet must know the composition
    // frame rate: explicit option, else the target's OWN root, else the first root in
    // the document, else 30. The target's root is what makes two compositions on one
    // page read their own data-fps instead of sharing the first one written.
    function resolveFps(optionFps, target) {
      var explicit = Number(optionFps);
      if (explicit > 0) return explicit;

      var scoped = target ? target.closest("[data-composition-id][data-fps]") : null;
      var root = scoped || document.querySelector("[data-composition-id][data-fps]");
      var rootFps = root ? Number(root.getAttribute("data-fps")) : 0;
      if (rootFps > 0) return rootFps;

      return 30;
    }

    function numOption(value, fallback) {
      return value !== undefined ? Number(value) : fallback;
    }

    // A resolved `transform` is either "none", a 2D matrix(a,b,c,d,e,f) or a 3D
    // matrix3d of 16. Splitting the numbers into the linear part and the
    // translation is what lets the deadband below use a pixel tolerance on the
    // one and an angle/ratio tolerance on the other.
    function parseTransform(value) {
      if (!value || value === "none") return { linear: [1, 0, 0, 1], translate: [0, 0, 0] };
      var nums = value
        .slice(value.indexOf("(") + 1, -1)
        .split(",")
        .map(parseFloat);
      if (nums.length === 16) {
        return {
          linear: [
            nums[0],
            nums[1],
            nums[2],
            nums[4],
            nums[5],
            nums[6],
            nums[8],
            nums[9],
            nums[10],
            nums[3],
            nums[7],
            nums[11],
            nums[15],
          ],
          translate: [nums[12], nums[13], nums[14]],
        };
      }
      return {
        linear: [nums[0], nums[1], nums[2], nums[3]],
        translate: [nums[4], nums[5], 0],
      };
    }

    // Deadband: half a pixel of travel, a thousandth of a unit of linear change,
    // about 0.06 degrees or 0.1% of scale. Below it the average is the source.
    // The 2D and 3D forms have different arities, so a change of form counts as
    // movement rather than being compared component by component.
    function differs(a, b) {
      if (a.linear.length !== b.linear.length) return true;
      for (var i = 0; i < a.linear.length; i++) {
        if (Math.abs(a.linear[i] - b.linear[i]) > 0.001) return true;
      }
      for (var j = 0; j < 3; j++) {
        if (Math.abs(a.translate[j] - b.translate[j]) > 0.5) return true;
      }
      return false;
    }

    window.attachMotionBlur = function (selector, tl, opts) {
      opts = opts || {};
      var shutterAngle = numOption(opts.shutterAngle, 720);
      var shutterPhase = numOption(opts.shutterPhase, -360);
      var requestedSamples = numOption(opts.samplesPerFrame, 16);
      var sharp = opts.sharp !== 0;
      if (!sharp) installHideRule();
      var samples = Number.isFinite(requestedSamples)
        ? Math.max(2, Math.min(64, Math.round(requestedSamples)))
        : 16;
      var items = Array.isArray(selector) ? selector : [selector];
      var targets = items.reduce(function (acc, s) {
        if (typeof s === "string") {
          document.querySelectorAll(s).forEach(function (el) {
            acc.push(el);
          });
        } else if (s instanceof Element) {
          acc.push(s);
        }
        return acc;
      }, []);

      // `samples` counts sub-intervals of the shutter window, so there is one copy at
      // every interval boundary — both ends of the window included — and each carries
      // 1/samples of the source. That is what the reference export shows: the outermost
      // copy sits exactly one frame away from the frame time, not half a step short.
      var copies = samples + 1;
      var alpha = String(1 / samples);

      // A copy loses the `#id` rules that styled the original, so it carries its resolved style inline
      // (enumerated: Chrome returns "" for a computed cssText). Visibility is not frozen: the root
      // follows the group each frame, so a target hidden at attach still smears.
      function resolvedStyles(source, out, parentVisibility) {
        var cs = getComputedStyle(source);
        var text = "";
        for (var i = 0; i < cs.length; i++) {
          var value = cs.getPropertyValue(cs[i]);
          var inherited = parentVisibility === undefined || value === parentVisibility;
          if (cs[i] === "visibility" && inherited) continue;
          text += cs[i] + ":" + value + ";";
        }
        // A copy is a still of one instant. Left live, an inherited transition or
        // keyframe animation would carry it somewhere the timeline never sampled.
        out.push(text + "transition:none;animation:none;");
        for (var c = 0; c < source.children.length; c++) {
          resolvedStyles(source.children[c], out, cs.getPropertyValue("visibility"));
        }
        return out;
      }

      function paintResolvedStyles(copy, styles, cursor) {
        copy.style.cssText = styles[cursor.i++];
        for (var c = 0; c < copy.children.length; c++) {
          paintResolvedStyles(copy.children[c], styles, cursor);
        }
      }

      // Perspective applies to a parent's children only, and a copy is a grandchild.
      // Sharing the parent's 3D context would need preserve-3d on the group, which
      // mix-blend-mode flattens, so each copy carries the perspective itself. See the
      // header for what that does to the vanishing point.
      function parentPerspective(el) {
        var value = el.parentNode ? getComputedStyle(el.parentNode).perspective : "none";
        return value && value !== "none" ? "perspective(" + value + ") " : "";
      }

      function attachOne(el) {
        var group = document.createElement("div");
        group.setAttribute("data-hf-motion-blur-group", "hf-mb-" + window._hfMbUid++);
        group.style.cssText =
          "position:absolute;left:0;top:0;width:0;height:0;isolation:isolate;pointer-events:none;display:none;";

        var clones = [];
        for (var k = 0; k < copies; k++) {
          var clone = el.cloneNode(true);
          clone.removeAttribute("id");
          stripCopyAttrs(clone);
          clones.push(clone);
          group.appendChild(clone);
        }
        var s = {
          el: el,
          group: group,
          clones: clones,
          samples: [],
          perspective: "",
          watch: null,
        };

        // Resolved styles and the parent's perspective are px once read, so a
        // container-relative element needs them again when its box changes. Per frame
        // that would walk the whole subtree once per copy; on resize it costs nothing
        // on a fixed-size render and keeps a live preview honest.
        function snapshot() {
          // Read a target hidden right now (an autoAlpha entrance) as shown, so a descendant
          // hidden by its own rule still differs from it; the inline value goes back exactly.
          var hidden = getComputedStyle(el).visibility !== "visible";
          var inline = el.style.getPropertyValue("visibility");
          var priority = el.style.getPropertyPriority("visibility");
          if (hidden) el.style.setProperty("visibility", "visible", "important");
          var styles;
          try {
            styles = resolvedStyles(el, []);
          } finally {
            if (hidden) el.style.setProperty("visibility", inline, priority);
          }
          s.perspective = parentPerspective(el);
          for (var c = 0; c < clones.length; c++) {
            paintResolvedStyles(clones[c], styles, { i: 0 });
            clones[c].style.position = "absolute";
            clones[c].style.margin = "0";
            clones[c].style.opacity = alpha;
            clones[c].style.mixBlendMode = "plus-lighter";
          }
        }

        // Snapshot BEFORE the group enters the page, so a throw in the style walk leaves
        // nothing behind: the record the rollback needs does not exist until it returns.
        snapshot();
        el.parentNode.insertBefore(group, el);
        if (typeof ResizeObserver === "function") {
          s.watch = new ResizeObserver(snapshot);
          s.watch.observe(el);
        }
        return s;
      }

      var state = [];
      // Every element this call marked. A throw inside `attachOne` never returns its
      // record, so `state` alone cannot give the marks back.
      var claimed = [];
      try {
        for (var q = 0; q < targets.length; q++) {
          var candidate = targets[q];
          // One group per element, whether a second call names it or one call names it
          // twice: a second set of copies over the first would double the ink. Marked
          // BEFORE the copies go in: inserting them runs custom-element reactions
          // synchronously, and one that registers a timeline re-enters the write trap.
          if (window._hfMbAttached.has(candidate)) continue;
          window._hfMbAttached.add(candidate);
          window._hfMbTimeline.set(candidate, tl);
          claimed.push(candidate);
          state.push(attachOne(candidate));
        }
      } catch (e) {
        unmark(claimed);
        discard(state);
        throw e;
      }
      // Nothing to blur means nothing to seek: a tracker here would run the whole sample
      // loop every frame over an empty set.
      if (state.length === 0) return;

      // One seek loop drives the whole call, so the window is ONE length, and it belongs
      // to the composition of an element this call actually attached.
      var fps = resolveFps(opts.fps, state[0].el);
      for (var d = 1; d < state.length; d++) {
        if (resolveFps(opts.fps, state[d].el) === fps) continue;
        var line = "one call cannot blur compositions at different frame rates; using ";
        console.warn("[motion-blur] " + line + fps, state[d].el);
        break;
      }

      function readTransform(el) {
        var cs = getComputedStyle(el);
        return {
          css: cs.transform,
          origin: cs.transformOrigin,
          opacity: cs.opacity,
          visibility: cs.visibility,
          parsed: parseTransform(cs.transform),
        };
      }

      var scheduled = false;

      function applyShutter() {
        var shutterTime = shutterAngle / 360 / fps;
        if (!(shutterTime > 0)) {
          state.forEach(function (s) {
            s.group.style.display = "none";
          });
          return;
        }

        var t0 = tl.time();
        var duration = tl.duration();
        var windowStart = t0 + shutterPhase / 360 / fps;

        // Sample the real trajectory: seek to each sub-frame time with events
        // suppressed (so no tween callbacks, including this tracker's, fire),
        // read the resolved transform, then restore the frame time.
        try {
          for (var k = 0; k < copies; k++) {
            var tk = windowStart + (k / samples) * shutterTime;
            tl.time(Math.min(duration, Math.max(0, tk)), true);
            state.forEach(function (s) {
              s.samples[k] = readTransform(s.el);
            });
          }
        } finally {
          tl.time(t0, true);
        }

        state.forEach(function (s) {
          // Read the element as the timeline left it: the marker is this snippet's own.
          if (!sharp) s.el.removeAttribute(HIDE_ATTR);
          var current = readTransform(s.el);
          var moved = false;
          for (var i = 0; i < copies; i++) {
            if (differs(s.samples[i].parsed, current.parsed)) {
              moved = true;
              break;
            }
          }
          if (!moved) {
            s.group.style.display = "none";
            return;
          }

          // The copies are absolutely positioned inside the group, and the group sits at
          // the origin of the element's own containing block, so the element's offset box
          // places them. Re-read every frame: a beat is free to move the box itself.
          var left = s.el.offsetLeft + "px";
          var top = s.el.offsetTop + "px";
          var width = s.el.offsetWidth + "px";
          var height = s.el.offsetHeight + "px";
          for (var j = 0; j < copies; j++) {
            var clone = s.clones[j];
            clone.style.left = left;
            clone.style.top = top;
            clone.style.width = width;
            clone.style.height = height;
            clone.style.transformOrigin = s.samples[j].origin;
            clone.style.transform =
              s.perspective + (s.samples[j].css === "none" ? "" : s.samples[j].css);
          }
          // The copies are the element's own ink, so they carry its opacity and visibility:
          // a beat that moves and fades at once would otherwise leave a full-strength
          // smear behind a vanishing element. It rides the group, not the copies, whose
          // own opacity is the 1/N shutter weight.
          s.group.style.opacity = current.opacity;
          // Set only where the element differs from its parent: an explicit value would
          // outlive an ancestor that hides later, like a clip that has ended.
          var shared = getComputedStyle(s.el.parentNode).visibility;
          s.group.style.visibility = current.visibility === shared ? "" : current.visibility;
          s.group.style.display = "";
          if (!sharp) s.el.setAttribute(HIDE_ATTR, "");
        });
      }

      // tl.eventCallback("onUpdate") is unavailable under the HyperFrames runtime proxy, so a
      // tracker tween's onUpdate fires on every seek. Sampling is deferred to a microtask:
      // seeking GSAP from inside its own render reads stale tween state, while the microtask
      // runs after the seek returns and before the frame is captured or painted.
      var _proxy = { t: 0 };
      try {
        tl.to(
          _proxy,
          {
            t: 1,
            duration: Math.max(tl.duration(), 0.1),
            ease: "none",
            onUpdate: function () {
              if (scheduled) return;
              scheduled = true;
              Promise.resolve().then(function () {
                scheduled = false;
                applyShutter();
              });
            },
          },
          0,
        );
      } catch (e) {
        unmark(claimed);
        discard(state);
        throw e;
      }
    };

    // An empty attribute means defaults; anything else is a JSON options object. A value that
    // is not an options object is skipped loudly rather than read as defaults, because a typo
    // in it would otherwise render as a silently unblurred element.
    function sweepOptions(el) {
      var text = (el.getAttribute(SWEEP_ATTR) || "").trim();
      if (text === "") return {};
      var parsed = null;
      try {
        parsed = JSON.parse(text);
      } catch (e) {
        return refuse(el, "is not JSON: " + text);
      }
      // `null`, a number and a string all parse. None of them is a set of options.
      if (parsed === null || typeof parsed !== "object" || Array.isArray(parsed)) {
        return refuse(el, "is not a JSON object: " + text);
      }
      var bad = unknownKey(parsed);
      if (bad !== null) return refuse(el, "names no such option: " + bad);
      var wrong = nonNumber(parsed);
      if (wrong !== null) return refuse(el, "needs a number for " + wrong);
      if (parsed.sharp !== undefined && parsed.sharp !== 0 && parsed.sharp !== 1) {
        return refuse(el, "needs 0 or 1 for sharp");
      }
      return parsed;
    }

    // A misspelled key is the likeliest typo in a JSON object, and reading it as
    // defaults is the silent no-op this attribute exists to remove.
    function unknownKey(parsed) {
      for (var key in parsed) {
        if (OPTION_KEYS.indexOf(key) < 0) return key;
      }
      return null;
    }

    // A key with a value the shutter cannot use is the same silent no-op as a key it does
    // not know: a non-numeric angle hides the smear, a non-numeric phase parks every copy
    // at the timeline's start. JSON gives real numbers, so anything else is a typo.
    function nonNumber(parsed) {
      for (var i = 0; i < OPTION_KEYS.length; i++) {
        var held = parsed[OPTION_KEYS[i]];
        if (held === undefined) continue;
        if (typeof held !== "number" || !Number.isFinite(held)) return OPTION_KEYS[i];
      }
      return null;
    }

    // A throw partway through an attach leaves an element blurred by nothing, so the copies
    // go too, along with the observer that would otherwise keep walking a detached subtree
    // on every resize of an element nothing blurs.
    // The mark is what a second trigger reads, so it is the first thing to give back.
    function unmark(els) {
      for (var i = 0; i < els.length; i++) {
        window._hfMbAttached.delete(els[i]);
        window._hfMbTimeline.delete(els[i]);
      }
    }

    function discard(state) {
      for (var i = 0; i < state.length; i++) {
        var s = state[i];
        if (s.watch !== null) s.watch.disconnect();
        if (s.group.parentNode !== null) s.group.parentNode.removeChild(s.group);
      }
    }

    function refuse(el, why) {
      window._hfMbSkipped.add(el);
      console.warn("[motion-blur] " + SWEEP_ATTR + " " + why, el);
      return null;
    }

    // An element belongs to the nearest composition above it, so a sub-composition's
    // targets follow that sub-composition's own timeline.
    function compositionOf(el) {
      var host = el.closest("[data-composition-id]");
      return host ? host.getAttribute("data-composition-id") : null;
    }

    // Anything else registered on the container is somebody else's bookkeeping: a
    // timeline is the thing this snippet can seek and extend.
    function isTimeline(value) {
      return !!value && typeof value.time === "function" && typeof value.to === "function";
    }

    // Attached, or skipped as unparseable. Both are terminal, so a later trigger must not
    // report or attach the element twice.
    function handled(el) {
      return window._hfMbAttached.has(el) || window._hfMbSkipped.has(el);
    }

    // The timeline registered for an element's own composition, or null. Read from the
    // registry rather than taken from whoever wrote it, so every trigger agrees.
    function timelineFor(el) {
      var id = compositionOf(el);
      if (id === null) return null;
      var registry = window.__timelines;
      var found = registry ? registry[id] : null;
      return isTimeline(found) ? found : null;
    }

    // A marked element whose parent is not an Element has no target above it: the parent
    // of a root is the Document, which has no `closest`.
    function nestedInTarget(el) {
      var parent = el.parentNode;
      if (parent === null || typeof parent.closest !== "function") return false;
      return parent.closest(SWEEP_SELECTOR) !== null;
    }

    // One owner of attaching one element. Answers whether the element still needs a trigger.
    function claim(el) {
      var tl = timelineFor(el);
      if (handled(el)) {
        var owner = window._hfMbTimeline.get(el);
        // Re-registering a key with a DIFFERENT timeline leaves the copies driven by the one
        // nobody seeks, which renders sharp and says nothing. Report it rather than guess.
        var changed = tl !== null && owner !== undefined && owner !== tl;
        if (changed && !window._hfMbWarned.has(el)) {
          window._hfMbWarned.add(el);
          console.warn(
            "[motion-blur] a second timeline registered for this element; the copies still follow the first",
            el,
          );
        }
        return true;
      }
      // Its group would be inserted into the live outer element, so the outer target's
      // style replay would walk a subtree its cursor no longer matches.
      if (nestedInTarget(el)) {
        refuse(el, "cannot blur a target inside another target; blur one of them");
        return true;
      }
      var opts = sweepOptions(el);
      if (opts === null) return true;
      if (tl === null) return false;
      window.attachMotionBlur(el, tl, opts);
      return true;
    }

    // Returns the elements still waiting for their composition to register a timeline.
    // The trap below runs this INSIDE the author's registration statement, so one bad
    // target must not abort the rest of their composition script.
    function sweep() {
      var pending = [];
      document.querySelectorAll(SWEEP_SELECTOR).forEach(function (el) {
        try {
          if (!claim(el)) pending.push(el);
        } catch (e) {
          window._hfMbSkipped.add(el);
          console.warn("[motion-blur] could not blur this element: " + e, el);
        }
      });
      return pending;
    }

    // Registering a timeline is the moment the author has finished building it, so trapping
    // the write attaches before the renderer captures a frame. A microtask would be too
    // early: it runs before the next `<script>` tag.
    function registrationProxy(container) {
      var proxy = new Proxy(container, {
        set: function (target, key, value) {
          target[key] = value;
          if (typeof key === "string") sweep();
          return true;
        },
      });
      window._hfMbProxies.add(proxy);
      return proxy;
    }

    function hookRegistration() {
      var held = window.__timelines;
      Object.defineProperty(window, "__timelines", {
        configurable: true,
        enumerable: true,
        get: function () {
          return held;
        },
        set: function (value) {
          var container = !!value && typeof value === "object";
          var fresh = container && !window._hfMbProxies.has(value);
          held = fresh ? registrationProxy(value) : value;
          if (fresh) sweep();
        },
      });
      // A container assigned before this snippet ran is replayed through the setter, so a
      // timeline already registered on it is swept too.
      if (held !== undefined) window.__timelines = held;
    }

    // The trap above cannot see every registration: the runtime owns the registry object,
    // wraps it per sub-composition, and mounts nested compositions asynchronously. So the
    // registry is also POLLED, which needs no cooperation from whoever writes it.
    function poll(ticks) {
      var pending = sweep();
      // The WHOLE budget, every time. Stopping the first tick nothing is pending kills the
      // poll one tick into an ordinary page, which is before a late composition arrives.
      if (ticks > 0) {
        setTimeout(function () {
          poll(ticks - 1);
        }, POLL_MS);
        return;
      }
      if (pending.length === 0) return;
      var count = pending.length + " element(s) carry " + SWEEP_ATTR;
      console.warn(
        "[motion-blur] " + count + ", and no composition registered a timeline for them",
        pending,
      );
    }

    if (!window._hfMbHooked) {
      window._hfMbHooked = true;
      hookRegistration();
      poll(POLL_TICKS);
    }
    /* SHUTTER_SNIPPET_END */
  })();
</script>

<!--
  Timeline integration example:

  <div id="root" data-composition-id="my-composition" data-duration="6" data-fps="30">
    <div id="my-box" data-hf-motion-blur></div>
    <div id="my-title" data-hf-motion-blur='{"shutterAngle": 360}'></div>
  </div>

  const tl = gsap.timeline({ paused: true });

  tl.fromTo("#my-box", { x: -100 }, { x: 1700, duration: 1.2, ease: "power3.inOut" }, 0.5);

  // Extend to data-duration so seeks past the last tween reach the blur callback.
  tl.set(document.body, {}, DATA_DURATION);

  // The registration below is what attaches both targets, in that order.
  window.__timelines = window.__timelines || {};
  window.__timelines["my-composition"] = tl;

  // Only for an element created later than the polling window above:
  attachMotionBlur("#late-box", tl, { shutterAngle: 720, samplesPerFrame: 16 });
-->

<script type="importmap">{"imports":{"three":"./assets/three/three.module.js","three/addons/":"./assets/three/addons/"}}</script>
<script type="module">
import * as THREE from "three";
import { Reflector } from 'three/addons/objects/Reflector.js';
import { EffectComposer } from 'three/addons/postprocessing/EffectComposer.js';
import { RenderPass } from 'three/addons/postprocessing/RenderPass.js';
import { BokehPass } from 'three/addons/postprocessing/BokehPass.js';
import { UnrealBloomPass } from 'three/addons/postprocessing/UnrealBloomPass.js';
import { OutputPass } from 'three/addons/postprocessing/OutputPass.js';
import { RoomEnvironment } from 'three/addons/environments/RoomEnvironment.js';

const clamp=x=>Math.max(0,Math.min(1,x)); const eo=x=>1-Math.pow(1-clamp(x),3); const eio=x=>{x=clamp(x);return x<.5?4*x*x*x:1-Math.pow(-2*x+2,3)/2;};
const ebk=x=>{x=clamp(x); const c1=1.4,c3=c1+1; return 1+c3*Math.pow(x-1,3)+c1*Math.pow(x-1,2);};
let seed=11; const rnd=()=>{seed=(seed*1664525+1013904223)>>>0; return seed/4294967296;};
const ACC=new THREE.Color(0x4d8dff);

function screenTex(kind){
  const c=document.createElement('canvas'); c.width=512; c.height=320; const g=c.getContext('2d');
  const gr=g.createLinearGradient(0,0,0,320); gr.addColorStop(0,'#26324a'); gr.addColorStop(1,'#111826'); g.fillStyle=gr; g.fillRect(0,0,512,320);
  g.fillStyle='rgba(140,170,220,.10)'; g.fillRect(0,0,512,22);
  if(kind===0){ for(let y=40;y<300;y+=16){ const w=60+rnd()*320; g.fillStyle='rgba(150,180,230,'+(0.12+rnd()*0.18)+')'; g.fillRect(24+(rnd()<.3?30:0),y,w,6);} }
  if(kind===1){ for(let i=0;i<6;i++){ g.fillStyle='rgba(150,180,230,.14)'; g.fillRect(24+(i%3)*160,40+Math.floor(i/3)*130,140,110);} }
  if(kind===2){ g.strokeStyle='rgba(120,170,255,.45)'; g.lineWidth=3; g.beginPath(); for(let x=0;x<=480;x+=16){ const y=230-x*0.25-Math.sin(x*0.05)*30-rnd()*14; x?g.lineTo(16+x,y):g.moveTo(16,y);} g.stroke(); }
  if(kind===3){ g.fillStyle='rgba(150,180,230,.16)'; g.fillRect(24,40,300,40); for(let y=100;y<300;y+=26){g.fillStyle='rgba(150,180,230,.1)'; g.fillRect(24,y,464,12);} }
  const t=new THREE.CanvasTexture(c); t.colorSpace=THREE.SRGBColorSpace; return t;
}
const TEX=[0,1,2,3].map(screenTex);

const r=new THREE.WebGLRenderer({canvas:document.getElementById('bg3d'),antialias:true,preserveDrawingBuffer:true});
r.setPixelRatio(1); r.setSize(1920,1080,false); r.toneMapping=THREE.ACESFilmicToneMapping; r.toneMappingExposure=1.0;
const sc=new THREE.Scene(); sc.background=new THREE.Color(0x040507); sc.fog=new THREE.FogExp2(0x040507,0.042);
const cam=new THREE.PerspectiveCamera(34,1920/1080,0.1,200); sc.add(cam);
// studio reflections for the hero objects (bars, chip) only — the room keeps its own dim look
const pmrem=new THREE.PMREMGenerator(r); const ENV=pmrem.fromScene(new RoomEnvironment(),0.04).texture;

const floor=new Reflector(new THREE.PlaneGeometry(90,90),{textureWidth:1024,textureHeight:576,color:0x3a3f48});
floor.rotation.x=-Math.PI/2; sc.add(floor);
const haze=new THREE.Mesh(new THREE.PlaneGeometry(90,90),new THREE.MeshBasicMaterial({color:0x040507,transparent:true,opacity:0.55,fog:true}));
haze.rotation.x=-Math.PI/2; haze.position.y=0.005; sc.add(haze);

const panels=[];
const slots=[[-8.5,2.2,-9,3.0,1.8],[-5.4,1.4,-11,2.4,1.5],[-5.6,3.4,-11.5,2.2,1.3],[-2.6,2.4,-13,3.2,2.0],[0.8,1.3,-12.5,2.6,1.6],[0.6,3.4,-13,2.4,1.5],
  [3.8,2.4,-12,2.8,1.75],[6.8,1.5,-10.5,2.4,1.5],[7.0,3.5,-11,2.6,1.6],[9.8,2.4,-9,2.6,1.9],[-11.5,2.6,-8,2.2,2.6],[-3.2,0.9,-8.5,1.6,1.0],
  [3.2,4.7,-15,3.2,1.6],[-6.8,4.9,-15,3.0,1.4],[11.5,1.2,-13,2.0,1.3],[-1.0,4.9,-16,2.6,1.3]];
slots.forEach(([x,y,z,w,h],i)=>{
  const grp=new THREE.Group(); grp.position.set(x,y,z); grp.rotation.y=-Math.atan2(x,14)*0.55;
  const bez=new THREE.Mesh(new THREE.BoxGeometry(w+0.12,h+0.12,0.08),new THREE.MeshStandardMaterial({color:0x07080b,metalness:0.6,roughness:0.5}));
  const scr=new THREE.Mesh(new THREE.PlaneGeometry(w,h),new THREE.MeshBasicMaterial({map:TEX[i%4],color:0x000000}));
  scr.position.z=0.045; grp.add(bez); grp.add(scr);
  let edge=null;
  if(i===6||i===9||i===8){ edge=new THREE.LineSegments(new THREE.EdgesGeometry(new THREE.PlaneGeometry(w+0.14,h+0.14)),new THREE.LineBasicMaterial({color:0x000000})); edge.position.z=0.05; grp.add(edge); }
  sc.add(grp); panels.push({scr,edge,on:0.25+i*0.085,lvl:0.75+rnd()*0.45,ph:rnd()*6.28});
});
sc.add(new THREE.AmbientLight(0x334466,0.5));
const key=new THREE.PointLight(0x4d8dff,30,22); key.position.set(4,3,-4); sc.add(key);

// capex bars ride with the camera so they sit still on screen while the room drifts
const B=window.__bars;
const barG=new THREE.Group(); barG.position.set(0,0,-8); cam.add(barG);
const barDefs=[[-3.4,1.25,0x6f7c94,0.0,false,B.b1],[-2.2,2.25,0x2a5fe0,0.7,false,B.b2],[-1.0,3.4,0x4d8dff,0.5,true,B.b3]];
const bars=barDefs.map(([x,h,col,emi,ghost,t0])=>{
  const g=new THREE.BoxGeometry(0.62,1,0.62); g.translate(0,0.5,0);
  const m=ghost?new THREE.MeshPhysicalMaterial({color:0x9cc0ff,metalness:0,roughness:0.05,transmission:0,transparent:true,opacity:0.16,envMap:ENV,envMapIntensity:1.6,clearcoat:1,depthWrite:false})
               :new THREE.MeshPhysicalMaterial({color:col,emissive:col,emissiveIntensity:emi*0.35,metalness:0.7,roughness:0.22,clearcoat:1,clearcoatRoughness:0.1,envMap:ENV,envMapIntensity:0.7,transparent:true});
  const mesh=new THREE.Mesh(g,m); mesh.position.set(x,-1.6,0); mesh.rotation.y=0.5; mesh.rotation.x=0.12; barG.add(mesh);
  const e=new THREE.LineSegments(new THREE.EdgesGeometry(g),new THREE.LineBasicMaterial({color:ghost?0x7fb0ff:0xcfe0ff,transparent:true}));
  mesh.add(e);
  const cap=new THREE.Mesh(new THREE.PlaneGeometry(0.62,0.62),new THREE.MeshBasicMaterial({color:ghost?0x7fb0ff:0xdfeaff,transparent:true,opacity:ghost?0.25:0.6}));
  cap.rotation.x=-Math.PI/2; cap.position.y=1.001; mesh.add(cap);
  return {mesh,e,h,t0,cap};
});
const bl=new THREE.PointLight(0x4d8dff,0,8); bl.position.set(-2,1,1); barG.add(bl);
// 3D chip for 「机房和芯片」, fixed on screen like the bars
const CHP=window.__chip;
const chipG=new THREE.Group(); chipG.position.set(-0.3,0.35,-8); cam.add(chipG);
const dieTex=(()=>{const c=document.createElement('canvas');c.width=c.height=512;const g=c.getContext('2d');g.fillStyle='#081024';g.fillRect(0,0,512,512);
  for(let i=0;i<16;i++)for(let j=0;j<16;j++){const v=0.25+((i*7+j*13)%10)/14; g.fillStyle='rgba(77,141,255,'+v.toFixed(2)+')'; g.fillRect(14+i*31,14+j*31,25,25);}
  g.strokeStyle='rgba(200,220,255,.9)'; g.lineWidth=4; g.strokeRect(6,6,500,500); const t=new THREE.CanvasTexture(c); t.colorSpace=THREE.SRGBColorSpace; return t;})();
const pkg=new THREE.Mesh(new THREE.BoxGeometry(1.7,0.12,1.7),new THREE.MeshPhysicalMaterial({color:0x10141c,metalness:0.6,roughness:0.3,clearcoat:1,envMap:ENV,envMapIntensity:1.2}));
const lid=new THREE.Mesh(new THREE.BoxGeometry(1.0,0.06,1.0),new THREE.MeshPhysicalMaterial({color:0xb8c2d0,metalness:1,roughness:0.22,envMap:ENV,envMapIntensity:1.8}));
lid.position.y=0.09;
const die=new THREE.Mesh(new THREE.PlaneGeometry(0.72,0.72),new THREE.MeshBasicMaterial({map:dieTex,color:0x000000}));
die.rotation.x=-Math.PI/2; die.position.y=0.121;
chipG.add(pkg); chipG.add(lid); chipG.add(die);
const pinM=new THREE.MeshPhysicalMaterial({color:0xd9b46a,metalness:1,roughness:0.25,envMap:ENV,envMapIntensity:1.6});
for(let k=0;k<4;k++) for(let i=0;i<12;i++){ const pin=new THREE.Mesh(new THREE.BoxGeometry(0.05,0.03,0.16),pinM); const o=-0.66+i*0.12;
  if(k===0) pin.position.set(o,-0.02,0.92); if(k===1) pin.position.set(o,-0.02,-0.92); if(k===2){pin.rotation.y=Math.PI/2; pin.position.set(0.92,-0.02,o);} if(k===3){pin.rotation.y=Math.PI/2; pin.position.set(-0.92,-0.02,o);} chipG.add(pin); }
const traces=[]; for(let i=0;i<10;i++){ const len=1.2+((i*37)%7)/6; const tr=new THREE.Mesh(new THREE.BoxGeometry(len,0.01,0.025),new THREE.MeshBasicMaterial({color:0x4d8dff,transparent:true,opacity:0}));
  const side=i%2?1:-1; tr.position.set(side*(0.9+len/2),-0.05,-0.7+i*0.16); chipG.add(tr); traces.push(tr); }
const chipL=new THREE.PointLight(0x4d8dff,0,6); chipL.position.set(0,0.8,0.6); chipG.add(chipL);
lid.visible=false;
// particles rising from the bars
const PN=360, pp=new Float32Array(PN*3), pb=[]; for(let i=0;i<PN;i++) pb.push([rnd(),rnd(),rnd(),rnd()]);
const pgB=new THREE.BufferGeometry(); pgB.setAttribute('position',new THREE.BufferAttribute(pp,3));
const dotT=(()=>{const c=document.createElement('canvas');c.width=c.height=32;const g=c.getContext('2d');const gr=g.createRadialGradient(16,16,0,16,16,16);gr.addColorStop(0,'rgba(255,255,255,1)');gr.addColorStop(1,'rgba(255,255,255,0)');g.fillStyle=gr;g.fillRect(0,0,32,32);return new THREE.CanvasTexture(c);})();
const parts=new THREE.Points(pgB,new THREE.PointsMaterial({size:0.06,map:dotT,transparent:true,opacity:0,color:0x8fb8ff,depthWrite:false,blending:THREE.AdditiveBlending}));
barG.add(parts);

const N=420, pos=new Float32Array(N*3), base=[];
for(let i=0;i<N;i++){ base.push([(rnd()-.5)*22,rnd()*6,-2-rnd()*16,rnd()*6.28]); }
const pg=new THREE.BufferGeometry(); pg.setAttribute('position',new THREE.BufferAttribute(pos,3));
const dust=new THREE.Points(pg,new THREE.PointsMaterial({size:0.05,map:dotT,transparent:true,opacity:0.55,color:0xaabbdd,depthWrite:false}));
sc.add(dust);

cam.layers.enable(1); [barG,chipG].forEach(g=>g.traverse(o=>o.layers.set(1)));
// ---- full-frame 3D set pieces: video wall (6万人), datacenter fly-through, logo galaxy (不是个例), flip wall (被算力换掉) ----
const HR=window.__hero;
const sm=x=>{x=clamp(x);return x*x*(3-2*x);};
function atlasTex(id){ const img=document.getElementById(id); const t=new THREE.Texture(img); t.colorSpace=THREE.SRGBColorSpace; t.anisotropy=4;
  const ready=()=>{t.needsUpdate=true;}; if(img.complete) ready(); else img.addEventListener('load',ready); return t; }
const WALL_TEX=atlasTex('atlasWall'), LOGO_TEX=atlasTex('atlasLogo');
const VID=(()=>{ const v=document.getElementById('host'); const t=new THREE.Texture(v); t.colorSpace=THREE.SRGBColorSpace; t.minFilter=THREE.LinearFilter; return t; })();
// one instanced tile mesh: per-instance atlas cell, brightness and highlight
function tileMesh(n,w,h,tex,litColor){
  const g=new THREE.PlaneGeometry(w,h);
  const cell=new Float32Array(n*2), tint=new Float32Array(n), lit=new Float32Array(n);
  g.setAttribute('cell',new THREE.InstancedBufferAttribute(cell,2)); g.setAttribute('tint',new THREE.InstancedBufferAttribute(tint,1)); g.setAttribute('lit',new THREE.InstancedBufferAttribute(lit,1));
  const m=new THREE.ShaderMaterial({transparent:true,depthWrite:false,side:THREE.DoubleSide,uniforms:{map:{value:tex},litColor:{value:new THREE.Color(litColor)},fade:{value:1}},
    vertexShader:`attribute vec2 cell; attribute float tint; attribute float lit; varying vec2 vUv; varying vec2 vLoc; varying float vTint; varying float vLit;
      void main(){ vLoc=uv; vUv=(vec2(uv.x,1.0-uv.y)+cell)/8.0; vUv.y=1.0-vUv.y; vTint=tint; vLit=lit; gl_Position=projectionMatrix*modelViewMatrix*instanceMatrix*vec4(position,1.0); }`,
    fragmentShader:`uniform sampler2D map; uniform vec3 litColor; uniform float fade; varying vec2 vUv; varying vec2 vLoc; varying float vTint; varying float vLit;
      void main(){ vec2 uv2=vUv; if(!gl_FrontFacing){ vec2 lc=vec2(1.0-vLoc.x,vLoc.y); uv2=(vec2(lc.x,1.0-lc.y)+vec2(7.0,7.0))/8.0; uv2.y=1.0-uv2.y; } vec4 c=texture2D(map,uv2); float e=min(min(vLoc.x,1.0-vLoc.x)*1.78,min(vLoc.y,1.0-vLoc.y));
        float edge=smoothstep(0.045,0.0,e); vec3 col=c.rgb*vTint + litColor*edge*vLit*2.2 + litColor*vLit*0.18;
        gl_FragColor=vec4(col, c.a*fade*step(0.001,vTint+vLit)); }`});
  const mesh=new THREE.InstancedMesh(g,m,n); mesh.frustumCulled=false;
  return {mesh,cell,tint,lit,g,m};
}
const dummy=new THREE.Object3D();

// 1) wall of 6万人: the news page pulls back into one tile of a wall that keeps growing
const WC=61, WR=35, WN=WC*WR, TW=1.6, TH=0.9, GAP=0.1;
const wall=tileMesh(WN,TW,TH,WALL_TEX,0xffc04d);
const wallG=new THREE.Group(); cam.add(wallG); wallG.add(wall.mesh);
const wallVid=new THREE.Mesh(new THREE.PlaneGeometry(TW,TH),new THREE.MeshBasicMaterial({map:VID,transparent:true}));
wallG.add(wallVid);
const halo=new THREE.Mesh(new THREE.PlaneGeometry(TW*1.08,TH*1.12),new THREE.MeshBasicMaterial({color:0x000000})); wallG.add(halo); halo.visible=false;
let wr=7;
const wcell=[]; for(let i=0;i<WN;i++){ wr=(wr*1664525+1013904223)>>>0; const k=1+(wr%62); wcell.push(k); wall.cell[i*2]=k%8; wall.cell[i*2+1]=Math.floor(k/8); }
wall.cell[0]=0; wall.cell[1]=0; // centre = the news page
wall.g.attributes.cell.needsUpdate=true;
const wpos=[]; for(let r=0;r<WR;r++) for(let c=0;c<WC;c++){ const x=(c-(WC-1)/2)*(TW+GAP), y=((WR-1)/2-r)*(TH+GAP); wpos.push([x,y,Math.hypot(x/1.78,y)]); }
// put the centre tile first so index 0 is the news page
{ const mid=Math.floor(WR/2)*WC+Math.floor(WC/2); [wpos[0],wpos[mid]]=[wpos[mid],wpos[0]]; }
// the presenter's live tile sits a little left of centre
const VIDX=3;

function wallUpdate(t){
  // hero A: 6万人 wall
  const A0=HR.wallOn, A1=HR.wallOff;
  // hero D: flip wall (re-uses the same mesh, nearer, smaller)
  const D0=HR.flipOn, D1=HR.flipOff;
  let mode=0; if(t>A0-0.05 && t<A1+0.6) mode=1; else if(t>D0-0.05 && t<D1+0.6) mode=2;
  wallG.visible=mode>0; if(!mode) return 0;
  if(mode===1){
    halo.visible=false; wallVid.visible=false;
    const p=sm((t-A0)/2.8), z=-(3.1+Math.pow(p,2.2)*56);
    wallG.position.set(0,0,z); wallG.rotation.set(-0.05*p,0.08*p,0);
    const R=0.6+Math.pow(p,1.6)*40, q=clamp((t-HR.quarter+0.1)/0.5);
    const leftEdge=-Math.abs(z)*0.5435;
    for(let i=0;i<WN;i++){ const cc=i===0?0:wcell[i]; wall.cell[i*2]=cc%8; wall.cell[i*2+1]=Math.floor(cc/8); } wall.g.attributes.cell.needsUpdate=true;
    for(let i=0;i<WN;i++){ const [x,y,d]=wpos[i]; const s=i===0?1:sm((R-d)/1.4);
      dummy.position.set(x,y,0); dummy.scale.setScalar(Math.max(0.0001,s)); dummy.rotation.set(0,0,0); dummy.updateMatrix(); wall.mesh.setMatrixAt(i,dummy.matrix);
      const inQ = x < leftEdge*0.5; // left quarter of the visible width
      wall.tint[i]=s<0.01?0:(1-q)*0.78+q*(inQ?1.0:0.14); wall.lit[i]=q*(inQ?1:0); }
    const [vx,vy]=wpos[VIDX]; wallVid.position.set(vx,vy,0.001); wallVid.scale.setScalar(sm((R-wpos[VIDX][2])/1.4)+0.0001); wallVid.material.opacity=1-q*0.75;
    wall.m.uniforms.fade.value=1-clamp((t-A1)/0.5); wallVid.material.opacity*=wall.m.uniforms.fade.value;
  } else {
    // 15x9 wall at mid distance; tiles flip into chips, only the presenter's tile stays
    wallG.position.set(0,0,-11.5); wallG.rotation.set(0,0,0);
    const fl=HR.replaced;
    for(let i=0;i<WN;i++){ const [x,y,d]=wpos[i]; const inside=Math.abs(x)<12.5 && Math.abs(y)<7.2;
      const k=((i*37)%97)/97, f=clamp((t-fl-k*0.9)/0.35), ang=f*Math.PI;
      dummy.position.set(x,y,0); dummy.rotation.set(0,ang,0); dummy.scale.setScalar(inside? sm((t-D0)/0.6+ (1-d/14)) : 0.0001); dummy.updateMatrix(); wall.mesh.setMatrixAt(i,dummy.matrix);
      const chip = false; const cc= (i===0?wcell[5]:wcell[i]);
      wall.cell[i*2]=cc%8; wall.cell[i*2+1]=Math.floor(cc/8);
      wall.tint[i]=inside?(chip?1.0:0.85):0; wall.lit[i]=chip?0.0:0; }
    wall.g.attributes.cell.needsUpdate=true;
    const glow=clamp((t-fl-0.9)/0.5);
    wallVid.visible=false; halo.visible=false; halo.position.set(0,0,0.28); halo.scale.setScalar(1.3+glow*0.5); halo.material.color.setRGB(1.6*glow+0.3,1.2*glow+0.25,0.4*glow+0.1);
    dummy.position.set(0,0,0); dummy.scale.setScalar(0.0001); dummy.updateMatrix(); wall.mesh.setMatrixAt(0,dummy.matrix);
    wall.m.uniforms.fade.value=1-clamp((t-D1)/0.5);
  }
  wall.mesh.instanceMatrix.needsUpdate=true; wall.g.attributes.tint.needsUpdate=true; wall.g.attributes.lit.needsUpdate=true;
  VID.needsUpdate=true;
  return mode;
}

// 2) datacenter corridor: racks stream past on both sides, LEDs bloom
const rackTex=(()=>{const c=document.createElement('canvas');c.width=256;c.height=512;const g=c.getContext('2d');g.fillStyle='#0b0e14';g.fillRect(0,0,256,512);
  for(let u=0;u<24;u++){ const y=12+u*20; g.fillStyle='#151a24'; g.fillRect(14,y,228,16); for(let k=0;k<6;k++){ const on=((u*7+k*3)%5)!==0; g.fillStyle=on?(k%3?'#6fa8ff':'#7dffb0'):'#1d2433'; g.fillRect(24+k*10,y+5,5,5);} g.fillStyle='#232a38'; g.fillRect(120,y+4,110,8); }
  const t=new THREE.CanvasTexture(c); t.colorSpace=THREE.SRGBColorSpace; return t;})();
const dcG=new THREE.Group(); cam.add(dcG);
const rackM=[new THREE.MeshBasicMaterial({color:0x0a0c10}),new THREE.MeshBasicMaterial({color:0x0a0c10}),new THREE.MeshBasicMaterial({color:0x0a0c10}),new THREE.MeshBasicMaterial({color:0x0a0c10}),new THREE.MeshBasicMaterial({map:rackTex}),new THREE.MeshBasicMaterial({color:0x0a0c10})];
const racks=[]; for(let s=-1;s<=1;s+=2) for(let k=0;k<28;k++){ const m=new THREE.Mesh(new THREE.BoxGeometry(0.95,2.6,0.95),rackM); m.rotation.y=s>0?-Math.PI/2:Math.PI/2; dcG.add(m); racks.push({m,s,k}); }
const strips=[]; for(let k=0;k<14;k++){ const st=new THREE.Mesh(new THREE.BoxGeometry(0.08,0.03,1.6),new THREE.MeshBasicMaterial({color:0xbfd6ff})); dcG.add(st); strips.push({st,k}); }
const dcFloor=new THREE.Mesh(new THREE.PlaneGeometry(6,80),new THREE.MeshBasicMaterial({color:0x07090d})); dcFloor.rotation.x=-Math.PI/2; dcFloor.position.set(0,-1.35,-30); dcG.add(dcFloor);
function dcUpdate(t){
  const on=t>HR.dcOn-0.05 && t<HR.dcOff+0.6; dcG.visible=on; if(!on) return false;
  const tt=t-HR.dcOn, fade=clamp(tt/0.5)*(1-clamp((t-HR.dcOff)/0.6)), sp=2.6;
  racks.forEach(r=>{ const z=-(((r.k*1.0 - tt*sp)%28+28)%28)-1.2; r.m.position.set(r.s*1.45,-0.05,z); r.m.scale.setScalar(fade>0.01?1:0.0001); });
  strips.forEach(s=>{ const z=-(((s.k*2.0 - tt*sp)%28+28)%28)-1.2; s.st.position.set(0,1.35,z); });
  rackM[4].color.setScalar(0.4+1.6*fade); strips.forEach(s=>s.st.material.color.setRGB(0.75*fade,0.84*fade,1.0*fade));
  dcG.rotation.z=Math.sin(tt*0.6)*0.015;
  return true;
}

// 3) logo galaxy: from one Microsoft card out to dozens of companies
const LN=110;
const gal=tileMesh(LN,1.6,0.9,LOGO_TEX,0xff3b30);
const galG=new THREE.Group(); cam.add(galG); galG.add(gal.mesh);
const gpos=[]; { let s=3; const r=()=>{s=(s*1664525+1013904223)>>>0; return s/4294967296;};
  gpos.push([0,0,0]); for(let i=1;i<LN;i++){ const a=i*2.399, rad=1.5+Math.sqrt(i)*1.05; gpos.push([Math.cos(a)*rad*1.6, Math.sin(a)*rad*0.85, -r()*4]); }
  for(let i=0;i<LN;i++){ const c=i%64; gal.cell[i*2]=c%8; gal.cell[i*2+1]=Math.floor(c/8); } gal.g.attributes.cell.needsUpdate=true; }
function galUpdate(t){
  const on=t>HR.galOn-0.05 && t<HR.galOff+0.6; galG.visible=on; if(!on) return false;
  const p=sm((t-HR.galOn)/3.0), fade=1-clamp((t-HR.galOff)/0.5);
  galG.position.set(0,0,-(1.7+p*12.5)); galG.rotation.set(0.12*p, Math.sin((t-HR.galOn)*0.18)*0.35, 0);
  const red=clamp((t-HR.firms+0.3)/2.0), dark=clamp((t-HR.hidden)/0.8);
  for(let i=0;i<LN;i++){ const [x,y,z]=gpos[i]; const d=Math.hypot(x,y); const s=i===0?1:sm(p*14-d*0.55);
    dummy.position.set(x,y,z); dummy.rotation.set(0,0,0); dummy.scale.setScalar(Math.max(0.0001,s)); dummy.updateMatrix(); gal.mesh.setMatrixAt(i,dummy.matrix);
    const k=((i*53)%101)/101; const isRed = i>0 && k<red; const hid = i>0 && ((i*29)%10)<8;
    gal.lit[i]=isRed?1:0; gal.tint[i]=(s<0.01?0:0.82)*(hid?(1-dark*0.85):1); }
  gal.mesh.instanceMatrix.needsUpdate=true; gal.g.attributes.tint.needsUpdate=true; gal.g.attributes.lit.needsUpdate=true; gal.m.uniforms.fade.value=fade;
  return true;
}
[wallG,dcG,galG].forEach(g=>g.traverse(o=>o.layers.set(1)));
function heroesAt(t){
  const a=wallUpdate(t), b=dcUpdate(t), c=galUpdate(t);
  return (a||b||c)?1:0;
}

const comp=new EffectComposer(r); comp.setPixelRatio(1); comp.setSize(1920,1080);
comp.addPass(new RenderPass(sc,cam));
const bokeh=new BokehPass(sc,cam,{focus:8.0,aperture:0.0012,maxblur:0.0035}); comp.addPass(bokeh);
const bloom=new UnrealBloomPass(new THREE.Vector2(1920,1080),0.85,0.55,0.22); comp.addPass(bloom);
comp.addPass(new OutputPass());

const CH=window.__chapters||[0];
const camX=[0.6,-0.4,0.9,-0.6,0.5,-0.3,0.8,-0.5,0.4,0.0];
function renderAt(t){
  const HERO=heroesAt(t); bokeh.enabled=!HERO; floor.visible=!HERO; haze.visible=!HERO; panels.forEach(p=>{p.scr.parent.visible=!HERO;}); dust.visible=!HERO; bloom.strength=HERO?0.35:0.85; bloom.threshold=HERO?0.72:0.22;
  const k=eo(t/2.6);
  let cx=camX[0], target=0;
  for(let i=0;i<CH.length;i++){ if(t>=CH[i]) target=i; }
  if(target>0){ const p=eio((t-CH[target])/1.6); cx=camX[target-1]+(camX[target]-camX[target-1])*p; }
  cam.position.set(cx+Math.sin(t*0.05)*0.35, 1.75+(1-k)*1.1+Math.sin(t*0.04)*0.08, 9.2+(1-k)*7.5);
  cam.lookAt(cx*0.4, 1.9-(1-k)*0.4, -10);
  let pulse=0; for(const c of CH){ const d=t-c; if(d>=0&&d<0.9) pulse=Math.max(pulse,Math.sin(d/0.9*Math.PI)*0.35); }
  const barsOn=t>B.on-0.5 && t<B.off+0.8; const fadeOut=1-clamp((t-B.off)/0.5);
  panels.forEach((p,i)=>{
    const d=t-p.on; let b=0;
    if(d>0){ b=p.lvl*(d<0.32?(0.5+0.5*Math.sin(d*90+i)):1)*eo(d/0.25); b*=1+0.12*Math.sin(t*0.6+p.ph)+pulse; }
    if(barsOn) b*=1-0.5*clamp((t-B.on)/0.6)*fadeOut;
    if(HERO) b*=0.12;
    p.scr.material.color.setScalar(b);
    if(p.edge){ p.edge.material.color.copy(ACC).multiplyScalar(d>0?(0.9+pulse*1.5)*eo(d/0.3):0); }
  });
  // chip
  { const on=t>CHP.on-0.1 && t<CHP.off+0.6, a=eo((t-CHP.on)/1.0), out=1-clamp((t-CHP.off)/0.5);
    chipG.visible=on; const sc2=(0.6+0.4*ebk((t-CHP.on)/1.0))*out;
    chipG.scale.setScalar(Math.max(0.001,sc2)); chipG.position.y=0.35-(1-a)*1.2+Math.sin(t*1.1)*0.05;
    chipG.rotation.set(0.62+Math.sin(t*0.4)*0.04, -0.5+(t-CHP.on)*0.12, 0);
    const hot=clamp((t-CHP.hot)/0.6); die.material.color.setScalar(0.35+1.2*hot+0.15*Math.sin(t*3));
    traces.forEach((tr,i)=>{ tr.material.opacity=clamp((t-CHP.hot-i*0.07)/0.25)*0.95*out; });
    chipL.intensity=on?(1.5+6*hot)*out:0; }
  // bars
  bars.forEach((b,i)=>{
    const g=ebk((t-b.t0)/1.0); const s=Math.max(0.001,b.h*g);
    b.mesh.scale.set(1,s,1); b.mesh.visible=barsOn && t>b.t0 && fadeOut>0.01;
    b.mesh.material.opacity=i===2?0.16*fadeOut:fadeOut; b.e.material.opacity=fadeOut; b.cap.material.opacity=(i===2?0.25:0.6)*fadeOut;
    b.mesh.rotation.y=0.5+Math.sin(t*0.3)*0.05;
  });
  bl.intensity=barsOn?1.2*fadeOut*clamp((t-B.b2)/0.8):0;
  parts.material.opacity=barsOn?0.85*fadeOut*clamp((t-B.b1)/0.6):0;
  for(let i=0;i<PN;i++){ const [a,b2,c,d]=pb[i]; const bi=i%3; const def=barDefs[bi]; const h=bars[bi].mesh.scale.y;
    const y=((b2*3+t*(0.35+d*0.4))%3.2); pp[i*3]=def[0]+(a-0.5)*1.1; pp[i*3+1]=-1.6+Math.min(h,0.001+h)*0.2+y*(0.4+h*0.25); pp[i*3+2]=(c-0.5)*1.1; }
  pgB.attributes.position.needsUpdate=true;
  for(let i=0;i<N;i++){ const [x,y,z,ph]=base[i]; pos[i*3]=x+Math.sin(t*0.13+ph)*0.4; pos[i*3+1]=(y+t*0.05+ph)%6; pos[i*3+2]=z+Math.cos(t*0.1+ph)*0.3; }
  pg.attributes.position.needsUpdate=true;
  comp.render();
}
window.addEventListener('hf-seek',(e)=>renderAt(e.detail.time));
renderAt(window.__hfThreeTime||0);
</script>
</body>
</html>
