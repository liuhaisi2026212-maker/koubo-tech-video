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
