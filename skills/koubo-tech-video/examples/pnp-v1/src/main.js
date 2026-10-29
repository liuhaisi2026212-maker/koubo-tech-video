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
