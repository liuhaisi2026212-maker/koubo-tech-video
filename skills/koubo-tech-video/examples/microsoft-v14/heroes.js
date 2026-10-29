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
  const m=new THREE.ShaderMaterial({transparent:true,depthWrite:false,uniforms:{map:{value:tex},litColor:{value:new THREE.Color(litColor)},fade:{value:1}},
    vertexShader:`attribute vec2 cell; attribute float tint; attribute float lit; varying vec2 vUv; varying vec2 vLoc; varying float vTint; varying float vLit;
      void main(){ vLoc=uv; vUv=(vec2(uv.x,1.0-uv.y)+cell)/8.0; vUv.y=1.0-vUv.y; vTint=tint; vLit=lit; gl_Position=projectionMatrix*modelViewMatrix*instanceMatrix*vec4(position,1.0); }`,
    fragmentShader:`uniform sampler2D map; uniform vec3 litColor; uniform float fade; varying vec2 vUv; varying vec2 vLoc; varying float vTint; varying float vLit;
      void main(){ vec4 c=texture2D(map,vUv); float e=min(min(vLoc.x,1.0-vLoc.x)*1.78,min(vLoc.y,1.0-vLoc.y));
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
    const p=sm((t-A0)/2.8), z=-(1.55+Math.pow(p,2.2)*58);
    wallG.position.set(0,0,z); wallG.rotation.set(-0.05*p,0.08*p,0);
    const R=0.6+Math.pow(p,1.6)*40, q=clamp((t-HR.quarter+0.1)/0.5);
    const vis=Math.max(...[1]); const leftEdge=-Math.abs(z)*0.5435*1.0;
    for(let i=0;i<WN;i++){ const [x,y,d]=wpos[i]; const s=i===0?1:sm((R-d)/1.4);
      dummy.position.set(x,y,0); dummy.scale.setScalar(Math.max(0.0001,s)); dummy.rotation.set(0,0,0); dummy.updateMatrix(); wall.mesh.setMatrixAt(i,dummy.matrix);
      const inQ = x < leftEdge*0.5; // left quarter of the visible width
      wall.tint[i]=s<0.01?0:(1-q)*0.95+q*(inQ?1.15:0.18); wall.lit[i]=q*(inQ?1:0); }
    const [vx,vy]=wpos[VIDX]; wallVid.position.set(vx,vy,0.001); wallVid.scale.setScalar(sm((R-wpos[VIDX][2])/1.4)+0.0001); wallVid.material.opacity=1-q*0.75;
    wall.m.uniforms.fade.value=1-clamp((t-A1)/0.5); wallVid.material.opacity*=wall.m.uniforms.fade.value;
  } else {
    // 15x9 wall at mid distance; tiles flip into chips, only the presenter's tile stays
    wallG.position.set(0,0,-11.5); wallG.rotation.set(0,0,0);
    const fl=HR.replaced;
    for(let i=0;i<WN;i++){ const [x,y,d]=wpos[i]; const inside=Math.abs(x)<12.5 && Math.abs(y)<7.2;
      const k=((i*37)%97)/97, f=clamp((t-fl-k*0.9)/0.35), ang=f*Math.PI;
      dummy.position.set(x,y,0); dummy.rotation.set(0,ang,0); dummy.scale.setScalar(inside? sm((t-D0)/0.6+ (1-d/14)) : 0.0001); dummy.updateMatrix(); wall.mesh.setMatrixAt(i,dummy.matrix);
      const chip = f>0.5; const cc= chip?63:(i===0?wcell[5]:wcell[i]);
      wall.cell[i*2]=cc%8; wall.cell[i*2+1]=Math.floor(cc/8);
      wall.tint[i]=inside?(chip?1.0:0.85):0; wall.lit[i]=chip?0.0:0; }
    wall.g.attributes.cell.needsUpdate=true;
    const glow=clamp((t-fl-0.9)/0.5);
    const [vx,vy]=wpos[VIDX]; wallVid.position.set(vx,vy,0.01); wallVid.scale.setScalar(1+glow*0.35); wallVid.material.opacity=1;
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
  gpos.push([0,0,0]); for(let i=1;i<LN;i++){ const a=i*2.399, rad=1.6+Math.sqrt(i)*1.25; gpos.push([Math.cos(a)*rad*1.55, Math.sin(a)*rad*0.78, -r()*7]); }
  for(let i=0;i<LN;i++){ const c=i%64; gal.cell[i*2]=c%8; gal.cell[i*2+1]=Math.floor(c/8); } gal.g.attributes.cell.needsUpdate=true; }
function galUpdate(t){
  const on=t>HR.galOn-0.05 && t<HR.galOff+0.6; galG.visible=on; if(!on) return false;
  const p=sm((t-HR.galOn)/3.0), fade=1-clamp((t-HR.galOff)/0.5);
  galG.position.set(0,0,-(1.6+p*17)); galG.rotation.set(0.12*p, Math.sin((t-HR.galOn)*0.18)*0.35, 0);
  const red=clamp((t-HR.firms+0.3)/2.0), dark=clamp((t-HR.hidden)/0.8);
  for(let i=0;i<LN;i++){ const [x,y,z]=gpos[i]; const d=Math.hypot(x,y); const s=i===0?1:sm(p*14-d*0.55);
    dummy.position.set(x,y,z); dummy.rotation.set(0,0,0); dummy.scale.setScalar(Math.max(0.0001,s)); dummy.updateMatrix(); gal.mesh.setMatrixAt(i,dummy.matrix);
    const k=((i*53)%101)/101; const isRed = i>0 && k<red; const hid = i>0 && ((i*29)%10)<8;
    gal.lit[i]=isRed?1:0; gal.tint[i]=(s<0.01?0:1)*(hid?(1-dark*0.85):1); }
  gal.mesh.instanceMatrix.needsUpdate=true; gal.g.attributes.tint.needsUpdate=true; gal.g.attributes.lit.needsUpdate=true; gal.m.uniforms.fade.value=fade;
  return true;
}
[wallG,dcG,galG].forEach(g=>g.traverse(o=>o.layers.set(1)));
function heroesAt(t){
  const a=wallUpdate(t), b=dcUpdate(t), c=galUpdate(t);
  return (a||b||c)?1:0;
}
