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
