<!doctype html>
<html lang="zh">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=1920, height=1080" />
<title>P 等于 NP 吗 · 柳爷不迷糊</title>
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
.scene { position:absolute; inset:0; z-index:5; opacity:0; }
.ttl { position:absolute; font-weight:900; color:var(--ink); white-space:nowrap; letter-spacing:2px; }
.sub2 { position:absolute; font-weight:700; color:var(--dim); white-space:nowrap; font-size:34px; }
.gold { color:#FFC04D; text-shadow:0 0 30px rgba(255,192,77,.5); }
.ok { color:#3DDC97; text-shadow:0 0 30px rgba(61,220,151,.5); }
/* prize cards */
#cards { position:absolute; left:60px; top:300px; width:1110px; height:300px; display:flex; gap:12px; perspective:1400px; }
.pc { position:relative; width:148px; height:230px; flex:none; transform-style:preserve-3d; }
.pc .in { position:absolute; inset:0; border-radius:14px; background:linear-gradient(160deg,#1A2236,#0A0E18); border:1.5px solid rgba(var(--acc-rgb),.55);
  box-shadow:0 0 30px rgba(var(--acc-rgb),.25), 0 30px 60px rgba(0,0,0,.6); display:flex; flex-direction:column; align-items:center; justify-content:center; text-align:center; }
.pc b { font-weight:900; font-size:28px; color:var(--ink); line-height:1.25; padding:0 8px; }
.pc span { font-family:"GeistMono"; font-size:12px; letter-spacing:1px; color:var(--mute); margin-top:8px; }
.pc .pz { position:absolute; top:-30px; left:50%; transform:translateX(-50%); padding:4px 10px; border-radius:99px; background:#2A1F08; border:1.5px solid #FFC04D; font-family:"Geist"; font-weight:800; font-size:19px; color:#FFC04D; white-space:nowrap; box-shadow:0 0 16px rgba(255,192,77,.5); opacity:0; }
.pc .okst { position:absolute; left:10px; bottom:18px; padding:2px 10px; border:4px solid #3DDC97; border-radius:10px; color:#3DDC97; font-weight:900; font-size:24px; transform:rotate(-10deg); opacity:0; white-space:nowrap; box-shadow:0 0 20px rgba(61,220,151,.45); }
.pc .qm { position:absolute; right:-16px; top:-30px; font-family:"Geist"; font-weight:800; font-size:70px; color:var(--acc); text-shadow:0 0 24px rgba(var(--acc-rgb),.8); opacity:0; }
.ico { position:absolute; width:190px; height:190px; border-radius:50%; background:radial-gradient(circle,#16203A,#0A0E18 70%); border:2px solid rgba(var(--acc-rgb),.6);
  box-shadow:0 0 40px rgba(var(--acc-rgb),.35); display:flex; flex-direction:column; align-items:center; justify-content:center; opacity:0; }
.ico svg { width:84px; height:84px; }
.ico b { font-weight:900; font-size:30px; color:var(--ink); margin-top:6px; }
/* question cards */
.qcard { position:absolute; left:110px; width:1180px; height:200px; display:flex; align-items:center; gap:40px; padding:0 50px; box-sizing:border-box; }
.qcard i { font-style:normal; font-family:"Geist"; font-weight:800; font-size:110px; color:var(--acc); text-shadow:0 0 30px rgba(var(--acc-rgb),.7); }
.qcard b { font-weight:900; font-size:72px; color:var(--ink); white-space:nowrap; }
/* dinner */
#dinner { position:absolute; left:80px; top:180px; width:960px; height:760px; }
.tablet { position:absolute; left:120px; top:520px; width:720px; height:26px; border-radius:13px; background:linear-gradient(#E9D7B8,#B89B6E); box-shadow:0 0 40px rgba(255,200,120,.35); }
.tleg { position:absolute; top:540px; width:16px; height:200px; background:#8C7350; }
.guy { position:absolute; top:250px; width:220px; height:300px; }
.bub { position:absolute; padding:22px 34px; border-radius:30px; background:#F6F3EC; color:#151515; font-weight:900; font-size:48px; white-space:nowrap; box-shadow:0 16px 40px rgba(0,0,0,.5); opacity:0; }
.bub::after { content:""; position:absolute; bottom:-22px; width:0; height:0; border:14px solid transparent; border-top:18px solid #F6F3EC; }
.spark { position:absolute; font-size:60px; opacity:0; color:#FFC04D; text-shadow:0 0 20px rgba(255,192,77,.8); font-weight:900; }
/* lock */
#lockW { position:absolute; left:150px; top:200px; width:520px; height:700px; }
#shk { position:absolute; left:110px; top:40px; width:300px; height:300px; box-sizing:border-box; border:46px solid #C9D3E6; border-bottom:none; border-radius:150px 150px 0 0; transform-origin:85% 100%;
  box-shadow:inset 0 0 20px rgba(0,0,0,.4), 0 0 30px rgba(var(--acc-rgb),.25); }
#body { position:absolute; left:20px; top:300px; width:480px; height:360px; border-radius:40px; background:linear-gradient(160deg,#2A3550,#0D1220); border:3px solid rgba(var(--acc-rgb),.7);
  box-shadow:0 0 60px rgba(var(--acc-rgb),.35), 0 40px 80px rgba(0,0,0,.6); }
#digits { position:absolute; left:50px; top:110px; display:flex; gap:16px; }
#digits b { width:84px; height:130px; border-radius:14px; background:#05070C; border:2px solid #3A4A70; display:flex; align-items:center; justify-content:center;
  font-family:"GeistMono"; font-weight:700; font-size:84px; color:#DDE6FF; box-shadow:inset 0 10px 20px rgba(0,0,0,.8); }
#lockGlow { position:absolute; inset:-60px; border-radius:80px; background:radial-gradient(closest-side, rgba(61,220,151,.45), rgba(61,220,151,0)); opacity:0; }
#slipN { position:absolute; left:-30px; top:60px; padding:18px 30px; background:#F6F3EC; color:#151515; border-radius:10px; font-family:"GeistMono"; font-weight:700; font-size:64px; letter-spacing:10px; transform:rotate(-8deg); box-shadow:0 20px 40px rgba(0,0,0,.5); opacity:0; }
.tag { position:absolute; display:flex; align-items:center; gap:22px; padding:22px 36px; border-radius:22px; font-weight:900; font-size:56px; white-space:nowrap; opacity:0; }
.tag.g { background:rgba(61,220,151,.1); border:2.5px solid #3DDC97; color:#EFFFF7; box-shadow:0 0 40px rgba(61,220,151,.35); }
.tag.r { background:rgba(var(--warn-rgb),.1); border:2.5px solid var(--warn); color:#FFF1EE; box-shadow:0 0 40px rgba(var(--warn-rgb),.35); }
.tag em { font-style:normal; font-family:"Geist"; font-weight:800; }
#tries { position:absolute; left:760px; top:200px; width:720px; display:grid; grid-template-columns:repeat(8,82px); gap:10px; }
#tries i { font-style:normal; height:48px; border-radius:8px; background:#121826; border:1.5px solid rgba(var(--warn-rgb),.55); color:#FF9A8C; font-family:"GeistMono"; font-size:22px; display:flex; align-items:center; justify-content:center; opacity:0; }
#triesN { position:absolute; left:760px; top:120px; font-family:"GeistMono"; font-size:34px; color:var(--dim); opacity:0; white-space:nowrap; }
#triesN b { color:#FF9A8C; font-size:44px; }
#clock { position:absolute; width:150px; height:150px; border-radius:50%; border:6px solid var(--warn); box-shadow:0 0 30px rgba(var(--warn-rgb),.5); }
#hand { position:absolute; left:69px; top:18px; width:6px; height:58px; background:#fff; border-radius:3px; transform-origin:50% 100%; }
/* P / NP */
.pn { position:absolute; top:190px; width:500px; height:660px; padding:44px; box-sizing:border-box; text-align:center; }
.pn .L { font-family:"Geist"; font-weight:800; font-size:210px; line-height:1; color:var(--ink); }
.pn .L.a { color:var(--acc); text-shadow:0 0 50px rgba(var(--acc-rgb),.7); }
.pn svg { width:200px; height:200px; margin:20px auto 10px; display:block; }
.pn .t1 { font-weight:900; font-size:52px; color:var(--ink); white-space:nowrap; }
.pn .t2 { font-weight:700; font-size:36px; color:var(--dim); margin-top:14px; white-space:nowrap; }
/* venn, chart, keys, dominoes */
svg.big { position:absolute; left:0; top:0; width:1920px; height:1080px; overflow:visible; }
.vl { position:absolute; font-weight:900; white-space:nowrap; }
.opt { position:absolute; left:1080px; width:470px; padding:26px 30px; box-sizing:border-box; opacity:0; }
.opt b { display:block; font-family:"Geist"; font-weight:800; font-size:48px; color:var(--ink); }
.opt span { display:block; font-weight:700; font-size:30px; color:var(--dim); margin-top:8px; white-space:nowrap; }
.dom { position:absolute; width:150px; height:400px; border-radius:16px; transform-origin:50% 100%; display:flex; align-items:center; justify-content:center; box-sizing:border-box; }
.dom b { font-family:"Geist"; font-weight:800; font-size:52px; color:#fff; writing-mode:vertical-rl; letter-spacing:6px; white-space:nowrap; }
#domA { background:linear-gradient(160deg,#4D8DFF,#1D3F9A); box-shadow:0 0 50px rgba(var(--acc-rgb),.6); }
#domB { background:linear-gradient(160deg,#3A4256,#161B26); border:3px solid #8EA6D8; box-shadow:0 0 30px rgba(142,166,216,.35); }
.floor { position:absolute; height:4px; background:linear-gradient(90deg,rgba(142,166,216,0),rgba(142,166,216,.7),rgba(142,166,216,0)); }
.mlock { position:absolute; width:200px; height:250px; }
.mlock .sh { position:absolute; left:45px; top:0; width:110px; height:110px; box-sizing:border-box; border:20px solid #C9D3E6; border-bottom:none; border-radius:55px 55px 0 0; }
.mlock .bd { position:absolute; left:0; top:100px; width:200px; height:150px; border-radius:22px; background:linear-gradient(160deg,#2A3550,#0D1220); border:2px solid rgba(var(--acc-rgb),.7); display:flex; align-items:center; justify-content:center; font-weight:900; font-size:40px; color:var(--ink); }
.mlock .ev { position:absolute; left:-10px; top:200px; padding:6px 14px; border-radius:8px; background:#FFC04D; color:#2A1F08; font-weight:900; font-size:30px; transform:rotate(-6deg); white-space:nowrap; opacity:0; }
.rc { position:absolute; top:330px; width:400px; height:420px; padding:40px 30px; box-sizing:border-box; text-align:center; opacity:0; }
.rc .L { font-family:"Geist"; font-weight:800; font-size:130px; line-height:1; color:var(--acc); text-shadow:0 0 40px rgba(var(--acc-rgb),.6); }
.rc .t1 { font-weight:900; font-size:48px; color:var(--ink); margin-top:40px; white-space:nowrap; }
.rc .t2 { font-weight:700; font-size:30px; color:var(--dim); margin-top:14px; white-space:nowrap; }
#fake { position:absolute; left:90px; top:300px; width:930px; padding:40px 46px; box-sizing:border-box; background:#fff; border-radius:18px; box-shadow:0 40px 90px rgba(0,0,0,.6); }
#fake .src { font-size:26px; color:#888; font-weight:700; }
#fake h2 { margin:16px 0 0; font-size:66px; line-height:1.25; font-weight:900; color:#111; }
#fake h2 em { font-style:normal; color:#E8372C; }
.hit { position:absolute; left:0; top:50%; height:12px; width:100%; background:var(--warn); border-radius:6px; transform-origin:0 50%; transform:scaleX(0); box-shadow:0 0 18px rgba(var(--warn-rgb),.7); }

#frame { clip-path:circle(2400px at 540px 950px); }
#ring { left:-60px; top:350px; }
#host { transform-origin:50% 48%; }
.fxbg.nofade::after { display:none; }
.fancy { position:absolute; font-weight:900; white-space:nowrap; line-height:1.1; color:#FFE45C;
  background:linear-gradient(#FFF7B0,#FFB800); -webkit-background-clip:text; background-clip:text; -webkit-text-fill-color:transparent;
  -webkit-text-stroke:3px #fff; filter:drop-shadow(0 0 0 #E8462B) drop-shadow(4px 0 0 #E8462B) drop-shadow(-4px 0 0 #E8462B) drop-shadow(0 4px 0 #E8462B) drop-shadow(0 -4px 0 #E8462B) drop-shadow(0 8px 0 #8A1E10); }
.stk2 { filter:drop-shadow(7px 0 0 #fff) drop-shadow(-7px 0 0 #fff) drop-shadow(0 7px 0 #fff) drop-shadow(0 -7px 0 #fff) drop-shadow(0 0 3px #1543B8) drop-shadow(0 14px 18px rgba(0,0,0,.3)); }
#dinner .tablet { background:linear-gradient(#FFFFFF,#E8E2D6); box-shadow:0 8px 0 #1543B8; }
#dinner .tleg { background:#1543B8; }
.hc { position:absolute; width:46px; height:46px; border-style:solid; border-color:#FF6A55; box-shadow:0 0 12px rgba(255,74,54,.5); }
.hlab { position:absolute; padding:8px 40px; background:rgba(40,8,6,.85); border:2px solid #FF6A55; font-family:GeistMono; font-weight:700; font-size:24px; letter-spacing:4px; color:#FFB4A8; white-space:nowrap; clip-path:polygon(4% 0,96% 0,100% 100%,0 100%); }
.hmono { position:absolute; font-family:GeistMono; font-size:24px; color:#8A92A3; white-space:nowrap; }
#triesN { position:absolute; font-family:GeistMono; font-size:30px; color:#8A92A3; white-space:nowrap; }
#triesN b { color:#FF9A8C; font-size:44px; }
#sc16 .rc { padding:0; }
#sc16 .sk { width:380px; height:400px; padding:44px 20px; box-sizing:border-box; text-align:center; background:#fff; border-radius:22px; border:10px solid #fff; box-shadow:0 0 0 2px #D5DCE3, 0 24px 40px rgba(37,49,61,.22); }
#sc16 .L { color:#25313D; text-shadow:none; font-size:140px; }
#sc16 .t1 { color:#25313D; } #sc16 .t1 u { text-decoration:none; box-shadow:inset 0 -12px 0 #FF5A36; }
#sc16 .t2 { color:#5E6D7B; }
.clip2 { position:absolute; padding:26px 34px 30px; background:#EFE8DA; box-shadow:0 14px 28px rgba(40,25,10,.45);
  clip-path:polygon(0 4%,3% 0,9% 3%,16% 0,24% 2%,33% 0,41% 3%,52% 0,60% 2%,71% 0,80% 3%,89% 0,97% 2%,100% 6%,99% 94%,96% 100%,88% 97%,79% 100%,70% 98%,60% 100%,50% 97%,40% 100%,30% 98%,20% 100%,10% 97%,2% 100%,0 92%); opacity:0; }
.clip2 small { display:block; font-size:22px; font-weight:700; color:#6B6152; }
.clip2 b { display:block; margin-top:8px; font-weight:900; font-size:62px; line-height:1.2; color:#16130F; white-space:nowrap; }
.clip2 em { font-style:normal; color:#D7262C; }
.tape { position:absolute; top:2px; width:150px; height:40px; background:rgba(227,178,60,.75); transform:rotate(-4deg); }
.rz { padding:6px 14px; font-weight:900; font-size:64px; line-height:1.1; box-shadow:0 8px 14px rgba(0,0,0,.35); opacity:0; }
</style>
</head>
<body>
<div id="root" data-composition-id="main" data-start="0" data-width="1920" data-height="1080" data-duration="117.8" data-fps="60">
<div id="world">
  <canvas id="bg3d" width="1920" height="1080"></canvas>
  <div id="vig"></div>
  <div id="fxWarm" class="fxbg nofade" style="background:radial-gradient(circle at 45% 55%, #FFE45C 0%, #FF9EC4 55%, #FF5FA2 100%);"><div id="varRays" style="position:absolute;inset:-60%;background:repeating-conic-gradient(from 0deg at 50% 50%, rgba(255,255,255,.35) 0deg 7deg, rgba(255,255,255,0) 7deg 16deg);"></div></div>
  <div id="fxSynth" class="fxbg nofade" style="background:linear-gradient(#12002B 0%, #5B0A6E 38%, #FF2F8F 56%, #12002B 56.2%);">
    <div id="synSun" style="position:absolute;left:330px;top:260px;width:440px;height:440px;border-radius:50%;background:linear-gradient(#FFE45C,#FF7A3D 55%,#FF2FD0);-webkit-mask:linear-gradient(#000 0 52%, transparent 52% 56%, #000 56% 63%, transparent 63% 68%, #000 68% 74%, transparent 74% 81%, #000 81% 86%, transparent 86%);mask:linear-gradient(#000 0 52%, transparent 52% 56%, #000 56% 63%, transparent 63% 68%, #000 68% 74%, transparent 74% 81%, #000 81% 86%, transparent 86%);box-shadow:0 0 120px rgba(255,80,180,.6);"></div>
    <div style="position:absolute;left:-600px;right:-600px;top:605px;height:900px;transform:perspective(500px) rotateX(62deg);transform-origin:50% 0;overflow:hidden;">
      <div id="synGrid" style="position:absolute;inset:0;background-image:linear-gradient(rgba(255,47,208,.95) 3px, transparent 3px),linear-gradient(90deg, rgba(255,47,208,.95) 3px, transparent 3px);background-size:80px 80px;filter:drop-shadow(0 0 8px #FF2FD0);"></div></div>
    <div style="position:absolute;inset:0;background:repeating-linear-gradient(0deg, rgba(0,0,0,.12) 0 1px, transparent 1px 4px);"></div>
    <div id="synPlay" style="position:absolute;left:84px;top:110px;font-family:GeistMono;font-weight:700;font-size:44px;color:#fff;text-shadow:-3px 0 #3FF7FF,3px 0 #FF2F6E;">PLAY ▶</div>
    <div id="synTitle" style="position:absolute;left:70px;top:420px;width:1000px;text-align:center;font-weight:900;font-style:italic;font-size:150px;line-height:1;transform:skewX(-8deg);white-space:nowrap;background:linear-gradient(#FFFFFF 0%,#9FE6FF 42%,#1B1440 50%,#FFB3E6 58%,#FF5FA2 100%);-webkit-background-clip:text;background-clip:text;color:transparent;-webkit-text-stroke:3px #2A0B4A;filter:drop-shadow(0 0 24px rgba(255,47,208,.8)) drop-shadow(-4px 0 0 rgba(63,247,255,.7)) drop-shadow(4px 0 0 rgba(255,47,110,.7));">指数时间假设</div>
    <div id="synSign" style="position:absolute;left:560px;top:600px;font-family:Geist;font-weight:800;font-style:italic;font-size:64px;color:#3FF7FF;text-shadow:0 0 8px #3FF7FF,0 0 30px #3FF7FF;transform:rotate(-8deg);">scary name!</div>
  </div>
  <div id="fxKraft" class="fxbg nofade" style="background:radial-gradient(circle at 40% 40%, #D7B68A, #B88E5E 80%);"></div>
  <div id="fxQ" class="fxbg"><div class="fxpat" id="fxQPat"></div></div>
  <div id="hostbgw"><video id="hostbg" class="clip" src="assets/host.mp4" muted playsinline data-start="0" data-duration="117.8" data-track-index="4"></video></div>
  <audio id="vo" src="assets/vo.m4a" data-start="0" data-duration="117.8" data-track-index="9" data-volume="1"></audio>

  <div id="floorGlow"></div>
  <div id="hostwrap"><div id="glow"></div><div id="frame"><video id="host" class="clip" src="assets/host.mp4" muted playsinline data-start="0" data-duration="117.8" data-track-index="3"></video></div>
    <svg id="edge" viewBox="0 0 1092 1932"><rect id="edgeR" x="6" y="6" width="1080" height="1920" rx="42" ry="42" pathLength="1000"/></svg><div id="ring"></div></div>

  <!-- 0.0 七道世纪难题 / 6.7 都跟它有关 / 101 回到卡牌阵 -->
  <div class="scene" id="sc1">
    <div class="ttl" id="c1t" style="left:80px;top:120px;font-size:84px;"><span class="gold">7</span> 道世纪难题</div>
    <div class="sub2" id="c1s" style="left:84px;top:232px;">每道悬赏 <span class="gold" style="font-family:Geist;font-weight:800;">$1,000,000</span></div>
    <div class="sub2" id="c1one" style="left:84px;top:690px;font-size:44px;color:var(--ink);opacity:0;">只解出来 <span class="ok" style="font-family:Geist;font-weight:800;font-size:60px;">1</span> 道</div>
    <svg class="big" id="city" style="opacity:0"></svg><svg class="big" id="c1lines"></svg>
    <div id="cards"></div>
    <div class="ico" id="ic0" style="left:250px;top:170px;"><svg viewBox="0 0 80 80"><path d="M24 36 V24 a16 16 0 0 1 32 0 V36" fill="none" stroke="#CFE0FF" stroke-width="7"/><rect x="14" y="34" width="52" height="38" rx="8" fill="#4D8DFF"/><circle cx="40" cy="50" r="5" fill="#0A0E18"/></svg><b>密码</b></div>
    <div class="ico" id="ic1" style="left:250px;top:720px;"><svg viewBox="0 0 80 80"><path d="M6 30 L40 8 L74 30 Z" fill="#4D8DFF"/><rect x="14" y="34" width="9" height="26" fill="#CFE0FF"/><rect x="35" y="34" width="9" height="26" fill="#CFE0FF"/><rect x="56" y="34" width="9" height="26" fill="#CFE0FF"/><rect x="8" y="62" width="64" height="9" fill="#4D8DFF"/></svg><b>银行</b></div>
    <div class="ico" id="ic2" style="left:1090px;top:170px;"><svg viewBox="0 0 80 80"><path d="M40 6 L68 16 V38 C68 56 56 68 40 74 C24 68 12 56 12 38 V16 Z" fill="#4D8DFF"/><path d="M28 40 L37 49 L54 30" fill="none" stroke="#fff" stroke-width="6"/></svg><b>国防</b></div>
    <div class="ico" id="ic3" style="left:1090px;top:720px;"><svg viewBox="0 0 80 80"><rect x="8" y="54" width="30" height="16" fill="#4D8DFF"/><rect x="42" y="54" width="30" height="16" fill="#4D8DFF"/><rect x="24" y="34" width="32" height="16" fill="#CFE0FF"/><rect x="8" y="34" width="12" height="16" fill="#4D8DFF"/><rect x="60" y="34" width="12" height="16" fill="#4D8DFF"/><rect x="18" y="14" width="44" height="16" fill="#4D8DFF"/></svg><b>地基</b></div>
    <div class="tag" id="ethChip" style="left:640px;top:740px;font-size:40px;padding:16px 28px;background:rgba(var(--acc-rgb),.12);border:2.5px solid var(--acc);color:#EEF4FF;">ETH 指数时间假设 <em style="color:#8FB8FF;font-size:32px;">· OpenAI 称已推翻</em></div>
    <div class="tag r" id="noAns" style="left:140px;top:740px;font-size:44px;">P vs NP：仍然没有答案</div>
  </div>

  <!-- 11.7 两个问题 -->
  <div class="scene" id="sc3">
    <div class="qcard glass" id="q1" style="top:300px;"><i>?</i><b>这道难题到底是什么</b></div>
    <div class="qcard glass" id="q2" style="top:560px;"><i>?</i><b>OpenAI 到底解决了什么</b></div>
  </div>

  <!-- 14.6 约会聚餐也能聊 -->
  <div class="scene" id="sc4">
    <div id="varBoard" style="position:absolute;left:90px;top:96px;display:flex;align-items:center;gap:0;transform:rotate(-4deg);">
      <span style="padding:12px 30px;border-radius:99px;background:#FFE45C;border:6px solid #1543B8;font-weight:900;font-size:48px;color:#1543B8;">小白课堂</span>
      <span style="margin-left:-14px;padding:8px 20px;border-radius:99px;background:#FF4FA0;border:5px solid #1543B8;font-weight:900;font-size:32px;color:#fff;">第 1 课</span></div>
    <div id="varTitle" class="fancy" style="left:100px;top:200px;font-size:96px;">也能听懂！</div>
    <div id="varBig" class="fancy" style="left:200px;top:400px;font-size:150px;transform:rotate(-6deg);opacity:0;">头头是道！</div>
    <div id="dinner">
      <div class="guy stk2" id="g1" style="left:120px;"><svg viewBox="0 0 220 300" width="220" height="300"><circle cx="110" cy="80" r="62" fill="#CFE0FF"/><circle cx="90" cy="76" r="7" fill="#0A0E18"/><circle cx="132" cy="76" r="7" fill="#0A0E18"/><path d="M92 104 Q112 122 132 104" stroke="#0A0E18" stroke-width="6" fill="none"/><path d="M20 300 C20 190 60 160 110 160 C160 160 200 190 200 300 Z" fill="#4D8DFF"/></svg></div>
      <div class="guy stk2" id="g2" style="left:620px;"><svg viewBox="0 0 220 300" width="220" height="300"><circle cx="110" cy="80" r="62" fill="#FFD9C2"/><text x="88" y="88" font-size="34" text-anchor="middle" fill="#FFC04D">★</text><text x="132" y="88" font-size="34" text-anchor="middle" fill="#FFC04D">★</text><ellipse cx="110" cy="112" rx="16" ry="12" fill="#0A0E18"/><path d="M20 300 C20 190 60 160 110 160 C160 160 200 190 200 300 Z" fill="#FF7A9A"/></svg></div>
      <div class="tablet"></div><div class="tleg" style="left:200px;"></div><div class="tleg" style="left:740px;"></div>
      <div class="bub" id="bub1" style="left:40px;top:90px;">P 到底等不等于 NP？</div>
      <div id="bub2" style="position:absolute;left:560px;top:30px;width:300px;height:240px;opacity:0;"><div style="position:absolute;inset:0;background:#FF4FA0;clip-path:polygon(50% 0,61% 28%,92% 12%,76% 42%,100% 58%,70% 66%,80% 100%,52% 76%,26% 100%,30% 68%,0 60%,24% 42%,8% 12%,38% 28%);"></div><div style="position:absolute;inset:26px;background:#FFE45C;clip-path:polygon(50% 0,61% 28%,92% 12%,76% 42%,100% 58%,70% 66%,80% 100%,52% 76%,26% 100%,30% 68%,0 60%,24% 42%,8% 12%,38% 28%);"></div><div class="fancy" style="left:70px;top:70px;font-size:80px;transform:rotate(-10deg);">哇！</div></div>
      <div class="spark" id="sp1" style="left:860px;top:220px;">✦</div><div class="spark" id="sp2" style="left:580px;top:260px;">✦</div><div class="spark" id="sp3" style="left:900px;top:380px;font-size:40px;">✦</div>
    </div>
  </div>

  <!-- 24.5 一把锁 -->
  <div class="scene" id="sc6">
    <div class="ttl" id="l6t" style="left:100px;top:90px;font-size:56px;">拿一把<span class="a">密码锁</span>举例</div>
    <div id="lockW"><div id="lockGlow"></div><div id="shk"></div><div id="body"><div id="digits"><b id="lk0">0</b><b id="lk1">0</b><b id="lk2">0</b><b id="lk3">0</b></div></div><div id="slipN">3815</div></div>
    <div class="tag g" id="tagFast" style="left:760px;top:380px;"><span style="font-size:70px;">✓</span>检查答案：<em class="ok" style="font-size:80px;">1 秒</em></div>
    <div id="hud6" style="position:absolute;left:740px;top:160px;width:780px;height:790px;opacity:0;">
      <i class="hc" style="left:0;top:0;border-width:4px 0 0 4px;"></i><i class="hc" style="right:0;top:0;border-width:4px 4px 0 0;"></i><i class="hc" style="left:0;bottom:0;border-width:0 0 4px 4px;"></i><i class="hc" style="right:0;bottom:0;border-width:0 4px 4px 0;"></i>
      <div class="hlab" style="left:200px;top:-22px;">BRUTE FORCE · 一个一个试</div>
      <div id="triesN" style="left:30px;top:40px;">已经试了 <b id="tryCount">0</b> 次</div>
      <div class="hmono" style="right:30px;top:48px;">4 位密码 = <b style="color:#EEF1F6;">10,000</b> 种可能</div>
      <div class="hmono" style="left:30px;bottom:72px;">每个点 = 一个可能的密码　<span style="color:#FF9A8C;">● 试过不对</span></div>
      <div style="position:absolute;left:30px;right:30px;bottom:36px;height:10px;border-radius:5px;background:#1A2030;"><div id="hbar" style="position:absolute;left:0;top:0;bottom:0;width:100%;border-radius:5px;background:#FF4A36;transform-origin:0 50%;transform:scaleX(0);box-shadow:0 0 12px rgba(255,74,54,.8);"></div></div>
      <div id="hpct" class="hmono" style="right:30px;bottom:60px;color:#FF9A8C;">0.0%</div>
    </div>
    <div class="tag r" id="tagLong" style="left:120px;top:890px;font-size:48px;">自己找答案：<em style="color:#FF9A8C;font-size:70px;">很久</em></div>
    <div id="clock" style="left:610px;top:880px;opacity:0;width:120px;height:120px;"><div id="hand"></div></div>
  </div>

  <!-- 37.8 P / NP -->
  <div class="scene" id="sc7">
    <div class="ttl" style="left:100px;top:80px;font-size:52px;">简单说</div>
    <div class="pn glass" id="pnP" style="left:90px;"><div class="L a">P</div>
      <svg viewBox="0 0 100 100"><circle cx="42" cy="42" r="26" fill="none" stroke="#4D8DFF" stroke-width="8"/><path d="M61 61 L86 86" stroke="#4D8DFF" stroke-width="10" stroke-linecap="round"/><text x="42" y="52" font-family="Geist" font-weight="800" font-size="26" text-anchor="middle" fill="#CFE0FF">?</text></svg>
      <div class="t1">自己找答案</div><div class="t2">也很快</div></div>
    <div class="pn glass" id="pnNP" style="left:630px;"><div class="L">NP</div>
      <svg viewBox="0 0 100 100"><rect x="14" y="18" width="56" height="70" rx="6" fill="#F6F3EC" transform="rotate(-8 42 53)"/><path d="M50 60 L64 74 L92 40" fill="none" stroke="#3DDC97" stroke-width="10" stroke-linecap="round"/></svg>
      <div class="t1">别人给你答案</div><div class="t2">你检查得很快</div></div>
  </div>

  <!-- 44.8 圆圈图 -->
  <div class="scene" id="sc8">
    <div class="ttl" style="left:100px;top:80px;font-size:52px;">P vs NP 问的是</div>
    <svg class="big" id="venn"><circle id="vNP" cx="560" cy="590" r="330" fill="rgba(142,166,216,.08)" stroke="#8EA6D8" stroke-width="4"/>
      <circle id="vP" cx="560" cy="700" r="130" fill="rgba(77,141,255,.25)" stroke="#4D8DFF" stroke-width="5" style="filter:drop-shadow(0 0 20px rgba(77,141,255,.8))"/></svg>
    <div class="vl" id="vlNP" style="left:380px;top:300px;font-size:42px;color:#CFE0FF;">NP：答案<span class="a">容易检查</span></div>
    <div class="vl" id="vlP" style="left:470px;top:675px;font-size:40px;color:#fff;">P：<span>容易找到</span></div>
    <div class="vl" id="vq" style="left:880px;top:420px;font-family:Geist;font-size:220px;color:var(--acc);text-shadow:0 0 40px rgba(77,141,255,.8);opacity:0;">?</div>
    <div class="opt glass" id="opt1" style="top:520px;"><b>P ≠ NP</b><span>有的题，查得快、找不快</span></div>
    <div class="opt glass" id="opt2" style="top:720px;"><b>P = NP</b><span>查得快的，也都找得快</span></div>
  </div>

  <!-- 52.4 ETH 卡 -->
  <div class="scene" id="sc9">
    <div class="glass" id="cPNP" style="position:absolute;left:120px;top:330px;width:420px;height:420px;display:flex;flex-direction:column;align-items:center;justify-content:center;">
      <div style="font-family:Geist;font-weight:800;font-size:96px;color:var(--ink);">P vs NP</div><div style="font-size:34px;color:var(--dim);font-weight:700;margin-top:16px;">世纪难题本身</div></div>
    <div class="glass" id="cETH" style="position:absolute;left:640px;top:270px;width:760px;height:540px;display:flex;flex-direction:column;align-items:center;justify-content:center;border-color:rgba(77,141,255,.9);box-shadow:0 0 80px rgba(77,141,255,.4);">
      <div style="font-family:GeistMono;font-size:28px;letter-spacing:8px;color:var(--acc);">ANOTHER LEVEL</div>
      <div id="ethName" style="font-weight:900;font-size:120px;color:var(--ink);margin-top:20px;white-space:nowrap;">指数时间假设</div>
      <div style="font-family:Geist;font-weight:800;font-size:60px;color:var(--acc);margin-top:10px;">ETH</div></div>
  </div>

  <!-- 58.5 规模越大计算量涨得越快 / 69.3 AI 曲线 -->
  <div class="scene" id="sc10">
    <div class="ttl" id="chT" style="left:110px;top:70px;font-size:58px;">说白了：题目越大，<span class="w">计算量暴涨</span></div>
    <svg class="big" id="chart"></svg>
    <div class="tag r" id="stampETH" style="left:260px;top:190px;font-size:46px;transform:rotate(-6deg);">ETH 假设：<em>被推翻</em><span style="font-size:28px;color:#FFB4A8;">（OpenAI 称）</span></div>
    <div class="tag" id="gapTag" style="left:280px;top:330px;font-size:40px;background:rgba(var(--acc-rgb),.12);border:2.5px solid var(--acc);color:#EEF4FF;">更快 = 比原来以为的快</div>
    <div class="tag" id="stillTag" style="left:280px;top:450px;font-size:40px;background:rgba(var(--warn-rgb),.1);border:2.5px solid var(--warn);color:#FFF1EE;">但还是往上冲</div>
  </div>

  <!-- 62.3 钥匙和锁 -->
  <div class="scene" id="sc11">
    <div class="ttl" id="kT1" style="left:110px;top:80px;font-size:58px;">1 把钥匙开 1 把锁：<span class="ok">简单</span></div>
    <div class="ttl" id="kT2" style="left:110px;top:80px;font-size:58px;opacity:0;"><span class="a">1000</span> 把钥匙 × <span class="a">1000</span> 把锁：谁配谁？</div>
    <svg class="big" id="keys"></svg>
  </div>

  <!-- 76.3 不等于 -->
  <div class="scene" id="sc12">
    <div class="ttl" style="left:100px;top:110px;font-size:52px;">更快，<span class="w">不等于</span></div>
    <div class="ttl" id="ne1" style="left:120px;top:300px;font-size:78px;">所有难题都能轻松解<div class="hit" id="hit1"></div></div>
    <div class="ttl" id="ne2" style="left:120px;top:470px;font-size:78px;">密码现在就能破解<div class="hit" id="hit2"></div></div>
    <div class="mlock" id="ml0" style="left:780px;top:640px;"><div class="sh"></div><div class="bd">🔒</div></div>
    <div id="hammer" style="position:absolute;left:960px;top:540px;width:60px;height:220px;transform-origin:50% 100%;opacity:0;"><div style="position:absolute;left:24px;top:60px;width:14px;height:160px;background:#B89B6E;border-radius:6px;"></div><div style="position:absolute;left:-20px;top:20px;width:100px;height:56px;background:#8EA6D8;border-radius:10px;"></div></div>
    <div class="tag g" id="safe" style="left:280px;top:700px;font-size:44px;">锁：纹丝不动</div>
  </div>

  <!-- 80.5 多米诺 -->
  <div class="scene" id="sc13">
    <div class="ttl" style="left:100px;top:80px;font-size:52px;">它和 P vs NP 的关系</div>
    <div class="floor" style="left:100px;top:880px;width:1300px;"></div>
    <div class="tag g" id="rule1" style="left:110px;top:200px;font-size:46px;">证明 P = NP → ETH 就倒</div>
    <div class="tag r" id="rule2" style="left:110px;top:310px;font-size:46px;">推翻 ETH ↛ <span style="text-decoration:underline;">不代表</span> P = NP</div>
  </div>

  <!-- 93.2 密码安全 -->
  <div class="scene" id="sc14">
    <div class="ttl" style="left:100px;top:80px;font-size:52px;">为什么扯到<span class="a">密码安全</span></div>
    <div class="tag" id="ifTag" style="left:100px;top:180px;font-size:44px;border:3px dashed #FFC04D;color:#FFE3A6;">假如 P = NP 真的成立</div>
    <div class="mlock" id="ml1" style="left:150px;top:420px;"><div class="sh"></div><div class="bd">银行</div><div class="ev">需重新评估</div></div>
    <div class="mlock" id="ml2" style="left:450px;top:420px;"><div class="sh"></div><div class="bd">通信</div><div class="ev">需重新评估</div></div>
    <div class="mlock" id="ml3" style="left:750px;top:420px;"><div class="sh"></div><div class="bd">钱包</div><div class="ev">需重新评估</div></div>
    <div class="sub2" id="relyT" style="left:150px;top:760px;font-size:40px;color:var(--ink);opacity:0;">这些锁靠的是：<span class="a">“找答案很难”</span></div>
  </div>

  <!-- 109.1 三个词（科普贴纸） -->
  <div class="scene" id="sc16">
    <div style="position:absolute;inset:0;background-color:#E9EEF2;background-image:radial-gradient(rgba(37,49,61,.14) 2px, transparent 2.5px);background-size:28px 28px;"></div>
    <div id="s16t" style="position:absolute;left:100px;top:110px;font-weight:900;font-size:84px;color:#25313D;white-space:nowrap;">三个词，<span style="box-shadow:inset 0 -18px 0 #FF5A36;">一次分清</span></div>
    <div id="s16e" style="position:absolute;left:104px;top:220px;font-family:Geist;font-weight:700;font-size:24px;letter-spacing:10px;color:#5E6D7B;">P · NP · ETH — COMPLEXITY 101</div>
    <div class="rc" id="rc1" style="left:100px;"><div class="sk" style="transform:rotate(-4deg);"><div class="L">P</div><div class="t1">找答案<u>快</u></div><div class="t2">自己就能找到</div></div></div>
    <div class="rc" id="rc2" style="left:540px;"><div class="sk" style="transform:rotate(3deg);"><div class="L" style="color:#3A86FF;">NP</div><div class="t1">查答案<u>快</u></div><div class="t2">给你答案能验证</div></div></div>
    <div class="rc" id="rc3" style="left:980px;"><div class="sk" style="transform:rotate(-2deg);"><div class="L" style="color:#FF5A36;">ETH</div><div class="t1">题越大越<u>慢</u></div><div class="t2">OpenAI 称推翻的是它</div></div></div>
  </div>

  <!-- 113.7 营销号（拼贴） -->
  <div class="scene" id="sc17">
    <div class="clip2" id="cp1" style="left:90px;top:120px;width:620px;transform:rotate(-4deg);"><small>某营销号 · 10万+</small><b><em>震惊！</em>AI 破解世纪难题</b><i class="tape" style="left:40px;"></i></div>
    <div class="clip2" id="cp2" style="left:430px;top:360px;width:600px;transform:rotate(3deg);"><small>某某科技 · 头条</small><b>P = NP 被证明了！</b><i class="tape" style="right:40px;"></i></div>
    <div class="clip2" id="cp3" style="left:120px;top:560px;width:640px;transform:rotate(-2deg);"><small>转发 5.6 万</small><b>全世界密码<em>全部失效</em></b><i class="tape" style="left:260px;"></i></div>
    <svg class="big"><ellipse id="mark" cx="560" cy="470" rx="470" ry="380" fill="none" stroke="#D7262C" stroke-width="12" stroke-linecap="round" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000" transform="rotate(-6 560 470)"/></svg>
    <div id="stampF" style="position:absolute;left:600px;top:430px;opacity:0;"><span class="stamp" style="font-size:130px;transform:rotate(-12deg);display:inline-block;background:rgba(255,255,255,.75);">夸大</span></div>
    <div id="ransom" style="position:absolute;left:110px;top:900px;display:flex;gap:8px;"></div>
  </div>

  <div class="gt" id="gtPNP"><div class="row" id="gp1">P = NP ? P ≠ NP ? P = NP ?</div><div class="row hot" id="gp2" style="font-family:Geist;font-size:340px;">P <span id="eqs" style="color:#4D8DFF;text-shadow:0 0 60px rgba(77,141,255,.7);">=</span> NP <span style="color:#4D8DFF;">?</span></div><div class="row" id="gp3">P ≠ NP ? P = NP ? P ≠ NP ?</div></div>
  <div id="flash"></div>
</div>
  <div id="chap" class="hud">// 01 — 钩子</div>
  <div id="brand" class="hud"><i></i>柳爷不迷糊</div>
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

<script>window.__draft=false;</script>
<script>
(function(){
  const DUR=117.8;
  const $=id=>document.getElementById(id), mk=(tag,cls)=>{const e=document.createElement(tag); if(cls) e.className=cls; return e;};
  const NS='http://www.w3.org/2000/svg', sv=(tag,a,parent)=>{const e=document.createElementNS(NS,tag); for(const k in a) e.setAttribute(k,a[k]); if(parent) parent.appendChild(e); return e;};
  let rs=9; const rnd=()=>{rs=(rs*1664525+1013904223)>>>0; return rs/4294967296;};
  const pad4=n=>String(Math.floor(n)%10000).padStart(4,'0');

  // ---- generated pieces
  const NAMES=[['庞加莱猜想','POINCARÉ'],['黎曼猜想','RIEMANN'],['杨-米尔斯','YANG–MILLS'],['P vs NP','P vs NP'],['纳维-斯托克斯','NAVIER–STOKES'],['霍奇猜想','HODGE'],['BSD 猜想','BSD']];
  NAMES.forEach(([zh,en],i)=>{ const c=mk('div','pc'); c.id='pc'+i;
    c.innerHTML='<div class="in"><b'+(i===3?' style="font-family:Geist;font-size:30px;"':'')+'>'+zh+'</b><span>'+en+'</span></div><i class="pz">$1,000,000</i>'+(i===0?'<em class="okst">已解决</em>':'')+(i===3?'<em class="qm">?</em>':'');
    $('cards').appendChild(c); });
  // lines from the four icons to the centre card
  // isometric night city (等轴 2.5D): what rests on the problem grows out of a floating slab
  const ISO={ox:700,oy:470,s:55}, iso=(x,y,z)=>[ISO.ox+(x-y)*0.866*ISO.s, ISO.oy+(x+y)*0.5*ISO.s-z*ISO.s];
  const pts=a=>a.map(p=>p[0].toFixed(1)+','+p[1].toFixed(1)).join(' ');
  const city=$('city');
  { const T=0.5; sv('polygon',{points:pts([iso(0,8,0),iso(8,8,0),iso(8,8,-T),iso(0,8,-T)]),fill:'#151B3D'},city);
    sv('polygon',{points:pts([iso(8,0,0),iso(8,8,0),iso(8,8,-T),iso(8,0,-T)]),fill:'#0C1026'},city);
    sv('polygon',{points:pts([iso(0,0,0),iso(8,0,0),iso(8,8,0),iso(0,8,0)]),fill:'#1A2148',stroke:'#4D8DFF','stroke-width':2,style:'filter:drop-shadow(0 0 18px rgba(77,141,255,.45))'},city);
    for(let i=1;i<8;i++){ sv('line',{x1:iso(i,0,0)[0],y1:iso(i,0,0)[1],x2:iso(i,8,0)[0],y2:iso(i,8,0)[1],stroke:'rgba(77,141,255,.16)','stroke-width':1.5},city);
      sv('line',{x1:iso(0,i,0)[0],y1:iso(0,i,0)[1],x2:iso(8,i,0)[0],y2:iso(8,i,0)[1],stroke:'rgba(77,141,255,.16)','stroke-width':1.5},city); } }
  const BLD=[ // x y w d h, grows at, key label
    [1,1,2.2,2,3.2,'bank','银行'],[5,1,2,1.6,2.4,'pw','密码'],[3.6,0.6,1,1,1.5,'f0'],[0.6,3.6,1,1,2.1,'f1'],[2.6,3.6,0.7,0.7,1.0,'f2'],[4.9,3.0,0.8,0.8,1.3,'f3'],
    [3.5,3.5,1.1,1.1,2.8,'f4'],[6.4,3.4,1,1,1.8,'f5'],[1,5,2.6,2,1.6,'def','国防'],[3.5,6.4,1,1,1.2,'f6'],[5,5,2.2,2.2,0.9,'base','地基']]
    .sort((a,b)=>(a[0]+a[2]/2+a[1]+a[3]/2)-(b[0]+b[2]/2+b[1]+b[3]/2));
  const bEls=BLD.map(b=>{ const g=sv('g',{},city); const L=sv('polygon',{fill:'#2E3A6E'},g), R=sv('polygon',{fill:'#1E2650'},g), T=sv('polygon',{fill:'#4A5A9A',stroke:'#7C8FD0','stroke-width':1.5},g);
    const win=[]; for(let z=0.45;z<b[4]-0.2;z+=0.5) for(let x=b[0]+0.3;x<b[0]+b[2]-0.15;x+=0.45) win.push([sv('circle',{r:3.2,fill:'#FFD166'},g),x,b[1]+b[3],z]);
    return {b,L,R,T,win}; });
  const keyIdx={}; BLD.forEach((b,i)=>{ if(b[6]) keyIdx[b[5]]=i; });
  const CARD=[700,330];
  BLD.forEach(b=>{ if(!b[6]) return; const p=iso(b[0]+b[2]/2,b[1]+b[3]/2,b[4]);
    sv('line',{id:'ck_'+b[5],x1:CARD[0],y1:CARD[1],x2:p[0],y2:p[1]-46,stroke:'#8FB8FF','stroke-width':3,'stroke-dasharray':'10 8',pathLength:1000,opacity:0,style:'filter:drop-shadow(0 0 8px rgba(77,141,255,.9))'},$('c1lines'));
    const g=sv('g',{id:'cl_'+b[5],opacity:0},$('c1lines')); sv('rect',{x:p[0]-62,y:p[1]-90,width:124,height:52,rx:26,fill:'#0E1630',stroke:'#4D8DFF','stroke-width':3},g);
    const tx=sv('text',{x:p[0],y:p[1]-53,'text-anchor':'middle','font-size':30,'font-weight':900,fill:'#EEF1F6'},g); tx.textContent=b[6]; });
  { const pq=$('fxQPat'); for(let i=0;i<176;i++){ const d=mk('div'); d.textContent='?'; d.style.color=i%4?'rgba(77,141,255,.18)':'rgba(77,141,255,.45)'; pq.appendChild(d); } }
  // chart: computation vs problem size
  { const g=$('chart'), O=[200,900];
    sv('line',{x1:O[0],y1:O[1],x2:1450,y2:O[1],stroke:'#5E6676','stroke-width':3},g);
    sv('line',{x1:O[0],y1:O[1],x2:O[0],y2:170,stroke:'#5E6676','stroke-width':3},g);
    const t1=sv('text',{x:1450,y:950,'text-anchor':'end','font-size':30,'font-weight':700,fill:'#8A92A3'},g); t1.textContent='题目规模 →';
    const t2=sv('text',{x:O[0]+16,y:200,'font-size':30,'font-weight':700,fill:'#8A92A3'},g); t2.textContent='↑ 计算量';
    const BX=[360,640,920,1200], BH=[6,30,160,740], LB=['规模 10','规模 20','规模 30','规模 40'], VL=['1 千次','100 万次','10 亿次','1 万亿次'];
    BX.forEach((x,i)=>{ sv('rect',{id:'bar'+i,x:x,y:O[1]-BH[i],width:110,height:BH[i],rx:6,fill:i===3?'#FF4A36':'#4D8DFF',style:'filter:drop-shadow(0 0 16px '+(i===3?'rgba(255,74,54,.8)':'rgba(77,141,255,.8)')+')'},g);
      const a=sv('text',{id:'bl'+i,x:x+55,y:945,'text-anchor':'middle','font-size':30,'font-weight':700,fill:'#C9CFDA'},g); a.textContent=LB[i];
      const b=sv('text',{id:'bv'+i,x:x+(i===3?-20:55),y:i===3?330:O[1]-BH[i]-24,'text-anchor':i===3?'end':'middle','font-size':i===3?64:44,'font-weight':900,fill:i===3?'#FF8A7A':'#EEF1F6'},g); b.textContent=VL[i]; });
    sv('path',{id:'cvOld',d:'M260 898 C 560 896, 760 880, 975 740 S 1220 300, 1255 160',fill:'none',stroke:'#FF4A36','stroke-width':7,pathLength:1000,'stroke-dasharray':1000,'stroke-dashoffset':1000,style:'filter:drop-shadow(0 0 12px rgba(255,74,54,.9))'},g);
    sv('path',{id:'cvAI',d:'M260 899 C 600 898, 800 890, 975 830 S 1220 560, 1290 420',fill:'none',stroke:'#4D8DFF','stroke-width':7,pathLength:1000,'stroke-dasharray':1000,'stroke-dashoffset':1000,style:'filter:drop-shadow(0 0 12px rgba(77,141,255,.9))'},g);
    const lo=sv('text',{id:'cvOldL',x:1275,y:180,'text-anchor':'start','font-size':34,'font-weight':900,fill:'#FF8A7A',opacity:0},g); lo.textContent='原来以为的';
    const la=sv('text',{id:'cvAIL',x:1310,y:400,'font-size':34,'font-weight':900,fill:'#8FB8FF',opacity:0},g); la.textContent='AI 新解法';
  }
  // keys and locks
  { const g=$('keys');
    const KEY=(x,y,s,c)=>`<g transform="translate(${x} ${y}) scale(${s})"><circle cx="0" cy="0" r="12" fill="none" stroke="${c}" stroke-width="5"/><path d="M12 0 H40 M30 0 V8 M38 0 V8" stroke="${c}" stroke-width="5" fill="none"/></g>`;
    const LCK=(x,y,s,c)=>`<g transform="translate(${x} ${y}) scale(${s})"><path d="M-9 -2 V-10 a9 9 0 0 1 18 0 V-2" fill="none" stroke="#CFE0FF" stroke-width="4"/><rect x="-14" y="-3" width="28" height="22" rx="4" fill="${c}"/></g>`;
    let h='<g id="one">'+KEY(300,560,3,'#FFC04D')+LCK(860,560,3.2,'#4D8DFF')+'<line id="oneL" x1="440" y1="560" x2="800" y2="560" stroke="#3DDC97" stroke-width="6" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000"/><text id="oneOk" x="620" y="520" text-anchor="middle" font-size="80" font-weight="900" fill="#3DDC97" opacity="0">✓</text></g><g id="many" opacity="0">';
    const KP=[], LP=[];
    for(let r=0;r<12;r++) for(let c=0;c<6;c++){ const x=140+c*62, y=230+r*56; KP.push([x+34,y]); h+=KEY(x,y,0.9,'#FFC04D'); }
    for(let r=0;r<12;r++) for(let c=0;c<6;c++){ const x=700+c*62, y=230+r*56; LP.push([x,y]); h+=LCK(x,y,1.0,'#4D8DFF'); }
    h+='</g><g id="tangle">';
    for(let i=0;i<110;i++){ const a=KP[Math.floor(rnd()*KP.length)], b=LP[Math.floor(rnd()*LP.length)];
      h+=`<line class="tg" x1="${a[0]}" y1="${a[1]}" x2="${b[0]-16}" y2="${b[1]}" stroke="${i%3?'rgba(255,74,54,.55)':'rgba(255,192,77,.6)'}" stroke-width="2" pathLength="1000" stroke-dasharray="1000" stroke-dashoffset="1000"/>`; }
    g.innerHTML=h+'</g><text id="qq" x="560" y="620" text-anchor="middle" font-family="Geist" font-weight="800" font-size="260" fill="#FF4A36" opacity="0" style="filter:drop-shadow(0 0 30px rgba(255,74,54,.8))">?</text>';
  }

  const CITYT={f0:@{world},f1:@{world+0.15},f2:@{world+0.3},f3:@{world+0.45},f4:@{world+0.2},f5:@{world+0.6},f6:@{world+0.75},pw:@{pw},bank:@{bank},def:@{def},base:@{base}};
  { const RZ=[['#fff','#16130F'],['#E3B23C','#16130F'],['#D7262C','#fff'],['#16130F','#fff'],['#EFE8DA','#D7262C'],['#fff','#D7262C'],['#E3B23C','#16130F']];
    [...'别被营销号骗了'].forEach((ch,i)=>{ const s=mk('span','rz'); s.textContent=ch; s.style.background=RZ[i][0]; s.style.color=RZ[i][1]; $('ransom').appendChild(s); }); }
  const tl=gsap.timeline({paused:true});
  const E=EK.ease();
  const HM={R:{x:1180,y:96,scale:0.43}, C:{x:1542,y:3,scale:0.3}, F:{x:1090,y:8,scale:0.555}};
  const BIG='circle(2400px at 540px 950px)', SMALL='circle(560px at 540px 950px)';
  let hm='R';
  const host=(m,t,d=0.8)=>{
    if(m==='O'){ tl.to('#hostwrap',{scale:0.001,opacity:0,duration:0.4,ease:'power2.in'},t); tl.to(['#ring','#floorGlow','#hostbgw'],{opacity:0,duration:0.3},t); hm='O'; return; }
    if(hm==='O'){ tl.set('#hostwrap',{...HM[m],scale:HM[m].scale*0.6,opacity:0},t-0.01); tl.to('#hostwrap',{...HM[m],opacity:1,duration:0.5,ease:'power3.out'},t);
      if(m==='C'){ tl.set('#frame',{clipPath:SMALL},t); tl.set(['#glow','#edge'],{opacity:0},t); tl.to('#ring',{opacity:1,duration:0.3},t+0.2); }
      else { tl.set('#frame',{clipPath:BIG},t); tl.set(['#glow','#edge'],{opacity:1},t); tl.set('#ring',{opacity:0},t); if(m==='F') tl.to('#hostbgw',{opacity:1,duration:0.5},t); if(m==='R') tl.to('#floorGlow',{opacity:1,duration:0.5},t); }
      hm=m; return; }
    tl.to('#hostwrap',{...HM[m],opacity:1,duration:d,ease:'power3.inOut'},t);
    const circ=m==='C', was=hm==='C';
    if(circ&&!was){ tl.to('#frame',{clipPath:SMALL,duration:d,ease:'power3.inOut'},t); tl.to(['#glow','#edge','#floorGlow'],{opacity:0,duration:d*0.4},t); tl.to('#ring',{opacity:1,duration:d*0.5},t+d*0.5); }
    if(!circ&&was){ tl.to('#ring',{opacity:0,duration:d*0.3},t); tl.to('#frame',{clipPath:BIG,duration:d,ease:'power3.inOut'},t); tl.to(['#glow','#edge'],{opacity:1,duration:d*0.5},t+d*0.5); }
    if(m==='F'&&hm!=='F'){ tl.to('#hostbgw',{opacity:1,duration:d},t); tl.to('#floorGlow',{opacity:0,duration:0.3},t); }
    if(m!=='F'&&hm==='F'){ tl.to('#hostbgw',{opacity:0,duration:d},t); }
    if(m==='R'&&hm!=='R'){ tl.to('#floorGlow',{opacity:1,duration:0.6},t+d*0.6); }
    hm=m;
  };
  const PUNCH=(t,s=1.16,d=0.5)=>tl.to('#host',{scale:s,duration:d,ease:'power3.out'},t);
  const SHAKE=(t,a=14)=>tl.fromTo('#world',{x:0,y:0},{keyframes:[{x:a,y:-a*0.6},{x:-a*0.8,y:a*0.5},{x:a*0.5,y:a*0.3},{x:-a*0.3,y:-a*0.2},{x:0,y:0}],duration:0.32,ease:'none'},t);
  const FLASH=t=>tl.fromTo('#flash',{opacity:0},{keyframes:[{opacity:1,duration:0.08},{opacity:0,duration:0.5}]},t);
  const ADD=(sel,t,o={})=>tl.fromTo(sel,{opacity:0,y:o.y??40,x:o.x??0,scale:o.s??1},{opacity:1,y:0,x:0,scale:1,duration:o.d??0.8,ease:o.e??E,stagger:o.st??0},t);
  const POP=(sel,t,s=1.6)=>tl.fromTo(sel,{opacity:0,scale:s},{opacity:1,scale:1,duration:0.32,ease:'back.out(2.6)'},t);
  const OUT=(sel,t,d=0.3)=>tl.to(sel,{opacity:0,duration:d},t);
  const DRAW=(sel,t,d=0.8,e='power2.inOut',st=0)=>tl.to(sel,{strokeDashoffset:0,duration:d,ease:e,stagger:st},t);
  let cur=null;
  const SC=(id,t)=>{ if(cur&&cur!==id) tl.to(cur,{opacity:0,duration:0.3,ease:'power2.in'},t-0.3); tl.set(id,{opacity:1},t-0.02); cur=id; };

  window.__gold={on:@{prize+0.1},off:@{world}};
  const CH=[[0,'01 — 七道难题'],[@{isp-0.2},'02 — P 和 NP'],[@{other-1.5},'03 — 指数时间假设'],[@{rel-0.2},'04 — 两者的关系'],[@{why-0.1},'05 — 密码安全'],[@{accurate-0.1},'06 — 结论']];
  window.__chapters=CH.map(c=>c[0]);

  gsap.set('#hostwrap',HM.R);

  // ===== 01 七道世纪难题：卡牌从深处飞来，金色悬赏翻出
  DRAW('#edgeR',0,1.0);
  tl.fromTo('#glow',{opacity:0},{opacity:1,duration:0.9,ease:'power2.out'},0.35);
  tl.fromTo('#floorGlow',{opacity:0},{opacity:1,duration:1.0},0.5);
  SC('#sc1',0.02);
  ADD('#c1t',0.05,{y:60});
  tl.fromTo('.pc',{opacity:0,z:-900,rotationY:-100,y:-60},{opacity:1,z:0,rotationY:0,y:0,duration:0.9,ease:'power3.out',stagger:0.09},0.1);
  ADD('#c1s',@{prize},{y:30});
  tl.fromTo('.pc .pz',{opacity:0,y:20,scale:0.4},{opacity:1,y:0,scale:1,duration:0.4,ease:'back.out(2.4)',stagger:0.06},@{prize+0.1});
  tl.to('.pc .in',{boxShadow:'0 0 40px rgba(255,192,77,.45), 0 30px 60px rgba(0,0,0,.6)',borderColor:'rgba(255,192,77,.8)',duration:0.4,stagger:0.06},@{prize+0.1});
  // only one solved
  tl.to(['#pc1','#pc2','#pc3','#pc4','#pc5','#pc6'],{opacity:0.35,duration:0.4},@{onlyone});
  POP('#pc0 .okst',@{onlyone+0.1},2.2); tl.to('#pc0',{y:-24,duration:0.4,ease:'back.out(2)'},@{onlyone+0.1});
  tl.to('#pc0 .in',{borderColor:'#3DDC97',boxShadow:'0 0 50px rgba(61,220,151,.6)',duration:0.3},@{onlyone+0.1});
  ADD('#c1one',@{onlyone+0.1},{y:20,d:0.5});
  // OpenAI and the second one
  tl.to('#pc3',{opacity:1,y:-36,scale:1.3,duration:0.6,ease:'back.out(1.8)'},@{days+0.3});
  tl.to('#pc3 .in',{borderColor:'#4D8DFF',boxShadow:'0 0 70px rgba(77,141,255,.9)',duration:0.4},@{days+0.3});
  POP('#pc3 .qm',@{oai1+0.4},2.4); SHAKE(@{oai1+0.45},8);
  PUNCH(@{oai1},1.12,0.5);
  // the whole world rests on it: the card moves to the centre, four icons wire up
  host('C',@{world-0.2},0.8); PUNCH(@{world},1.0,0.5);
  OUT(['#c1t','#c1s','#c1one'],@{world-0.2});
  tl.to(['#pc0','#pc1','#pc2','#pc4','#pc5','#pc6'],{opacity:0,y:60,duration:0.4,stagger:0.03},@{world-0.2});
  tl.to('#pc3',{x:86,y:-200,scale:1.0,duration:0.8,ease:'power3.inOut'},@{world-0.1});
  tl.set('#city',{opacity:1},@{world-0.25});
  ['pw','bank','def','base'].forEach(k=>{ const t0=CITYT[k]; tl.fromTo('#cl_'+k,{opacity:0,y:20},{opacity:1,y:0,duration:0.4,ease:'back.out(2)'},t0+0.4);
    tl.to('#ck_'+k,{opacity:1,duration:0.2},t0+0.3); tl.fromTo('#ck_'+k,{attr:{'stroke-dashoffset':0}},{attr:{'stroke-dashoffset':-180},duration:4,ease:'none'},t0+0.3); });
  tl.to('#pc3 .in',{boxShadow:'0 0 120px rgba(77,141,255,1)',duration:0.3,yoyo:true,repeat:3},@{related});

  // two questions (the film's table of contents)
  SC('#sc3',@{what-0.1});
  ADD('#q1',@{what-0.1},{x:-80,y:0}); ADD('#q2',@{what2},{x:-80,y:0});
  // full screen: 小白也能听懂 / 约会聚餐
  host('F',@{easy-0.2},0.7); PUNCH(@{easy},1.12,0.6);
  tl.to('#fxWarm',{opacity:1,duration:0.5},@{easy-0.2});
  SC('#sc4',@{easy-0.1});
  tl.fromTo('#varRays',{rotation:0},{rotation:30,duration:6,ease:'none'},@{easy-0.2});
  tl.fromTo('#varBoard',{opacity:0,scale:2.2},{opacity:1,scale:1,duration:0.3,ease:'back.out(2.4)'},@{easy-0.1});
  tl.fromTo('#varTitle',{opacity:0,scale:0},{opacity:1,scale:1,duration:0.35,ease:'back.out(3)'},@{easy+0.3});
  ADD('#g1',@{easy+0.5},{y:160,e:'back.out(1.8)'}); ADD('#g2',@{easy+0.7},{y:160,e:'back.out(1.8)'});
  POP('#bub1',@{date},1.3); tl.to('#g1',{y:-14,duration:0.18,yoyo:true,repeat:5},@{date});
  POP('#bub2',@{dinner},1.8); tl.fromTo('#varBig',{opacity:0,scale:2.4},{opacity:1,scale:1,duration:0.26,ease:'power4.in'},@{chat}); SHAKE(@{chat+0.26},18); FLASH(@{chat+0.2});
  tl.to('#varTitle',{opacity:0,duration:0.2},@{chat}); tl.fromTo(['#sp1','#sp2','#sp3'],{opacity:0,scale:0},{opacity:1,scale:1.2,rotation:90,duration:0.4,stagger:0.08,ease:'back.out(3)'},@{chat});
  tl.to('#g2',{y:-30,duration:0.2,yoyo:true,repeat:3},@{chat});
  PUNCH(@{chat},1.0,0.5);

  // ===== 02 P = NP ?  giant type
  tl.set('#gtPNP',{opacity:1},@{isp});
  tl.fromTo('#gp1',{x:-300},{x:-40,duration:4.8,ease:'power1.out'},@{isp}); tl.fromTo('#gp3',{x:200},{x:-60,duration:4.8,ease:'power1.out'},@{isp});
  tl.fromTo('#gp2',{scale:2.2,opacity:0},{scale:1,opacity:1,duration:0.3,ease:'power4.in'},@{isp}); SHAKE(@{isp+0.3},12);
  tl.to('#gp2',{scale:1.08,duration:0.25,yoyo:true,repeat:1},@{neq});
  tl.to('#fxWarm',{opacity:0,duration:0.3},@{lock-0.4});
  host('C',@{lock-0.4},0.6); PUNCH(@{lock-0.4},1.0,0.3);
  tl.to('#gtPNP',{opacity:0,duration:0.3},@{lock-0.35});

  // ===== the lock: checking is fast
  SC('#sc6',@{lock-0.3});
  ADD('#l6t',@{lock-0.2},{y:30});
  ADD('#lockW',@{lock},{y:80,s:0.85});
  tl.fromTo('#slipN',{opacity:0,x:-260,rotation:-30},{opacity:1,x:0,rotation:-8,duration:0.6,ease:'back.out(1.6)'},@{give+0.3});
  tl.to('#slipN',{x:120,y:330,scale:0.4,opacity:0,duration:0.5,ease:'power3.in'},@{input});
  tl.to('#shk',{y:-80,duration:0.35,ease:'back.out(3)'},@{open}); tl.to('#shk',{rotation:-28,duration:0.4,ease:'power2.out'},@{open+0.3});
  tl.to('#lockGlow',{opacity:1,duration:0.3},@{open});
  tl.to('#digits b',{color:'#3DDC97',borderColor:'#3DDC97',duration:0.2},@{open});
  tl.fromTo('#tagFast',{opacity:0,x:-60},{opacity:1,x:0,duration:0.6,ease:E},@{fast-0.3});
  // nobody tells you: brute force
  OUT('#tagFast',@{noone});
  tl.to('#shk',{y:0,rotation:0,duration:0.4,ease:'power3.in'},@{noone});
  tl.to('#lockGlow',{opacity:0,duration:0.3},@{noone});
  tl.to('#digits b',{color:'#DDE6FF',borderColor:'#3A4A70',duration:0.2},@{noone});
  tl.fromTo('#hud6',{opacity:0,scale:1.08},{opacity:1,scale:1,duration:0.5,ease:'power3.out'},@{noone+0.3});
  tl.fromTo('#hud6 .hc',{opacity:0},{opacity:1,duration:0.1,repeat:3,yoyo:true},@{noone+0.3});
  tl.to('#digits b',{color:'#FF9A8C',borderColor:'#FF4A36',duration:0.3},@{pile});
  tl.fromTo('#tagLong',{opacity:0,x:-60},{opacity:1,x:0,duration:0.6,ease:E},@{long-0.1});
  tl.fromTo('#clock',{opacity:0,scale:0.5},{opacity:1,scale:1,duration:0.4,ease:'back.out(2)'},@{long});
  tl.fromTo('#hand',{rotation:0},{rotation:2160,duration:2.4,ease:'power2.in'},@{long});

  // ===== P and NP
  host('R',@{simple-0.3},0.8);
  SC('#sc7',@{simple-0.2});
  ADD('#pnP',@{simple+0.3},{y:80}); ADD('#pnNP',@{simple+0.5},{y:80});
  tl.to('#pnNP',{opacity:0.3,duration:0.3},@{simple+1.2});
  tl.to('#pnP',{borderColor:'#4D8DFF',boxShadow:'0 0 70px rgba(77,141,255,.6)',scale:1.04,duration:0.4},@{pfind-0.3});
  tl.to('#pnP',{opacity:0.3,scale:1,boxShadow:'0 0 0 rgba(0,0,0,0)',duration:0.4},@{np});
  tl.to('#pnNP',{opacity:1,borderColor:'#3DDC97',boxShadow:'0 0 70px rgba(61,220,151,.5)',scale:1.04,duration:0.4},@{np});
  tl.to('#pnP',{opacity:1,duration:0.4},@{check.end});

  // ===== the question as two circles
  host('C',@{vs-1.3},0.8);
  SC('#sc8',@{vs-1.2});
  tl.fromTo('#vNP',{attr:{r:0}},{attr:{r:330},duration:0.9,ease:E},@{vs-1.1}); ADD('#vlNP',@{vs-0.6},{y:20});
  tl.fromTo('#vP',{attr:{r:0}},{attr:{r:130},duration:0.8,ease:E},@{vs-0.6}); ADD('#vlP',@{vs-0.2},{y:20});
  tl.to('#vNP',{attr:{'stroke-width':8},duration:0.3,yoyo:true,repeat:3},@{easycheck});
  tl.to('#vP',{attr:{r:328,cy:590},duration:1.1,ease:'power2.inOut',yoyo:true,repeat:1,repeatDelay:0.3},@{alsoall});
  tl.to('#vlP',{y:-90,duration:1.1,ease:'power2.inOut',yoyo:true,repeat:1,repeatDelay:0.3},@{alsoall});
  POP('#vq',@{alsoall+0.4},2);
  ADD('#opt1',@{findfast},{x:60,y:0}); ADD('#opt2',@{findfast+0.35},{x:60,y:0});

  // ===== 03 ETH: another level
  SC('#sc9',@{other-1.4});
  ADD('#cPNP',@{other-1.3},{x:-60,y:0});
  tl.to('#cPNP',{opacity:0.35,scale:0.9,duration:0.5},@{other});
  tl.fromTo('#cETH',{opacity:0,x:500},{opacity:1,x:0,duration:0.8,ease:E},@{other});
  host('F',@{scary-0.3},0.7); PUNCH(@{scary},1.14,0.5);
  OUT('#cPNP',@{scary-0.3});
  OUT('#cETH',@{scary-0.3},0.2);
  tl.to('#fxSynth',{opacity:1,duration:0.15},@{scary-0.3});
  tl.fromTo('#synGrid',{backgroundPosition:'0px 0px'},{backgroundPosition:'0px 320px',duration:2.2,ease:'none'},@{scary-0.3});
  tl.fromTo('#synSun',{y:120},{y:0,duration:1.2,ease:'power2.out'},@{scary-0.3});
  tl.fromTo('#synTitle',{opacity:0,scale:2.4},{opacity:1,scale:1,duration:0.2,ease:'power4.in'},@{scary-0.1}); FLASH(@{scary+0.1});
  tl.fromTo('#synSign',{opacity:0},{keyframes:[{opacity:1,duration:0.06},{opacity:0,duration:0.06},{opacity:1,duration:0.06},{opacity:0.2,duration:0.05},{opacity:1,duration:0.1}]},@{scary+0.35});
  tl.fromTo('#synPlay',{opacity:0},{opacity:1,duration:0.05},@{scary-0.3});
  tl.to('#synTitle',{keyframes:[{x:-10},{x:8},{x:-4},{x:0}],duration:0.3},@{scary+0.6});
  tl.to('#fxSynth',{opacity:0,duration:0.2},@{plain-0.25});
  // computation explodes with size
  host('O',@{plain-0.2});
  SC('#sc10',@{plain});
  ADD('#chT',@{plain},{y:30});
  ['#bar0','#bar1','#bar2','#bar3'].forEach((b,i)=>{ const t=i===0?@{scale}:i===1?@{scale+0.5}:i===2?@{grow}:@{grow+0.6};
    tl.fromTo(b,{scaleY:0,transformOrigin:'50% 100%'},{scaleY:1,duration:i===3?0.9:0.6,ease:i===3?'power4.in':'back.out(1.6)'},t);
    tl.fromTo('#bv'+i,{opacity:0},{opacity:1,duration:0.3},t+0.4); tl.fromTo('#bl'+i,{opacity:0},{opacity:1,duration:0.3},t); });
  SHAKE(@{grow+1.4},12);
  // keys and locks
  SC('#sc11',@{onekey-0.1});
  DRAW('#oneL',@{onekey+0.5},0.6); POP('#oneOk',@{onekey+1.1},2);
  tl.to('#one',{opacity:0,duration:0.3},@{thousand});
  tl.to('#kT1',{opacity:0,duration:0.2},@{thousand}); tl.fromTo('#kT2',{opacity:0,y:30},{opacity:1,y:0,duration:0.5},@{thousand});
  tl.to('#many',{opacity:1,duration:0.4},@{thousand});
  DRAW('.tg',@{thousand+0.6},0.5,'power1.out',0.035);
  host('F',@{howlong-0.2},0.7); PUNCH(@{howlong},1.14,0.5);
  POP('#qq',@{howlong+0.3},2.4);
  // AI curve
  host('C',@{claim-0.2},0.7); PUNCH(@{claim},1.0,0.4);
  SC('#sc10',@{claim});
  tl.set('#chT',{opacity:0},@{claim});
  tl.to(['#bar0','#bar1','#bar2','#bar3','#bv0','#bv1','#bv2','#bv3'],{opacity:0.3,duration:0.4},@{claim});
  DRAW('#cvOld',@{claim+0.2},0.9); tl.to('#cvOldL',{opacity:1,duration:0.3},@{claim+0.8});
  DRAW('#cvAI',@{faster},1.0); tl.to('#cvAIL',{opacity:1,duration:0.3},@{faster+0.7});
  tl.fromTo('#stampETH',{opacity:0,scale:2.2},{opacity:1,scale:1,duration:0.3,ease:'power4.in'},@{overturn}); SHAKE(@{overturn+0.3},10);
  ADD('#gapTag',@{before},{x:-40,y:0});
  ADD('#stillTag',@{before+0.8},{x:-40,y:0});
  tl.to('#cvAI',{attr:{'stroke-width':11},duration:0.3,yoyo:true,repeat:3},@{before+0.8});
  // not equal to
  host('R',@{notall-0.2},0.8);
  SC('#sc12',@{notall-0.1});
  ADD('#ne1',@{notall},{y:30}); tl.to('#hit1',{scaleX:1,duration:0.35,ease:'power3.out'},@{notall.end-0.2});
  ADD('#ne2',@{notpw-0.1},{y:30});
  ADD('#ml0',@{notpw-0.1},{y:60});
  tl.fromTo('#hammer',{opacity:0,rotation:50},{opacity:1,rotation:50,duration:0.15},@{notpw});
  tl.to('#hammer',{rotation:-35,duration:0.18,ease:'power4.in'},@{notpw+0.35});
  tl.to('#hammer',{rotation:30,duration:0.4,ease:'power2.out'},@{notpw+0.53});
  tl.to('#ml0',{keyframes:[{x:-10},{x:8},{x:-5},{x:0}],duration:0.3},@{notpw+0.53});
  ADD('#safe',@{crack+0.3},{y:20,d:0.5});
  tl.to('#hit2',{scaleX:1,duration:0.35,ease:'power3.out'},@{crack.end-0.6});

  // ===== 04 dominoes
  host('C',@{rel-0.3},0.8);
  SC('#sc13',@{rel-0.2});
  window.__dom={on:@{rel},a1:@{alsofast},b1:@{alsofast+0.55},reset:@{but-0.2},b2:@{but+0.5},wob:@{but+1.2},off:@{why-0.3}};
  SHAKE(@{alsofast+1.25},8);
  ADD('#rule1',@{ethdown},{x:-40,y:0});
  // reset, then knock ETH alone
  tl.to('#rule1',{opacity:0.35,duration:0.3},@{but});
  tl.fromTo('#rule2',{opacity:0,scale:1.5},{opacity:1,scale:1,duration:0.3,ease:'power4.in'},@{notmean}); SHAKE(@{notmean+0.3},10);
  host('F',@{understand-0.2},0.7); PUNCH(@{understand},1.15,0.5);

  // ===== 05 cryptography
  host('C',@{why-0.2},0.8); PUNCH(@{why},1.0,0.4);
  SC('#sc14',@{why-0.1});
  ADD(['#ml1','#ml2','#ml3'],@{why+0.2},{y:80,st:0.12});
  tl.fromTo('#ifTag',{opacity:0,scale:1.3},{opacity:1,scale:1,duration:0.4,ease:'back.out(2)'},@{ifpnp});
  tl.to('#sc14 .sh',{y:-50,duration:0.3,ease:'back.out(3)',stagger:0.15},@{ifpnp+1.2});
  ADD('#relyT',@{rely},{y:20});
  tl.fromTo('#sc14 .ev',{opacity:0,scale:2},{opacity:1,scale:1,duration:0.3,ease:'power4.in',stagger:0.2},@{reeval});

  // ===== 06 the accurate version: back to the seven cards
  host('R',@{accurate-0.3},0.8);
  tl.set(['#pc0','#pc1','#pc2','#pc4','#pc5','#pc6'],{y:0},@{accurate-0.4});
  tl.set(['#city','#c1lines'],{opacity:0},@{accurate-0.4});
  SC('#sc1',@{accurate-0.2});
  tl.to(['#pc0','#pc1','#pc2','#pc4','#pc5','#pc6'],{opacity:0.35,duration:0.5,stagger:0.04},@{accurate-0.2});
  tl.to('#pc3',{x:0,y:10,scale:1.3,duration:0.8,ease:'power3.inOut'},@{accurate-0.2});
  ADD('#c1t',@{accurate},{y:30});
  tl.set('#ethChip',{left:100,top:660},0); tl.set('#noAns',{left:100,top:800},0);
  ADD('#ethChip',@{important},{x:-50,y:0});
  ADD('#noAns',@{noanswer-0.3},{x:-50,y:0});
  tl.to('#pc3 .qm',{scale:1.5,duration:0.3,yoyo:true,repeat:3},@{noanswer});
  // recap
  host('C',@{sofar-0.2},0.8);
  SC('#sc16',@{sofar});
  ADD('#s16t',@{sofar},{y:30}); ADD('#s16e',@{sofar+0.2},{y:20});
  tl.fromTo('#rc1',{opacity:0,x:-700},{opacity:1,x:0,duration:0.7,ease:'power3.out'},@{three});
  tl.fromTo('#rc2',{opacity:0,y:700},{opacity:1,y:0,duration:0.7,ease:'power3.out'},@{three+0.5});
  tl.fromTo('#rc3',{opacity:0,x:700},{opacity:1,x:0,duration:0.7,ease:'power3.out'},@{three+1.0});
  // marketing accounts
  host('F',@{said-0.2},0.7);
  tl.to('#fxKraft',{opacity:1,duration:0.3},@{said-0.2});
  SC('#sc17',@{said});
  ['#cp1','#cp2','#cp3'].forEach((c,i)=>tl.fromTo(c,{opacity:0,y:-600,x:(i%2?60:-60)},{opacity:1,y:0,x:0,duration:0.42,ease:'steps(5)'},@{said+0.1}+i*0.5));
  tl.to('#mark',{strokeDashoffset:0,duration:0.6,ease:'steps(8)'},@{fool-0.2});
  tl.fromTo('#stampF',{opacity:0,scale:2.4},{opacity:1,scale:1,duration:0.26,ease:'power4.in'},@{mkt-0.1}); SHAKE(@{mkt+0.16},16); FLASH(@{mkt+0.1});
  tl.fromTo('#ransom .rz',{opacity:0,y:-60,rotation:0},{opacity:1,y:0,rotation:(i)=>[-6,4,-3,7,-5,3,-4][i],duration:0.18,ease:'steps(3)',stagger:0.09},@{fool});
  PUNCH(@{fool},1.15,0.5);

  // per-frame text: chapter, timecode, lock wheels, try counter, = / ≠
  const hpct=$('hpct'), hbar=$('hbar');
  const blo=x=>{x=Math.max(0,Math.min(1,x)); const c1=1.6,c3=c1+1; return 1+c3*Math.pow(x-1,3)+c1*Math.pow(x-1,2);};
  function paintCity(t){ bEls.forEach(({b,L,R,T,win})=>{ const t0=CITYT[b[5]]; const h=Math.max(0.001,b[4]*blo((t-t0)/0.7)); const on=t>=t0;
      const [x,y,w,d]=b; L.setAttribute('points',pts([iso(x,y+d,0),iso(x+w,y+d,0),iso(x+w,y+d,h),iso(x,y+d,h)])); R.setAttribute('points',pts([iso(x+w,y,0),iso(x+w,y+d,0),iso(x+w,y+d,h),iso(x+w,y,h)]));
      T.setAttribute('points',pts([iso(x,y,h),iso(x+w,y,h),iso(x+w,y+d,h),iso(x,y+d,h)])); L.parentNode.setAttribute('opacity',on?1:0);
      const lit=b[6]&&t>=t0+0.35; T.setAttribute('fill',lit?'#4D8DFF':'#4A5A9A'); T.setAttribute('stroke',lit?'#DDE8FF':'#7C8FD0'); T.style.filter=lit?'drop-shadow(0 0 16px rgba(77,141,255,.95))':'';
      win.forEach(([c,wx,wy,wz],i)=>{ const q=iso(wx,wy,Math.min(wz,h)); c.setAttribute('cx',q[0]); c.setAttribute('cy',q[1]); c.setAttribute('opacity',(h>wz+0.1&&t>t0+0.5+i*0.04)?0.9:0); }); }); }
  window.__gal={on:@{noone+0.3},off:@{simple-0.3},br:@{noone+0.8},bre:@{simple}};
  const chapEl=$('chap'), tcEl=$('tc'), LK=[0,1,2,3].map(i=>$('lk'+i)), cnt=$('tryCount'), eqs=$('eqs');
  const IN=@{input+0.1}, OPN=@{open-0.05}, NO=@{noone}, BR=@{noone+0.8}, BRE=@{simple}, NEQ=@{neq}, ENDG=@{lock};
  tl.to({},{duration:DUR,onUpdate(){ const t=tl.time(); let k=0; CH.forEach((c,i)=>{if(t>=c[0])k=i;});
    chapEl.textContent='// '+CH[k][1];
    const s=Math.floor(t), f=Math.floor((t-s)*30); tcEl.textContent='00:'+String(Math.floor(s/60)).padStart(2,'0')+':'+String(s%60).padStart(2,'0')+':'+String(f).padStart(2,'0');
    let code='0000';
    if(t>=IN&&t<NO){ code=''; const tgt='3815'; for(let i=0;i<4;i++){ const done=IN+(OPN-IN)*(i+1)/4; code+=t>=done?tgt[i]:String(Math.floor(t*24+i*3)%10); } }
    let n=0; if(t>=BR&&t<BRE){ const p=(t-BR); n=Math.floor(p*p*180+p*40); code=pad4(n); }
    if(t>=BRE) n=Math.floor((BRE-BR)*(BRE-BR)*180+(BRE-BR)*40);
    hpct.textContent=(n/100).toFixed(1)+'%'; hbar.style.transform='scaleX('+(n/10000).toFixed(4)+')';
    paintCity(t);
    LK.forEach((el,i)=>{ el.textContent=code[i]; });
    cnt.textContent=n.toLocaleString('en-US');
    eqs.textContent=(t>=NEQ&&t<ENDG&&Math.floor((t-NEQ)/0.3)%2===1)?'≠':'=';
  }},0);

  window.__bursts=[[@{onlyone+0.1},134,391,0x3ddc97],[@{open},420,500,0x3ddc97],[@{overturn},520,230,0xff4a36],[@{alsofast+0.55},520,640,0x8fb8ff],[@{alsofast+1.25},760,860,0x8fb8ff],[@{but+1.2},760,860,0x8fb8ff],[@{mkt-0.1},780,520,0xff4a36],[@{chat},560,520,0xffe45c]];
  const MB='{"samplesPerFrame":8,"shutterAngle":360,"shutterPhase":-180}';
  document.querySelectorAll('.qcard, .opt, .rc, .clip2')
    .forEach(el=>{ if(!window.__draft) el.setAttribute('data-hf-motion-blur',MB); });
  window.__timelines["main"]=tl;
})();
</script>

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
const dotT=(()=>{const c=document.createElement('canvas');c.width=c.height=32;const g=c.getContext('2d');const gr=g.createRadialGradient(16,16,0,16,16,16);gr.addColorStop(0,'rgba(255,255,255,1)');gr.addColorStop(1,'rgba(255,255,255,0)');g.fillStyle=gr;g.fillRect(0,0,32,32);return new THREE.CanvasTexture(c);})();
const N=420, pos=new Float32Array(N*3), base=[];
for(let i=0;i<N;i++){ base.push([(rnd()-.5)*22,rnd()*6,-2-rnd()*16,rnd()*6.28]); }
const pg=new THREE.BufferGeometry(); pg.setAttribute('position',new THREE.BufferAttribute(pos,3));
const dust=new THREE.Points(pg,new THREE.PointsMaterial({size:0.05,map:dotT,transparent:true,opacity:0.55,color:0xaabbdd,depthWrite:false}));
sc.add(dust);

// gold dust: bursts out of the cards when the prize money appears, then drifts
const GN=260, gpos=new Float32Array(GN*3), gb=[]; for(let i=0;i<GN;i++) gb.push([rnd()*6.28,rnd(),rnd(),rnd()]);
const gg=new THREE.BufferGeometry(); gg.setAttribute('position',new THREE.BufferAttribute(gpos,3));
const gold=new THREE.Points(gg,new THREE.PointsMaterial({size:0.09,map:dotT,transparent:true,opacity:0,color:0xffc04d,depthWrite:false,blending:THREE.AdditiveBlending}));
const goldG=new THREE.Group(); goldG.position.set(-1.6,0.2,-8); cam.add(goldG); goldG.add(gold);
cam.layers.enable(1); goldG.traverse(o=>o.layers.set(1));
const GT=window.__gold||{on:1.2,off:6};

// screen pixel → camera-attached group coords at depth d
const SP=(px,py,d)=>{ const h=2*d*Math.tan(17*Math.PI/180), w=h*1920/1080; return [(px/1920-0.5)*w,(0.5-py/1080)*h,-d]; };

// 10,000 possible passwords as a galaxy; tried ones turn red (brute force)
const GL=window.__gal||{on:-9,off:-9,br:0,bre:0};
const NG=10000, galPos=new Float32Array(NG*3), galCol=new Float32Array(NG*3), galRank=new Float32Array(NG), galBase=[];
for(let i=0;i<NG;i++){ const r=2.0*Math.sqrt(rnd()), arm=Math.floor(rnd()*3)*2.094, a=arm+r*2.4+(rnd()-0.5)*0.9;
  galPos[i*3]=Math.cos(a)*r; galPos[i*3+1]=(rnd()-0.5)*0.18*(1.2-r/2.0); galPos[i*3+2]=Math.sin(a)*r; galRank[i]=rnd(); galBase.push(0.35+rnd()*0.65); }
const galG=new THREE.BufferGeometry(); galG.setAttribute('position',new THREE.BufferAttribute(galPos,3)); galG.setAttribute('color',new THREE.BufferAttribute(galCol,3));
const galM=new THREE.PointsMaterial({size:0.045,map:dotT,transparent:true,opacity:0,vertexColors:true,depthWrite:false,blending:THREE.AdditiveBlending});
const galaxy=new THREE.Points(galG,galM); const galIn=new THREE.Group(); galIn.add(galaxy);
const galOut=new THREE.Group(); galOut.add(galIn); galOut.position.set(...SP(1130,560,9)); galOut.rotation.x=0.95; cam.add(galOut);

// 3D dominoes: P = NP knocks ETH over; ETH falling alone leaves P = NP standing
const DM=window.__dom||{on:-9,off:-9};
function labelTex(txt,bg,fg){ const c=document.createElement('canvas'); c.width=256; c.height=700; const g=c.getContext('2d'); g.fillStyle=bg; g.fillRect(0,0,256,700);
  g.save(); g.translate(128,350); g.rotate(-Math.PI/2); g.fillStyle=fg; g.font='800 120px Geist, sans-serif'; g.textAlign='center'; g.textBaseline='middle'; g.fillText(txt,0,0); g.restore();
  const t=new THREE.CanvasTexture(c); t.colorSpace=THREE.SRGBColorSpace; return t; }
const domG=new THREE.Group(); const dp=SP(560,880,8); domG.position.set(dp[0],dp[1],dp[2]); domG.rotation.set(0.18,-0.42,0); cam.add(domG);
function domino(x,txt,col,emi){ const piv=new THREE.Group(); piv.position.x=x; domG.add(piv);
  const geo=new THREE.BoxGeometry(0.62,1.7,0.24); geo.translate(-0.31,0.85,0); // pivot on the bottom-right edge so it tips to the right
  const side=new THREE.MeshPhysicalMaterial({color:col,emissive:col,emissiveIntensity:emi,metalness:0.5,roughness:0.25,clearcoat:1,envMap:ENV,envMapIntensity:1.2});
  const face=new THREE.MeshPhysicalMaterial({map:labelTex(txt,'#'+new THREE.Color(col).getHexString(),'#ffffff'),emissive:0xffffff,emissiveMap:labelTex(txt,'#000000','#9fc4ff'),emissiveIntensity:0.6,metalness:0.3,roughness:0.3,clearcoat:1,envMap:ENV,envMapIntensity:0.8});
  const mesh=new THREE.Mesh(geo,[side,side,side,side,face,side]); piv.add(mesh);
  const e=new THREE.LineSegments(new THREE.EdgesGeometry(geo),new THREE.LineBasicMaterial({color:0xcfe0ff})); piv.add(e);
  return piv; }
const dA=domino(-0.45,'P = NP',0x2a5fe0,0.35), dB=domino(0.55,'ETH',0x2b3346,0.05);
const domL=new THREE.PointLight(0x9cc0ff,6,8); domL.position.set(-0.5,2.2,1.6); domG.add(domL);
const domFloor=new THREE.Mesh(new THREE.PlaneGeometry(6,2.4),new THREE.MeshBasicMaterial({color:0x4d8dff,transparent:true,opacity:0.08})); domFloor.rotation.x=-Math.PI/2; domFloor.position.set(0,0,0); domG.add(domFloor);

// particle bursts
const BU=(window.__bursts||[]).map(([t0,px,py,col])=>{ const n=140, p=new Float32Array(n*3), v=[]; for(let i=0;i<n;i++){ const a=rnd()*6.283, b=(rnd()-0.5)*2; v.push([Math.cos(a)*(0.6+rnd()*1.8),Math.sin(a)*(0.6+rnd()*1.8)+0.6,b]); }
  const g=new THREE.BufferGeometry(); g.setAttribute('position',new THREE.BufferAttribute(p,3));
  const pt=new THREE.Points(g,new THREE.PointsMaterial({size:0.07,map:dotT,transparent:true,opacity:0,color:col,depthWrite:false,blending:THREE.AdditiveBlending}));
  const grp=new THREE.Group(); grp.position.set(...SP(px,py,8)); grp.add(pt); cam.add(grp); return {t0,p,v,g,pt,n}; });
[galOut,domG].concat(BU.map(b=>b.pt.parent)).forEach(g=>g.traverse(o=>o.layers.set(1)));

const comp=new EffectComposer(r); comp.setPixelRatio(1); comp.setSize(1920,1080);
comp.addPass(new RenderPass(sc,cam));
const bokeh=new BokehPass(sc,cam,{focus:8.0,aperture:0.0012,maxblur:0.0035}); if(!window.__draft) comp.addPass(bokeh);
const bloom=new UnrealBloomPass(new THREE.Vector2(1920,1080),0.85,0.55,0.22); comp.addPass(bloom);
comp.addPass(new OutputPass());

const CH=window.__chapters||[0];
const camX=[0.6,-0.4,0.9,-0.6,0.5,-0.3,0.8,-0.5,0.4,0.0];
function renderAt(t){
  const k=eo(t/2.6);
  let cx=camX[0], target=0;
  for(let i=0;i<CH.length;i++){ if(t>=CH[i]) target=i; }
  if(target>0){ const p=eio((t-CH[target])/1.6); cx=camX[target-1]+(camX[target]-camX[target-1])*p; }
  cam.position.set(cx+Math.sin(t*0.05)*0.35, 1.75+(1-k)*1.1+Math.sin(t*0.04)*0.08, 9.2+(1-k)*7.5);
  cam.lookAt(cx*0.4, 1.9-(1-k)*0.4, -10);
  let pulse=0; for(const c of CH){ const d=t-c; if(d>=0&&d<0.9) pulse=Math.max(pulse,Math.sin(d/0.9*Math.PI)*0.35); }
  panels.forEach((p,i)=>{
    const d=t-p.on; let b=0;
    if(d>0){ b=p.lvl*(d<0.32?(0.5+0.5*Math.sin(d*90+i)):1)*eo(d/0.25); b*=1+0.12*Math.sin(t*0.6+p.ph)+pulse; }
    p.scr.material.color.setScalar(b);
    if(p.edge){ p.edge.material.color.copy(ACC).multiplyScalar(d>0?(0.9+pulse*1.5)*eo(d/0.3):0); }
  });
  const ga=t-GT.on; gold.material.opacity=ga>0?0.95*clamp(ga/0.2)*(1-clamp((t-GT.off)/0.8)):0;
  for(let i=0;i<GN;i++){ const [a,b,c,d]=gb[i]; const sp=eo(Math.max(0,ga)/1.4)*(1.5+b*3.5);
    gpos[i*3]=Math.cos(a)*sp*1.4; gpos[i*3+1]=Math.sin(a)*sp*0.7-Math.max(0,ga)*0.08+Math.sin(t*0.7+d*6)*0.05; gpos[i*3+2]=(c-0.5)*2; }
  gg.attributes.position.needsUpdate=true;
  for(let i=0;i<N;i++){ const [x,y,z,ph]=base[i]; pos[i*3]=x+Math.sin(t*0.13+ph)*0.4; pos[i*3+1]=(y+t*0.05+ph)%6; pos[i*3+2]=z+Math.cos(t*0.1+ph)*0.3; }
  pg.attributes.position.needsUpdate=true;

  // galaxy
  { const on=t>GL.on-0.2 && t<GL.off+0.6; galaxy.visible=on;
    if(on){ galM.opacity=clamp((t-GL.on)/0.6)*(1-clamp((t-GL.off)/0.5)); galIn.rotation.y=t*0.12; galOut.scale.setScalar(0.85+0.15*eo((t-GL.on)/1.2));
      const p=Math.max(0,Math.min(t,GL.bre)-GL.br); const n=(t>=GL.br)?Math.floor(p*p*180+p*40):0; const f=n/10000;
      for(let i=0;i<NG;i++){ const b=galBase[i]; if(galRank[i]<f){ galCol[i*3]=1.0*b+0.3; galCol[i*3+1]=0.25*b; galCol[i*3+2]=0.2*b; } else { galCol[i*3]=0.25*b; galCol[i*3+1]=0.42*b; galCol[i*3+2]=0.95*b; } }
      galG.attributes.color.needsUpdate=true; } }
  // dominoes
  { const on=t>DM.on-0.1 && t<DM.off+0.5; domG.visible=on;
    if(on){ const s=ebk((t-DM.on)/0.8)*(1-clamp((t-DM.off)/0.4)); domG.scale.setScalar(Math.max(0.001,s));
      const ein=x=>{x=clamp(x);return x*x;}; let a=0,b=0;
      if(t<DM.reset){ a=-0.23*ein((t-DM.a1)/0.55); if(t>DM.b1){ a=-0.23-0.69*ein((t-DM.b1)/0.6); b=-1.47*ein((t-DM.b1)/0.7); } }
      else { const r=eio((t-DM.reset)/0.5); a=(-0.92)*(1-r); b=(-1.47)*(1-r);
        if(t>DM.b2) b=-1.47*ein((t-DM.b2)/0.7);
        if(t>DM.wob) a=0.05*Math.sin((t-DM.wob)*18)*Math.exp(-(t-DM.wob)*4); }
      dA.rotation.z=a; dB.rotation.z=b; domG.rotation.y=-0.42+Math.sin(t*0.3)*0.04; } }
  // bursts
  BU.forEach(B=>{ const d=t-B.t0; const on=d>0&&d<1.6; B.pt.visible=on; if(!on) return; B.pt.material.opacity=1-clamp(d/1.5);
    const k=eo(d/0.9); for(let i=0;i<B.n;i++){ const v=B.v[i]; B.p[i*3]=v[0]*k; B.p[i*3+1]=v[1]*k-d*d*0.9; B.p[i*3+2]=v[2]*k; } B.g.attributes.position.needsUpdate=true; });
  comp.render();
}
window.addEventListener('hf-seek',(e)=>renderAt(e.detail.time));
renderAt(window.__hfThreeTime||0);
</script>
</body>
</html>
