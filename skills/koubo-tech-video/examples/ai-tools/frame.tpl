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
#dock { position:absolute; left:640px; top:22px; z-index:7; display:flex; gap:14px; opacity:0; }
.dk { display:flex; align-items:center; gap:10px; padding:10px 18px; border-radius:14px; background:rgba(16,22,48,.82); border:1.5px solid rgba(255,255,255,.16); color:#fff; font-weight:800; font-size:24px; white-space:nowrap; box-shadow:0 10px 30px rgba(0,0,0,.35); }
.dk i { width:14px; height:14px; border-radius:50%; display:block; } .dk small { font-weight:600; font-size:16px; color:#9FB4FF; }
.glass { border-color: rgba(127,178,255,.55) !important; box-shadow: 0 0 0 1px rgba(127,178,255,.25), 0 0 28px rgba(47,107,255,.45), 0 40px 90px rgba(0,0,0,.5), inset 0 1px 0 rgba(255,255,255,.25) !important; }
.hd { text-shadow: 0 0 28px rgba(110,155,255,.35); }
/* captions */
.cap { position:absolute; left:0; right:0; bottom:58px; z-index:6; display:flex; justify-content:center; }
.cap span.t { display:inline-block; max-width:1500px; padding:8px 26px; border-radius:12px; background:rgba(8,10,20,.62); color:#fff; font-weight:700; font-size:40px; line-height:1.25; letter-spacing:1px; }
.cap em { font-style:normal; color:var(--hl); }
/* host */
#hostwrap { position:absolute; left:0; top:0; width:1080px; height:1920px; z-index:3; transform-origin:0 0; }
#frame { position:absolute; inset:0; border-radius:44px; overflow:hidden; background:#111; box-shadow:0 0 0 7px #7FB2FF, 0 0 40px 10px rgba(47,107,255,.9), 0 0 140px 40px rgba(47,107,255,.45), 0 60px 120px rgba(0,0,0,.45); }
#host { width:100%; height:100%; display:block; object-fit:cover; }
#ring { position:absolute; left:140px; top:320px; width:800px; height:800px; border-radius:50%; box-sizing:border-box; border:20px solid rgba(255,255,255,.92); box-shadow:0 0 0 14px rgba(47,107,255,.55), 0 30px 80px rgba(0,0,0,.5); opacity:0; }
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
<div id="root" data-composition-id="main" data-start="0" data-width="1920" data-height="1080" data-duration="148.03">

  <div id="bgD" class="bg dark"><canvas id="bg3d" width="1920" height="1080" style="position:absolute;inset:0;width:1920px;height:1080px;"></canvas><div id="stage" style="display:none"><div id="glowA"></div><div id="glowB"></div><div id="floor"></div><div id="floorFade"></div></div></div>
  <div id="bgL" class="bg light" style="opacity:0"></div>
  <div id="grain" class="grain"></div>

  <audio id="vo" src="assets/vo.m4a" data-start="0" data-duration="148.03" data-track-index="9" data-volume="1"></audio>

  <div id="hostwrap"><div id="frame"><video id="host" class="clip" src="assets/host.mp4" muted playsinline data-start="0" data-duration="148.03" data-track-index="3"></video>
    <div class="fr-top"><span>CAM 01 · 柳爷不迷糊</span><span><i></i>REC</span></div></div><div id="ring"></div></div>

<!--SCENE_HTML-->
  <div id="dock"><div class="dk" id="dk0"><i style="background:#3D7BFF"></i>豆包<small>手机 · 随身</small></div><div class="dk" id="dk1"><i style="background:#10A37F"></i>Codex<small>电脑 · 自动化</small></div><div class="dk" id="dk2"><i style="background:#FF4A2E"></i>Grok Bot<small>云电脑 · 不占机</small></div><div class="dk" id="dk3"><i style="background:#FFD93B"></i>反重力<small>油管 · 梳理</small></div></div>
  <div id="sweep"></div><div id="chap">01 · 钩子</div><div id="tc">00:00:00</div><div id="prog"></div>
  <!--CAPTIONS-->
</div>

<script>
(function(){
  // static generated pieces


  const tl=gsap.timeline({paused:true});
  const E='power3.out';
  const IN=(s,t,o={})=>tl.fromTo(s,{opacity:0,y:o.y??50,scale:o.s??1},{opacity:1,y:0,scale:1,duration:o.d??0.55,ease:o.e??E},t);
  const OUT=(s,t,d=0.3)=>tl.to(s,{opacity:0,duration:d,ease:'power2.in'},t);
  const COUNT=(id,to,t,d=1.4,dec=0)=>{const el=document.getElementById(id);const o={v:0};tl.fromTo(o,{v:0},{v:to,duration:d,ease:'power2.out',onUpdate:()=>{el.textContent=o.v.toFixed(dec).replace(/\B(?=(\d{3})+(?!\d))/g,',');}},t);};

  // host placements
  const H={full:{zIndex:3,x:701,y:24,scale:0.48,opacity:1,rotationY:0}, stage:{zIndex:3,x:96,y:80,scale:0.48,opacity:1,rotationY:0}, big:{zIndex:3,x:96,y:62,scale:0.52,opacity:1,rotationY:0}, right:{zIndex:3,x:1370,y:110,scale:0.45,opacity:1,rotationY:0}, left:{zIndex:3,x:64,y:110,scale:0.45,opacity:1,rotationY:0}, pip:{x:1504,y:-88,scale:0.4,opacity:1,rotationY:0,zIndex:6}};
  let hostMode='stage';
  const BIG='circle(1500px at 540px 720px)', SMALL='circle(400px at 540px 720px)';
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
  gsap.set('#hostwrap',{...H.stage,transformPerspective:2600});
  // chrome
  const chapEl=document.getElementById('chap'); const chapT=[]; const CHAP=(t,n)=>chapT.push([t,n]);
  const tcEl=document.getElementById('tc'); const clock={t:0};
  tl.fromTo(clock,{t:0},{t:148.03,duration:148.03,ease:'none',onUpdate:()=>{const t=clock.t; const f=Math.floor((t%1)*30); const sec=Math.floor(t); tcEl.textContent='00:'+String(Math.floor(sec/60)).padStart(2,'0')+':'+String(sec%60).padStart(2,'0')+':'+String(f).padStart(2,'0'); let c=chapT[0][1]; for(const [a,n] of chapT){ if(t>=a) c=n; } chapEl.textContent=c;}},0);
  tl.fromTo('#prog',{scaleX:0},{scaleX:1,duration:148.03,ease:'none'},0);

  const SWEEP=t=>{tl.fromTo('#sweep',{x:-400,opacity:0,skewX:-18},{x:2200,opacity:1,skewX:-18,duration:0.45,ease:'power2.inOut'},t-0.22); tl.to('#sweep',{opacity:0,duration:0.05},t+0.24);};
  const DOCK=(k,t)=>{for(let i=0;i<4;i++){tl.to('#dk'+i,{opacity:(k<0||k===i)?1:0.35,scale:k===i?1.12:1,borderColor:k===i?'rgba(255,217,59,.9)':'rgba(255,255,255,.16)',duration:0.4,ease:'power2.out'},t);}};
  const MODE=(m,t)=>tl.to('#bgL',{opacity:m==='light'?1:0,duration:0.3},t);


<!--SCENE_JS-->
  // stage life
  tl.fromTo('#floor',{rotationX:72,y:0,transformPerspective:900},{rotationX:72,y:120,transformPerspective:900,duration:148.03,ease:'none'},0);
  tl.fromTo('#glowA',{x:0,y:0},{x:-260,y:60,duration:148.03,ease:'sine.inOut'},0);

  window.__timelines = window.__timelines || {};
  window.__timelines["main"]=tl;
})();
</script>

<script type="importmap">{"imports":{"three":"./assets/three/three.module.js","three/addons/":"./assets/three/addons/"}}</script>
<script type="module">
import * as THREE from "three";
const W=(a,b)=>{let t=a>>>0;return()=>{t+=0x6D2B79F5;let r=Math.imul(t^t>>>15,1|t);r^=r+Math.imul(r^r>>>7,61|r);return((r^r>>>14)>>>0)/4294967296;};};
const clamp=(x)=>Math.max(0,Math.min(1,x)); const eo=(x)=>1-Math.pow(1-clamp(x),3); const eio=(x)=>{x=clamp(x);return x<.5?4*x*x*x:1-Math.pow(-2*x+2,3)/2;};
function dotTex(){const c=document.createElement('canvas');c.width=c.height=64;const g=c.getContext('2d');const gr=g.createRadialGradient(32,32,0,32,32,32);gr.addColorStop(0,'rgba(255,255,255,1)');gr.addColorStop(.55,'rgba(255,255,255,1)');gr.addColorStop(.7,'rgba(255,255,255,.0)');g.fillStyle=gr;g.fillRect(0,0,64,64);const t=new THREE.CanvasTexture(c);return t;}
function glowTex(){const c=document.createElement('canvas');c.width=c.height=64;const g=c.getContext('2d');const gr=g.createRadialGradient(32,32,0,32,32,32);gr.addColorStop(0,'rgba(255,255,255,1)');gr.addColorStop(.25,'rgba(255,255,255,.8)');gr.addColorStop(1,'rgba(255,255,255,0)');g.fillStyle=gr;g.fillRect(0,0,64,64);return new THREE.CanvasTexture(c);}
const DOT=dotTex(), GLOW=glowTex();

const HF=[];
import { EffectComposer } from 'three/addons/postprocessing/EffectComposer.js';
import { RenderPass } from 'three/addons/postprocessing/RenderPass.js';
import { UnrealBloomPass } from 'three/addons/postprocessing/UnrealBloomPass.js';
import { OutputPass } from 'three/addons/postprocessing/OutputPass.js';
/* ---------- neon stage: dark glossy floor, glowing rings, light pillars, bloom ---------- */
{
  const r=new THREE.WebGLRenderer({canvas:document.getElementById('bg3d'),antialias:true,preserveDrawingBuffer:true});
  r.setPixelRatio(1); r.setSize(1920,1080,false); r.toneMapping=THREE.ACESFilmicToneMapping;
  const sc=new THREE.Scene(); sc.background=new THREE.Color(0x03050c); sc.fog=new THREE.Fog(0x03050c,12,46);
  const cam=new THREE.PerspectiveCamera(38,1920/1080,0.1,200);
  const floor=new THREE.Mesh(new THREE.PlaneGeometry(120,120),new THREE.MeshStandardMaterial({color:0x070b18,metalness:0.85,roughness:0.32}));
  floor.rotation.x=-Math.PI/2; sc.add(floor);
  const grid=new THREE.GridHelper(120,120,0x16306e,0x0b1838); grid.position.y=0.005; grid.material.transparent=true; grid.material.opacity=.35; sc.add(grid);
  const glow=(c)=>new THREE.MeshBasicMaterial({color:c});
  const rings=[[3.4,0x2f6bff,0.045],[4.9,0x5ad1ff,0.03],[6.6,0x2f6bff,0.02]].map(([rad,c,w])=>{const m=new THREE.Mesh(new THREE.TorusGeometry(rad,w,8,240),glow(c)); m.rotation.x=Math.PI/2; m.position.set(2.4,0.02,-7); sc.add(m); return m;});
  const arc=new THREE.Mesh(new THREE.TorusGeometry(4.1,0.06,8,200,Math.PI*0.6),glow(0xbfe0ff)); arc.rotation.x=Math.PI/2; arc.position.set(2.4,0.03,-7); sc.add(arc);
  const pillars=[]; for(let i=0;i<9;i++){const h=5+((i*37)%5); const m=new THREE.Mesh(new THREE.BoxGeometry(0.06,h,0.06),glow(i%3?0x2f6bff:0x5ad1ff)); m.position.set(-14+i*3.6,h/2,-18-(i%2)*4); sc.add(m); pillars.push(m);}
  const strip=new THREE.Mesh(new THREE.BoxGeometry(60,0.05,0.05),glow(0x2f6bff)); strip.position.set(0,6.5,-22); sc.add(strip);
  const pl=new THREE.PointLight(0x2f6bff,60,30); pl.position.set(2.4,2.5,-6); sc.add(pl);
  sc.add(new THREE.AmbientLight(0x223366,0.6));
  const comp=new EffectComposer(r); comp.setPixelRatio(1); comp.setSize(1920,1080);
  comp.addPass(new RenderPass(sc,cam));
  comp.addPass(new UnrealBloomPass(new THREE.Vector2(1920,1080),1.0,0.6,0.15));
  comp.addPass(new OutputPass());
  HF.push(t=>{
    cam.position.set(Math.sin(t*0.045)*2.2+1.0,2.3+Math.sin(t*0.03)*0.3,7.5); cam.lookAt(1.6,1.1,-7);
    rings.forEach((m,i)=>{m.rotation.z=t*(0.12+i*0.05)*(i%2?-1:1); m.scale.setScalar(1+0.02*Math.sin(t*1.3+i));});
    arc.rotation.z=-t*0.6;
    pillars.forEach((m,i)=>{m.material.color.setHSL(0.6+0.02*Math.sin(t+i),1,0.45+0.15*Math.sin(t*1.7+i*1.3));});
    comp.render();
  });
}
<!--SCENE_THREE-->
function renderAt(t){ for(const f of HF) f(t); }
window.addEventListener('hf-seek',(e)=>renderAt(e.detail.time));
renderAt(window.__hfThreeTime||0);
</script>
</body>
</html>
