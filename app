<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
<title>MÉGA JEUX</title>
<style>
@import url('https://fonts.googleapis.com/css2?family=Fredoka:wght@400;500;600;700&family=Bungee&family=Playfair+Display:ital,wght@1,700;1,900&family=Cinzel:wght@700;900&display=swap');
:root{--bg:#0f1230;--pop:#ff4d6d;--pop2:#ffd23f;--cyan:#19e3c2;--purple:#9b5de5;--ink:#0a0c1f;--paper:#fff7e6;}
*{box-sizing:border-box;margin:0;padding:0;-webkit-tap-highlight-color:transparent;}
html,body{height:100%;}
body{font-family:'Fredoka',sans-serif;background:var(--bg);color:var(--paper);overflow:hidden;user-select:none;touch-action:manipulation;}
/* fond ARCADE permanent (grandes bandes néon) */
#bgMosaic{position:fixed;inset:0;z-index:-2;overflow:hidden;background:#070418;}
#bgMosaic .neon{position:absolute;left:-10%;right:-10%;height:9vh;border-radius:40px;opacity:.55;filter:blur(1px);
  box-shadow:0 0 30px currentColor,0 0 70px currentColor;animation:neonGlow 3.2s ease-in-out infinite;}
@keyframes neonGlow{0%,100%{opacity:.4;filter:blur(1px) brightness(1)}50%{opacity:.75;filter:blur(0px) brightness(1.4)}}
#bgMosaic .grid3d{position:absolute;left:-50%;right:-50%;bottom:-10%;height:60%;
  background-image:linear-gradient(rgba(255,77,166,.4) 2px,transparent 2px),linear-gradient(90deg,rgba(0,229,255,.35) 2px,transparent 2px);
  background-size:60px 60px;transform:perspective(300px) rotateX(62deg);transform-origin:bottom;animation:gridMove 4s linear infinite;}
@keyframes gridMove{0%{background-position:0 0}100%{background-position:0 60px}}
#bgMosaic .sun{position:absolute;top:8%;left:50%;width:240px;height:240px;transform:translateX(-50%);border-radius:50%;
  background:linear-gradient(180deg,#ffd23f,#ff4d6d 60%,#9b5de5);box-shadow:0 0 80px rgba(255,109,141,.6);opacity:.5;}
#bgVeil{position:fixed;inset:0;z-index:-1;background:radial-gradient(circle at 50% 30%,rgba(10,8,30,.55) 0,rgba(7,4,24,.82) 70%,rgba(5,3,18,.95) 100%);}
#app{height:100dvh;display:flex;flex-direction:column;}
.bar{display:flex;align-items:center;gap:10px;padding:12px 16px;background:rgba(0,0,0,.25);border-bottom:3px solid rgba(255,255,255,.08);}
.bar h1{font-family:'Cinzel',serif;font-weight:900;font-size:20px;letter-spacing:3px;background:linear-gradient(90deg,#ffe6a7,var(--pop2),#ffe6a7);-webkit-background-clip:text;background-clip:text;color:transparent;}
.bar .sp{flex:1;}
.back{background:var(--pop);color:#fff;border:none;font-family:'Fredoka';font-weight:600;padding:8px 14px;border-radius:30px;font-size:15px;cursor:pointer;display:none;}
.coins{background:rgba(255,210,63,.15);color:var(--pop2);padding:6px 12px;border-radius:30px;font-weight:600;font-size:14px;}
#musicBtn{background:rgba(255,255,255,.12);border:none;font-size:18px;width:38px;height:38px;border-radius:50%;cursor:pointer;}
#screen{flex:1;overflow-y:auto;overflow-x:hidden;-webkit-overflow-scrolling:touch;}
.wrap{max-width:560px;margin:0 auto;padding:18px;}
.hero{text-align:center;padding:10px 0 18px;}
.hero h2{font-family:'Playfair Display',serif;font-style:italic;font-weight:900;font-size:46px;line-height:1;letter-spacing:1px;background:linear-gradient(100deg,#ffe6a7 0%,var(--pop2) 30%,var(--pop) 60%,var(--cyan) 100%);-webkit-background-clip:text;background-clip:text;color:transparent;text-shadow:0 2px 20px rgba(255,210,63,.25);}
.hero .crown{font-size:24px;display:block;margin-bottom:2px;filter:drop-shadow(0 2px 6px rgba(0,0,0,.4));}
.hero .line{width:120px;height:2px;margin:10px auto 0;background:linear-gradient(90deg,transparent,var(--pop2),transparent);}
.hero p{margin-top:8px;opacity:.8;font-size:15px;}
.grid{display:grid;grid-template-columns:1fr 1fr;gap:12px;margin-top:6px;}
.card{border:none;cursor:pointer;border-radius:20px;padding:16px 12px;font-family:'Fredoka';color:var(--ink);text-align:left;box-shadow:0 6px 0 rgba(0,0,0,.35);transition:transform .08s,box-shadow .08s;position:relative;overflow:hidden;min-height:104px;display:flex;flex-direction:column;justify-content:flex-end;}
.card:active{transform:translateY(4px);box-shadow:0 2px 0 rgba(0,0,0,.35);}
.card .emoji{font-size:34px;position:absolute;top:8px;right:10px;}
.card .t{font-weight:700;font-size:16px;}
.card .d{font-size:11.5px;opacity:.75;font-weight:500;}
.c1{background:linear-gradient(135deg,#ff8a5b,#ff4d6d);}
.c2{background:linear-gradient(135deg,#ffd23f,#ffa62b);}
.c3{background:linear-gradient(135deg,#19e3c2,#0fb3a1);}
.c4{background:linear-gradient(135deg,#9b5de5,#6a4cff);color:#fff;}
.c5{background:linear-gradient(135deg,#4dd7ff,#2b8dff);}
.c6{background:linear-gradient(135deg,#ff6ad5,#c44eff);color:#fff;}
.c7{background:linear-gradient(135deg,#aef078,#3fc56b);}
.howto{background:var(--paper);color:var(--ink);border-radius:24px;padding:22px;margin-top:4px;box-shadow:0 8px 0 rgba(0,0,0,.3);}
.howto h3{font-family:'Bungee';font-size:22px;margin-bottom:6px;color:var(--bg);}
.howto .sub{font-weight:600;color:var(--pop);margin-bottom:14px;font-size:14px;}
.howto ul{list-style:none;display:flex;flex-direction:column;gap:10px;margin-bottom:18px;}
.howto li{display:flex;gap:10px;align-items:flex-start;font-size:15px;line-height:1.35;}
.howto li b{background:var(--pop2);width:24px;height:24px;border-radius:50%;display:grid;place-items:center;font-size:13px;flex:none;}
.seclabel{font-weight:700;color:var(--purple);margin:14px 0 8px;font-size:13px;text-transform:uppercase;letter-spacing:.5px;}
.levels{display:grid;grid-template-columns:1fr 1fr 1fr;gap:8px;margin-bottom:6px;}
.lvbtn{border:3px solid transparent;cursor:pointer;font-family:'Fredoka';font-weight:700;font-size:14px;padding:12px 4px;border-radius:14px;color:var(--ink);}
.lv-e{background:#aef078;}.lv-m{background:#ffd23f;}.lv-h{background:#ff8a8a;}
.lvbtn.sel{border-color:var(--ink);transform:scale(1.04);}
.modes{display:flex;flex-direction:column;gap:10px;margin-top:4px;}
.mbtn{border:none;cursor:pointer;font-family:'Fredoka';font-weight:600;font-size:16px;padding:14px;border-radius:16px;color:#fff;display:flex;align-items:center;gap:10px;justify-content:center;}
.mbtn:active{transform:scale(.98);}
.m-solo{background:var(--purple);}.m-bot{background:var(--cyan);color:var(--ink);}.m-duo{background:var(--pop);}.m-world{background:#555a8a;}
.note{font-size:12px;opacity:.6;text-align:center;margin-top:12px;}
.play{display:flex;flex-direction:column;align-items:center;gap:14px;padding-top:8px;}
.status{font-size:18px;font-weight:600;text-align:center;min-height:26px;}
.bigbtn{background:var(--pop2);color:var(--ink);border:none;font-family:'Fredoka';font-weight:700;font-size:17px;padding:12px 22px;border-radius:30px;cursor:pointer;box-shadow:0 5px 0 rgba(0,0,0,.3);}
.bigbtn:active{transform:translateY(3px);box-shadow:0 2px 0 rgba(0,0,0,.3);}
.lvtag{font-size:13px;opacity:.7;font-weight:600;}
.ttt{display:grid;grid-template-columns:repeat(3,86px);gap:8px;}
.ttt div{width:86px;height:86px;background:var(--paper);border-radius:16px;display:grid;place-items:center;font-size:46px;font-weight:700;color:var(--ink);cursor:pointer;box-shadow:0 4px 0 rgba(0,0,0,.3);}
.dboard{display:grid;grid-template-columns:repeat(8,40px);border:5px solid #5a3a1a;border-radius:8px;overflow:hidden;}
.dcell{width:40px;height:40px;display:grid;place-items:center;cursor:pointer;}
.dlight{background:#e8c89a;}.ddark{background:#7a4a23;}
.dsel{outline:3px solid var(--cyan);outline-offset:-3px;}
.dmove{box-shadow:inset 0 0 0 4px rgba(25,227,194,.7);}
.piece{width:30px;height:30px;border-radius:50%;}
.p-r{background:radial-gradient(circle at 35% 30%,#ff8a8a,#c81d3a);}
.p-b{background:radial-gradient(circle at 35% 30%,#5a5a5a,#111);}
.king{border:3px solid var(--pop2);}
.mboard{display:grid;gap:8px;}
.mcard{width:64px;height:64px;border-radius:14px;cursor:pointer;position:relative;transform-style:preserve-3d;transition:transform .3s;}
.mcard.flip{transform:rotateY(180deg);}
.mface{position:absolute;inset:0;display:grid;place-items:center;border-radius:14px;backface-visibility:hidden;font-size:30px;}
.mfront{background:linear-gradient(135deg,var(--purple),var(--pop));color:#fff;font-family:'Bungee';}
.mback{background:var(--paper);transform:rotateY(180deg);}
canvas{border-radius:18px;touch-action:none;max-width:100%;}
#bcanvas{background:linear-gradient(#1a1f4d,#0a0c1f);}
#fcanvas{background:#2a8a3a;}
#snk{background:#0a0c1f;}
#brk{background:#10132e;}
#run{background:linear-gradient(#1a1f4d,#3a1d5c);}
.icards{display:flex;flex-direction:column;gap:12px;width:100%;}
.iplayer{background:var(--paper);color:var(--ink);border-radius:16px;padding:14px;display:flex;align-items:center;gap:12px;cursor:pointer;font-weight:600;}
.iplayer .av{width:38px;height:38px;border-radius:50%;background:var(--purple);display:grid;place-items:center;color:#fff;font-size:20px;}
.iplayer.out{opacity:.4;}
.reveal{background:var(--ink);color:var(--paper);border-radius:18px;padding:20px;text-align:center;}
.reveal .word{font-family:'Bungee';font-size:26px;color:var(--pop2);margin:8px 0;}
.dobwrap{display:flex;flex-direction:column;gap:14px;align-items:center;width:100%;}
.dobcard{width:230px;height:230px;border-radius:50%;background:var(--paper);position:relative;box-shadow:0 8px 0 rgba(0,0,0,.3);}
.dobsym{position:absolute;cursor:pointer;font-size:30px;transform-origin:center;}
.dobsym:active{transform:scale(1.3)!important;}
.doblabel{font-weight:600;opacity:.7;}
.c4grid{display:grid;grid-template-columns:repeat(7,42px);gap:4px;background:#2b8dff;padding:8px;border-radius:14px;}
.c4cell{width:42px;height:42px;background:#0a0c1f;border-radius:50%;cursor:pointer;}
.c4r{background:radial-gradient(circle at 35% 30%,#ff8a8a,#c81d3a);}
.c4y{background:radial-gradient(circle at 35% 30%,#ffe98a,#e0a800);}
.g2048{display:grid;grid-template-columns:repeat(4,66px);gap:8px;background:#3a2f50;padding:10px;border-radius:14px;}
.t2048{width:66px;height:66px;border-radius:10px;display:grid;place-items:center;font-weight:700;font-size:24px;color:var(--ink);background:#5a4f70;transition:.1s;}
.dirpad{display:grid;grid-template-columns:repeat(3,54px);grid-template-rows:repeat(2,54px);gap:6px;justify-content:center;}
.dirpad button{border:none;background:var(--purple);color:#fff;font-size:24px;border-radius:14px;cursor:pointer;}
.dirpad .blank{background:transparent;}
.pendu{display:flex;flex-direction:column;align-items:center;gap:16px;width:100%;}
.penword{font-family:'Bungee';font-size:30px;letter-spacing:6px;color:var(--pop2);min-height:40px;}
.keys{display:grid;grid-template-columns:repeat(7,1fr);gap:6px;width:100%;max-width:420px;}
.key{border:none;background:var(--paper);color:var(--ink);font-weight:700;padding:10px 0;border-radius:10px;cursor:pointer;font-family:'Fredoka';font-size:15px;}
.key:disabled{opacity:.3;}
.rps{display:flex;gap:14px;}
.rps button{font-size:40px;background:var(--paper);border:none;border-radius:20px;width:84px;height:84px;cursor:pointer;box-shadow:0 5px 0 rgba(0,0,0,.3);}
.rps button:active{transform:translateY(3px);}
.quizopt{width:100%;display:flex;flex-direction:column;gap:10px;}
.quizopt button{background:var(--paper);color:var(--ink);border:none;padding:14px;border-radius:14px;font-family:'Fredoka';font-weight:600;font-size:16px;cursor:pointer;text-align:left;}
.quizopt button.good{background:#aef078;}.quizopt button.bad{background:#ff8a8a;}
.bnboard{display:grid;grid-template-columns:repeat(6,42px);gap:3px;}
.bncell{width:42px;height:42px;background:#2b8dff;border-radius:6px;cursor:pointer;display:grid;place-items:center;font-size:20px;}
.bnmiss{background:#1a3a5a;}.bnhit{background:#ff4d6d;}
.taquin{display:grid;grid-template-columns:repeat(3,82px);gap:4px;background:#2b2f5a;padding:6px;border-radius:14px;}
.tqc{width:82px;height:82px;border-radius:10px;display:grid;place-items:center;font-size:30px;font-weight:700;background:var(--pop2);color:var(--ink);cursor:pointer;}
.tqc.empty{background:transparent;cursor:default;}
.turnbig{font-family:'Bungee';font-size:18px;padding:6px 16px;border-radius:30px;}
.t-p1{background:var(--pop);color:#fff;}.t-p2{background:var(--cyan);color:var(--ink);}
#adOverlay{position:fixed;inset:0;background:rgba(0,0,0,.85);z-index:50;display:none;align-items:center;justify-content:center;flex-direction:column;gap:16px;padding:24px;text-align:center;}
#adBox{background:linear-gradient(135deg,var(--purple),var(--pop));border-radius:24px;padding:30px;max-width:340px;width:100%;color:#fff;box-shadow:0 10px 30px rgba(0,0,0,.5);}
#adBox h3{font-family:'Bungee';font-size:26px;margin-bottom:8px;}
#adClose{margin-top:14px;background:#fff;color:var(--ink);border:none;font-family:'Fredoka';font-weight:700;padding:10px 22px;border-radius:30px;font-size:16px;cursor:pointer;}
#adClose:disabled{opacity:.4;}
.adtag{font-size:12px;opacity:.6;}
.confetti{position:fixed;width:10px;height:14px;top:-20px;z-index:40;border-radius:2px;}
/* toolbar menu */
.toolbar{margin:4px 0 14px;}
.search{width:100%;padding:12px 16px;border:none;border-radius:16px;font-family:'Fredoka';font-size:15px;background:rgba(255,255,255,.12);color:var(--paper);margin-bottom:10px;}
.search::placeholder{color:rgba(255,255,255,.5);}
.quickrow{display:flex;gap:8px;overflow-x:auto;padding-bottom:6px;margin-bottom:8px;}
.qbtn{flex:none;border:none;background:rgba(255,255,255,.12);color:var(--paper);font-family:'Fredoka';font-weight:600;font-size:13px;padding:9px 14px;border-radius:30px;cursor:pointer;white-space:nowrap;}
.qbtn:active{transform:scale(.95);}
.chips{display:flex;gap:7px;flex-wrap:wrap;}
.chip{border:none;background:rgba(255,255,255,.08);color:var(--paper);font-family:'Fredoka';font-weight:600;font-size:13px;padding:7px 13px;border-radius:30px;cursor:pointer;opacity:.7;}
.chip.on{background:var(--pop2);color:var(--ink);opacity:1;}
.badge{position:absolute;bottom:6px;right:8px;font-size:9.5px;background:rgba(0,0,0,.35);color:#fff;padding:2px 6px;border-radius:20px;font-weight:600;}
.badge .st{color:var(--pop2);}
/* panneaux modaux */
.panel{background:var(--paper);color:var(--ink);border-radius:24px;padding:22px;box-shadow:0 8px 0 rgba(0,0,0,.3);}
.panel h3{font-family:'Cinzel',serif;font-weight:900;font-size:22px;margin-bottom:14px;color:var(--bg);letter-spacing:1px;}
.statline{display:flex;justify-content:space-between;padding:9px 0;border-bottom:1px solid rgba(0,0,0,.08);font-size:15px;}
.statline b{color:var(--pop);}
.shopitem{display:flex;align-items:center;gap:12px;padding:12px;border-radius:14px;background:rgba(0,0,0,.04);margin-bottom:10px;}
.shopitem .sw{width:34px;height:34px;border-radius:50%;flex:none;}
.shopitem button{margin-left:auto;border:none;background:var(--purple);color:#fff;font-family:'Fredoka';font-weight:600;padding:8px 14px;border-radius:20px;cursor:pointer;}
.shopitem button:disabled{opacity:.4;}
.shopitem button.owned{background:#3fc56b;}
.setrow{display:flex;align-items:center;justify-content:space-between;padding:11px 0;border-bottom:1px solid rgba(0,0,0,.08);font-size:15px;font-weight:600;}
.segbtns{display:flex;gap:6px;}
.segbtns button{border:none;background:rgba(0,0,0,.08);color:var(--ink);font-family:'Fredoka';font-weight:600;padding:7px 12px;border-radius:12px;cursor:pointer;}
.segbtns button.on{background:var(--pop2);}
.pausebtn{position:fixed;top:64px;right:14px;z-index:30;background:rgba(0,0,0,.5);color:#fff;border:none;width:42px;height:42px;border-radius:50%;font-size:18px;cursor:pointer;}
/* ===== VIP ===== */
.vipcard{outline:2px solid var(--pop2);outline-offset:-2px;}
.vipcorner{position:absolute;top:6px;left:6px;background:linear-gradient(135deg,#ffd23f,#ff8a2b);color:#3a2400;font-size:9.5px;font-weight:700;padding:2px 7px;border-radius:20px;box-shadow:0 0 8px rgba(255,210,63,.6);}
.vippanel{text-align:center;background:linear-gradient(180deg,#2a1840,var(--paper) 30%);}
.vipcrown{font-size:50px;animation:floatGlow 2s ease-in-out infinite;}
.vipbadge{display:inline-block;background:linear-gradient(135deg,#ffd23f,#ff8a2b);color:#3a2400;font-weight:700;padding:4px 16px;border-radius:30px;letter-spacing:2px;font-size:13px;margin-bottom:6px;}
.vipprice{font-family:'Cinzel',serif;font-weight:900;font-size:34px;color:var(--pop);margin:10px 0;}
.vipbuy{width:100%;background:linear-gradient(135deg,#ffd23f,#ff8a2b)!important;color:#3a2400!important;}
.vipitem{border:1.5px solid rgba(255,210,63,.5);background:rgba(255,210,63,.08);}
.vipitem button{background:linear-gradient(135deg,#ffd23f,#ff8a2b);color:#3a2400;}
/* ===== EFFETS VISUELS ===== */
@keyframes popIn{0%{opacity:0;transform:translateY(14px) scale(.96)}100%{opacity:1;transform:none}}
@keyframes floatGlow{0%,100%{filter:drop-shadow(0 0 6px rgba(255,210,63,.4))}50%{filter:drop-shadow(0 0 16px rgba(255,210,63,.8))}}
@keyframes shimmer{0%{background-position:-200% 0}100%{background-position:200% 0}}
@keyframes shake{0%,100%{transform:translateX(0)}20%{transform:translateX(-7px)}40%{transform:translateX(7px)}60%{transform:translateX(-5px)}80%{transform:translateX(5px)}}
@keyframes bumpIn{0%{transform:scale(.3);opacity:0}60%{transform:scale(1.12)}100%{transform:scale(1);opacity:1}}
@keyframes spinPulse{0%{transform:rotate(0) scale(1)}50%{transform:rotate(180deg) scale(1.15)}100%{transform:rotate(360deg) scale(1)}}
#screen .wrap{animation:popIn .35s ease both;}
.grid .card{animation:popIn .4s ease both;}
.grid .card:nth-child(2n){animation-delay:.04s}
.grid .card:nth-child(3n){animation-delay:.08s}
.grid .card:nth-child(4n){animation-delay:.12s}
.card::after{content:'';position:absolute;inset:0;background:linear-gradient(120deg,transparent 30%,rgba(255,255,255,.35) 50%,transparent 70%);background-size:200% 100%;opacity:0;transition:opacity .3s;pointer-events:none;}
.card:hover::after{opacity:1;animation:shimmer 1.1s linear;}
.card:active{transform:translateY(4px) scale(.98);}
.crown{animation:floatGlow 2.4s ease-in-out infinite;}
.bigbtn,.mbtn,.qbtn,.lvbtn{position:relative;overflow:hidden;transition:transform .1s, box-shadow .1s, filter .15s;}
.bigbtn:hover,.mbtn:hover{filter:brightness(1.08);}
.bigbtn:active{transform:translateY(3px) scale(.97);}
.mbtn:active,.qbtn:active{transform:scale(.95);}
.lvbtn.sel{animation:bumpIn .3s ease;}
.status{transition:transform .2s;}
.status.flash{animation:bumpIn .35s ease;}
.status.bad{animation:shake .4s ease;}
.ripple{position:absolute;border-radius:50%;background:rgba(255,255,255,.5);transform:scale(0);animation:rip .5s ease-out;pointer-events:none;}
@keyframes rip{to{transform:scale(3.5);opacity:0}}
.coins{transition:transform .2s;}
.coins.pulse{animation:bumpIn .4s ease;}
.howto{animation:popIn .4s ease both;}
.panel{animation:popIn .4s ease both;}
/* lueur sur cases gagnantes génériques */
@keyframes winGlow{0%,100%{box-shadow:0 0 0 rgba(174,240,120,0)}50%{box-shadow:0 0 18px rgba(174,240,120,.9)}}
.wincell{animation:winGlow .6s ease infinite;}

/* ========== VIP : DONJON / AVENTURE ========== */
function Donjon(mode,lv){
  const {wrap,status}=shell('Donjon',lv);
  const N=lv==='e'?6:lv==='m'?7:8;
  const cv=document.createElement('canvas');const cs=40;cv.width=N*cs;cv.height=N*cs;cv.style.background='#1a1228';cv.style.borderRadius='14px';wrap.appendChild(cv);
  const pad=document.createElement('div');pad.className='dirpad';pad.innerHTML='<div class="blank"></div><button data-d="U">▲</button><div class="blank"></div><button data-d="L">◀</button><button data-d="D">▼</button><button data-d="R">▶</button>';wrap.appendChild(pad);
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Nouveau donjon';rb.onclick=()=>Donjon(mode,lv);wrap.appendChild(rb);
  const ctx=cv.getContext('2d');
  // génère murs, monstres, trésor, sortie
  let walls=new Set(),monsters=[],hp=3,keys=0,px=0,py=0,gold=0,over=false;
  const nbWall=Math.floor(N*N*(lv==='e'?0.18:lv==='m'?0.24:0.3));
  const nbMon=lv==='e'?2:lv==='m'?3:5;
  function setup(){walls.clear();monsters=[];
    while(walls.size<nbWall){const i=Math.random()*N*N|0;if(i!==0&&i!==N*N-1)walls.add(i);}
    let placed=0;while(placed<nbMon){const x=Math.random()*N|0,y=Math.random()*N|0;const i=y*N+x;if(!walls.has(i)&&i!==0&&i!==N*N-1&&!monsters.some(m=>m.x===x&&m.y===y)){monsters.push({x,y});placed++;}}
    // trésors
    treasures=new Set();let t=0;while(t<3){const i=Math.random()*N*N|0;if(!walls.has(i)&&i!==0&&i!==N*N-1){treasures.add(i);t++;}}
    px=0;py=0;}
  let treasures=new Set();setup();
  const exitI=N*N-1;
  function draw(){ctx.clearRect(0,0,cv.width,cv.height);
    for(let i=0;i<N*N;i++){const x=i%N,y=i/N|0;
      if(walls.has(i)){ctx.fillStyle='#3a2a4a';ctx.fillRect(x*cs+1,y*cs+1,cs-2,cs-2);ctx.font='20px serif';ctx.fillText('🧱',x*cs+8,y*cs+28);}
      else{ctx.fillStyle=(x+y)%2?'#241a33':'#2a2040';ctx.fillRect(x*cs,y*cs,cs,cs);}
      if(i===exitI){ctx.font='24px serif';ctx.fillText('🚪',x*cs+8,y*cs+30);}
      if(treasures.has(i)){ctx.font='22px serif';ctx.fillText('💎',x*cs+9,y*cs+30);}}
    monsters.forEach(m=>{ctx.font='24px serif';ctx.fillText('👹',m.x*cs+8,m.y*cs+30);});
    ctx.font='26px serif';ctx.fillText('🦸',px*cs+7,py*cs+31);
    status.innerHTML=`❤️${hp} · 💎${gold}/3`;}
  function moveP(dx,dy){if(over)return;const nx=px+dx,ny=py+dy;if(nx<0||ny<0||nx>=N||ny>=N)return;const ni=ny*N+nx;if(walls.has(ni)){sfx('err');return;}
    px=nx;py=ny;sfx('place');
    if(treasures.has(ni)){treasures.delete(ni);gold++;addScore(3);sfx('coin');}
    const mi=monsters.findIndex(m=>m.x===px&&m.y===py);
    if(mi>=0){monsters.splice(mi,1);hp--;sfx('hit');screenFlash('rgba(255,77,109,.3)');if(hp<=0){over=true;draw();status.innerHTML='💀 Vaincu par un monstre…';return;}}
    if(ni===exitI){over=true;draw();
      if(gold===3){status.innerHTML='🎉 Sortie + 3 trésors ! VICTOIRE PARFAITE ! +20';addScore(20);}
      else{status.innerHTML=`🎉 Sortie atteinte ! (${gold}/3 trésors) +10`;addScore(10);}
      confetti();return;}
    // monstres bougent un peu (niveau moyen/difficile)
    if(lv!=='e')monsters.forEach(m=>{if(Math.random()<.5){const d=[[1,0],[-1,0],[0,1],[0,-1]][Math.random()*4|0];const mx=m.x+d[0],my=m.y+d[1];if(mx>=0&&my>=0&&mx<N&&my<N&&!walls.has(my*N+mx)){m.x=mx;m.y=my;}}});
    draw();
    if(monsters.some(m=>m.x===px&&m.y===py)){hp--;sfx('hit');if(hp<=0){over=true;status.innerHTML='💀 Vaincu…';}draw();}}
  pad.querySelectorAll('button').forEach(b=>b.onclick=()=>{const d=b.dataset.d;moveP(d==='L'?-1:d==='R'?1:0,d==='U'?-1:d==='D'?1:0);});
  document.onkeydown=e=>{const m={ArrowUp:[0,-1],ArrowDown:[0,1],ArrowLeft:[-1,0],ArrowRight:[1,0]}[e.key];if(m)moveP(m[0],m[1]);};
  status.textContent='Trouve les 💎 et la sortie 🚪 !';draw();
}

/* ========== VIP : MACHINE À SOUS (pièces du jeu, dès 5 ans) ========== */
function Slots(mode,lv){
  const {wrap,status}=shell('Slots',lv);
  const sym=['🍒','🍋','🔔','⭐','💎','7️⃣'];
  const box=document.createElement('div');box.style.cssText='display:flex;gap:10px;background:#2a1840;padding:18px;border-radius:18px;box-shadow:0 0 30px rgba(255,77,166,.4);';
  const reels=[0,1,2].map(()=>{const r=document.createElement('div');r.style.cssText='width:74px;height:90px;background:#fff7e6;border-radius:12px;display:grid;place-items:center;font-size:48px;overflow:hidden;';r.textContent='❓';return r;});
  reels.forEach(r=>box.appendChild(r));wrap.appendChild(box);
  const bet=lv==='e'?2:lv==='m'?5:10;
  const info=document.createElement('div');info.style.cssText='text-align:center;font-size:14px;opacity:.85;';wrap.appendChild(info);
  const spin=document.createElement('button');spin.className='bigbtn';spin.style.cssText='font-size:20px;background:linear-gradient(135deg,#ffd23f,#ff8a2b);';wrap.appendChild(spin);
  const back=document.createElement('button');back.className='bigbtn';back.style.cssText='background:#ccc;margin-top:4px;';back.textContent='‹ Menu';back.onclick=()=>renderMenu();wrap.appendChild(back);
  function refresh(){info.innerHTML=`Tu as <b>${SAVE.coins} 🪙</b> · Mise : ${bet} 🪙 par tour`;spin.textContent=`🎰 Tourner (-${bet} 🪙)`;}
  let spinning=false;
  spin.onclick=()=>{if(spinning)return;if(!spendCoins(bet)){sfx('err');status.textContent='Pas assez de pièces ! Joue à d\'autres jeux 🪙';refresh();return;}
    spinning=true;status.textContent='🎰 ...';refresh();sfx('bip');
    const finals=reels.map(()=>Math.random()*sym.length|0);
    reels.forEach((r,k)=>{let ticks=0;const total=14+k*6;const iv=setInterval(()=>{r.textContent=sym[Math.random()*sym.length|0];sfx('bip');ticks++;
      if(ticks>=total){clearInterval(iv);r.textContent=sym[finals[k]];if(k===reels.length-1)setTimeout(()=>result(finals),200);}},70);});
  };
  function result(f){spinning=false;
    if(f[0]===f[1]&&f[1]===f[2]){const s=sym[f[0]];const mult=s==='7️⃣'?50:s==='💎'?30:s==='⭐'?15:8;const winC=bet*mult;
      status.innerHTML=`🎉 JACKPOT ${s}${s}${s} ! +${winC} 🪙`;addCoins(winC);confetti();reels.forEach(r=>r.parentElement.style.boxShadow='0 0 50px gold');setTimeout(()=>box.style.boxShadow='0 0 30px rgba(255,77,166,.4)',1200);}
    else if(f[0]===f[1]||f[1]===f[2]||f[0]===f[2]){const winC=bet*2;status.innerHTML=`✨ Belle paire ! +${winC} 🪙`;addCoins(winC);sfx('pop');}
    else{status.textContent='😅 Perdu… retente ta chance !';sfx('lose');}
    refresh();}
  status.textContent='Aligne 3 symboles pour le jackpot !';refresh();
}

/* ========== VIP : SUPER SAUT DELUXE (plateforme original) ========== */
function SuperSaut(mode,lv){
  const {wrap,status}=shell('SuperSaut',lv);
  const cv=document.createElement('canvas');cv.width=340;cv.height=300;cv.style.cssText='background:linear-gradient(#5ec8ff,#bdeaff);border-radius:14px;';wrap.appendChild(cv);
  const ctrl=document.createElement('div');ctrl.style.cssText='display:flex;gap:10px;margin-top:4px;';
  const mk=(t)=>{const b=document.createElement('button');b.className='bigbtn';b.style.cssText='width:90px;font-size:20px;';b.textContent=t;return b;};
  const bL=mk('◀'),bJ=mk('⬆ Saut'),bR=mk('▶');ctrl.append(bL,bJ,bR);wrap.appendChild(ctrl);
  const rb=document.createElement('button');rb.className='bigbtn';rb.style.cssText='background:#ccc;margin-top:4px;';rb.textContent='↻ Rejouer';rb.onclick=()=>SuperSaut(mode,lv);wrap.appendChild(rb);
  const ctx=cv.getContext('2d');
  const G=0.6,JUMP=-11;const spd=lv==='e'?2.4:lv==='m'?3.2:4;
  let hero={x:40,y:200,vx:0,vy:0,onG:false};
  let scrollX=0,coins=[],enemies=[],platforms=[],goalX=0,collected=0,alive=true,won=false;
  // construit un niveau
  function build(){platforms=[];coins=[];enemies=[];const len=lv==='e'?14:lv==='m'?20:26;let x=0,gy=250;
    for(let i=0;i<len;i++){const w=70+Math.random()*60;platforms.push({x,y:gy,w});
      if(Math.random()<.6)coins.push({x:x+w/2,y:gy-40,got:false});
      if(i>1&&Math.random()<(lv==='e'?.15:lv==='m'?.3:.45))enemies.push({x:x+w/2,y:gy-16,dir:1,x0:x,x1:x+w});
      const gap=30+Math.random()*(lv==='e'?30:60);x+=w+gap;gy=180+Math.random()*80;}
    goalX=x;platforms.push({x,y:220,w:60});}
  build();
  let left=false,right=false;
  bL.ontouchstart=bL.onmousedown=()=>left=true;bL.ontouchend=bL.onmouseup=bL.onmouseleave=()=>left=false;
  bR.ontouchstart=bR.onmousedown=()=>right=true;bR.ontouchend=bR.onmouseup=bR.onmouseleave=()=>right=false;
  function jump(){if(hero.onG){hero.vy=JUMP;hero.onG=false;sfx('jump');}}
  bJ.onclick=jump;
  document.onkeydown=e=>{if(e.key==='ArrowLeft')left=true;if(e.key==='ArrowRight')right=true;if(e.key===' '||e.key==='ArrowUp')jump();};
  document.onkeyup=e=>{if(e.key==='ArrowLeft')left=false;if(e.key==='ArrowRight')right=false;};
  function loop(){if(!alive||won){return;}if(window.__paused){requestAnimationFrame(loop);return;}
    hero.vx=(right?spd:0)-(left?spd:0);hero.x+=hero.vx;hero.vy+=G;hero.y+=hero.vy;
    if(hero.x<0)hero.x=0;
    hero.onG=false;
    platforms.forEach(p=>{if(hero.x+12>p.x&&hero.x-12<p.x+p.w&&hero.y+18>=p.y&&hero.y+18<=p.y+18&&hero.vy>=0){hero.y=p.y-18;hero.vy=0;hero.onG=true;}});
    if(hero.y>340){alive=false;status.innerHTML=`💀 Tombé ! 💰${collected} · +${collected*2}`;addScore(collected*2);return;}
    coins.forEach(c=>{if(!c.got&&Math.abs(c.x-hero.x)<22&&Math.abs(c.y-hero.y)<26){c.got=true;collected++;addScore(1);sfx('coin');}});
    enemies.forEach(en=>{en.x+=en.dir*1.4;if(en.x>en.x1)en.dir=-1;if(en.x<en.x0)en.dir=1;
      if(Math.abs(en.x-hero.x)<20&&Math.abs(en.y-hero.y)<24){if(hero.vy>1){en.dead=true;hero.vy=JUMP*0.7;sfx('pop');}else if(!en.dead){alive=false;sfx('hit');screenFlash('rgba(255,77,109,.3)');status.innerHTML=`💥 Touché ! 💰${collected} · +${collected*2}`;addScore(collected*2);}}});
    enemies=enemies.filter(e=>!e.dead);
    if(hero.x>=goalX){won=true;status.innerHTML=`🏁 Niveau fini ! 💰${collected} · +${collected*2+15}`;addScore(collected*2+15);confetti();return;}
    scrollX=Math.max(0,hero.x-120);
    // dessin
    ctx.clearRect(0,0,340,300);ctx.save();ctx.translate(-scrollX,0);
    platforms.forEach(p=>{ctx.fillStyle='#3fae4e';ctx.fillRect(p.x,p.y,p.w,14);ctx.fillStyle='#2a7a34';ctx.fillRect(p.x,p.y+14,p.w,80);});
    ctx.font='20px serif';coins.forEach(c=>{if(!c.got)ctx.fillText('🪙',c.x-10,c.y);});
    ctx.font='22px serif';enemies.forEach(en=>ctx.fillText('👾',en.x-11,en.y+8));
    ctx.font='26px serif';ctx.fillText('🏁',goalX-4,210);
    ctx.font='28px serif';ctx.fillText('🦘',hero.x-14,hero.y+12);
    ctx.restore();
    status.textContent=`💰 ${collected} — cours jusqu'au 🏁`;
    requestAnimationFrame(loop);}
  status.textContent='Cours, saute, ramasse les 🪙 !';loop();
}

/* ===== INTRO ARCADE ===== */
#arcadeIntro{position:fixed;inset:0;z-index:200;background:#05030f;overflow:hidden;display:grid;place-items:center;}
#arcadeIntro.hide{animation:arcOut .8s ease forwards;}
@keyframes arcOut{to{opacity:0;transform:scale(1.15);visibility:hidden}}
.arcStripes{position:absolute;inset:0;}
.arcStripes b{position:absolute;left:0;right:0;height:7vh;transform:scaleX(0);transform-origin:var(--o,left);
  background:linear-gradient(90deg,var(--c1),var(--c2));box-shadow:0 0 24px var(--c1),0 0 50px var(--c1);
  animation:stripeIn .5s ease forwards var(--d),stripePulse 1.1s ease-in-out var(--d2) infinite;}
@keyframes stripeIn{to{transform:scaleX(1)}}
@keyframes stripePulse{0%,100%{filter:brightness(1)}50%{filter:brightness(1.5)}}
.arcCenter{position:relative;z-index:2;text-align:center;animation:logoZoom .9s cubic-bezier(.2,1.4,.4,1) .4s both;}
.arcLogo{font-family:'Cinzel',serif;font-weight:900;font-size:clamp(34px,11vw,64px);letter-spacing:4px;color:#fff;
  text-shadow:0 0 10px #ff4d6d,0 0 22px #ff4d6d,0 0 40px #ffd23f,0 0 70px #19e3c2;animation:neonFlicker 1.6s infinite alternate;}
.arcSub{margin-top:14px;font-family:'Fredoka';font-weight:700;font-size:clamp(14px,4vw,20px);color:#ffd23f;letter-spacing:3px;
  text-shadow:0 0 10px #ffd23f;animation:blink .7s steps(1) infinite;}
@keyframes logoZoom{0%{transform:scale(.4) rotate(-6deg);opacity:0}100%{transform:none;opacity:1}}
@keyframes neonFlicker{0%,18%,22%,25%,53%,57%,100%{opacity:1}20%,24%,55%{opacity:.55}}
@keyframes blink{0%,50%{opacity:1}51%,100%{opacity:.15}}
.arcScan{position:absolute;inset:0;z-index:3;pointer-events:none;
  background:repeating-linear-gradient(0deg,rgba(0,0,0,.25) 0,rgba(0,0,0,.25) 2px,transparent 2px,transparent 4px);
  mix-blend-mode:multiply;}
.arcScan::after{content:'';position:absolute;left:0;right:0;height:30%;background:linear-gradient(180deg,transparent,rgba(255,255,255,.07),transparent);animation:scanMove 2.5s linear infinite;}
@keyframes scanMove{0%{top:-30%}100%{top:100%}}
</style>
</head>
<body>
<div id="arcadeIntro">
  <div class="arcStripes" id="arcStripes"></div>
  <div class="arcCenter">
    <div class="arcLogo">MÉGA&nbsp;JEUX</div>
    <div class="arcSub">★ INSERT COIN ★</div>
  </div>
  <div class="arcScan"></div>
</div>
<div id="bgMosaic"></div>
<div id="bgVeil"></div>
<div id="app">
  <div class="bar">
    <button class="back" id="backBtn">‹ Menu</button>
    <h1>MÉGA JEUX</h1><div class="sp"></div>
    <button id="musicBtn" title="Musique">🔇</button>
    <div class="coins">🪙 <span id="coinCount">0</span></div>
    <div class="coins">🏆 <span id="score">0</span></div>
  </div>
  <div id="screen"></div>
</div>
<div id="adOverlay">
  <div class="adtag">Publicité</div>
  <div id="adBox"><h3>🎉 SUPER OFFRE</h3><p>Merci de jouer à MÉGA JEUX !<br>Pause pub automatique.</p>
  <button id="adClose" disabled>Fermer (<span id="adCount">5</span>)</button></div>
</div>
<script>
const S=document.getElementById('screen'),backBtn=document.getElementById('backBtn'),scoreEl=document.getElementById('score');
let score=0;function addScore(n){score+=n;scoreEl.textContent=score;addCoins(n);}

/* ===== STOCKAGE PERSISTANT (window.storage si dispo, sinon localStorage) ===== */
const DB={
  async get(k){try{if(window.storage){const r=await window.storage.get(k);return r?JSON.parse(r.value):null;}}catch(e){}
    try{const v=localStorage.getItem('mj_'+k);return v?JSON.parse(v):null;}catch(e){return null;}},
  async set(k,v){try{if(window.storage){await window.storage.set(k,JSON.stringify(v));return;}}catch(e){}
    try{localStorage.setItem('mj_'+k,JSON.stringify(v));}catch(e){}}
};
let SAVE={coins:0,best:{},stats:{played:0,wins:0,perGame:{}},skin:{snake:'#aef078',ball:'#ff8a2b'},theme:'sombre',lang:'fr',tiny:false,dailyDate:null,vip:[]};
async function loadSave(){const s=await DB.get('save');if(s)SAVE=Object.assign(SAVE,s);applyTheme();updateCoinsUI();}
let saveT=null;function persist(){clearTimeout(saveT);saveT=setTimeout(()=>DB.set('save',SAVE),300);}
function addCoins(n){if(n>0){SAVE.coins+=n;updateCoinsUI();pulseCoins();sfx('coin');persist();}}
function spendCoins(n){if(SAVE.coins>=n){SAVE.coins-=n;updateCoinsUI();persist();return true;}return false;}
function updateCoinsUI(){const c=document.getElementById('coinCount');if(c)c.textContent=SAVE.coins;}
function recordResult(key,won,pts){SAVE.stats.played++;if(won)SAVE.stats.wins++;
  const pg=SAVE.stats.perGame[key]||{p:0,w:0};pg.p++;if(won)pg.w++;SAVE.stats.perGame[key]=pg;
  if(pts!=null&&(SAVE.best[key]==null||pts>SAVE.best[key]))SAVE.best[key]=pts;persist();}
function stars(key,pts){ // 1-3 étoiles selon record
  const b=SAVE.best[key]||0;if(pts>=b&&pts>0)return 3;if(pts>=b*0.6)return 2;return pts>0?1:0;}

/* ===== SONS (Web Audio, partagé avec la musique) ===== */
let sfxOn=true;
function sfx(type){if(!sfxOn)return;try{if(!actx){actx=new (window.AudioContext||window.webkitAudioContext)();master=actx.createGain();master.gain.value=0;master.connect(actx.destination);}if(actx.state==='suspended')actx.resume();
  const t=actx.currentTime,o=actx.createOscillator(),g=actx.createGain();o.connect(g);g.connect(actx.destination);
  if(type==='click'){o.type='square';o.frequency.value=520;g.gain.setValueAtTime(.06,t);g.gain.exponentialRampToValueAtTime(.001,t+.08);o.start(t);o.stop(t+.09);}
  else if(type==='win'){o.type='triangle';[523,659,784,1047].forEach((f,i)=>{const oo=actx.createOscillator(),gg=actx.createGain();oo.type='triangle';oo.frequency.value=f;oo.connect(gg);gg.connect(actx.destination);const tt=t+i*.1;gg.gain.setValueAtTime(.12,tt);gg.gain.exponentialRampToValueAtTime(.001,tt+.25);oo.start(tt);oo.stop(tt+.26);});return;}
  else if(type==='lose'){o.type='sawtooth';o.frequency.setValueAtTime(330,t);o.frequency.exponentialRampToValueAtTime(110,t+.4);g.gain.setValueAtTime(.1,t);g.gain.exponentialRampToValueAtTime(.001,t+.4);o.start(t);o.stop(t+.42);}
  else if(type==='coin'){o.type='square';o.frequency.setValueAtTime(880,t);o.frequency.setValueAtTime(1320,t+.06);g.gain.setValueAtTime(.08,t);g.gain.exponentialRampToValueAtTime(.001,t+.2);o.start(t);o.stop(t+.21);}
  else if(type==='pop'){o.type='sine';o.frequency.setValueAtTime(660,t);o.frequency.exponentialRampToValueAtTime(1100,t+.08);g.gain.setValueAtTime(.09,t);g.gain.exponentialRampToValueAtTime(.001,t+.12);o.start(t);o.stop(t+.13);}
  else if(type==='place'){o.type='triangle';o.frequency.setValueAtTime(440,t);g.gain.setValueAtTime(.09,t);g.gain.exponentialRampToValueAtTime(.001,t+.1);o.start(t);o.stop(t+.11);}
  else if(type==='jump'){o.type='square';o.frequency.setValueAtTime(330,t);o.frequency.exponentialRampToValueAtTime(720,t+.12);g.gain.setValueAtTime(.07,t);g.gain.exponentialRampToValueAtTime(.001,t+.14);o.start(t);o.stop(t+.15);}
  else if(type==='capture'){o.type='sawtooth';o.frequency.setValueAtTime(500,t);o.frequency.exponentialRampToValueAtTime(180,t+.18);g.gain.setValueAtTime(.1,t);g.gain.exponentialRampToValueAtTime(.001,t+.2);o.start(t);o.stop(t+.21);}
  else if(type==='bip'){o.type='square';o.frequency.value=720;g.gain.setValueAtTime(.05,t);g.gain.exponentialRampToValueAtTime(.001,t+.07);o.start(t);o.stop(t+.08);}
  else if(type==='err'){o.type='square';o.frequency.setValueAtTime(200,t);g.gain.setValueAtTime(.07,t);g.gain.exponentialRampToValueAtTime(.001,t+.15);o.start(t);o.stop(t+.16);}
  else if(type==='hit'){o.type='sawtooth';o.frequency.setValueAtTime(150,t);o.frequency.exponentialRampToValueAtTime(60,t+.15);g.gain.setValueAtTime(.12,t);g.gain.exponentialRampToValueAtTime(.001,t+.18);o.start(t);o.stop(t+.19);}
}catch(e){}}
function vibrate(ms){try{if(navigator.vibrate)navigator.vibrate(ms);}catch(e){}}
function win(){sfx('win');vibrate([40,40,80]);confetti();}  // raccourci victoire

/* ===== TRADUCTIONS ===== */
const I18N={fr:{play:'jeux',offline:'Hors-ligne · niveaux au choix · 1 pub / 30 min',level:'Choisis ton niveau',mode:'Choisis ton mode',how:'Comment jouer',selLv:'Niveau sélectionné',all:'Tous',reflexion:'Réflexion',arcade:'Arcade',memoire:'Mémoire',mots:'Mots & Culture',deux:'À deux',search:'Rechercher un jeu…',random:'🎲 Jeu au hasard',stats:'📊 Mes stats',shop:'🛍️ Boutique',daily:'⭐ Défi du jour',best:'Record'},
  en:{play:'games',offline:'Offline · pick your level · 1 ad / 30 min',level:'Choose your level',mode:'Choose your mode',how:'How to play',selLv:'Selected level',all:'All',reflexion:'Logic',arcade:'Arcade',memoire:'Memory',mots:'Words',deux:'2 players',search:'Search a game…',random:'🎲 Random game',stats:'📊 My stats',shop:'🛍️ Shop',daily:'⭐ Daily challenge',best:'Best'}};
function T(k){return (I18N[SAVE.lang]||I18N.fr)[k]||k;}
const CAT_LABEL=()=>({all:T('all'),reflexion:T('reflexion'),arcade:T('arcade'),memoire:T('memoire'),mots:T('mots'),deux:T('deux')});

/* ===== THEMES ===== */
function applyTheme(){const r=document.documentElement.style;
  if(SAVE.theme==='clair'){r.setProperty('--bg','#f4ecda');r.setProperty('--paper','#fff');r.setProperty('--ink','#1a1530');document.body.style.color='#1a1530';}
  else if(SAVE.theme==='ocean'){r.setProperty('--bg','#0a2a3a');r.setProperty('--paper','#eaf7ff');document.body.style.color='#eaf7ff';}
  else{r.setProperty('--bg','#0f1230');r.setProperty('--paper','#fff7e6');document.body.style.color='#fff7e6';}
}
backBtn.onclick=()=>renderMenu();
function setBack(v){backBtn.style.display=v?'block':'none';}
/* PUB toutes les 30 min */
setInterval(showAd,30*60*1000);
function showAd(){const ov=document.getElementById('adOverlay'),btn=document.getElementById('adClose'),cnt=document.getElementById('adCount');
  ov.style.display='flex';let t=5;cnt.textContent=t;btn.disabled=true;
  const iv=setInterval(()=>{t--;cnt.textContent=t;if(t<=0){clearInterval(iv);btn.disabled=false;btn.textContent='Fermer ✓';}},1000);
  btn.onclick=()=>{ov.style.display='none';};}
/* MUSIQUE DE FOND apaisante (Web Audio, hors-ligne) */
let actx=null,musicOn=false,master=null,padTimer=null,melTimer=null;
// gamme pentatonique douce (do majeur) — pas de demi-tons = jamais dissonant
const melNotes=[523.25,587.33,659.25,783.99,880,659.25,587.33,523.25,440,392,440,523.25];
const chords=[ [261.63,329.63,392], [220,277.18,329.63], [196,246.94,293.66], [233.08,293.66,349.23] ];
let mi=0,ci=0;
function softNote(freq,dur,type,vol,t,detune=0){const o=actx.createOscillator(),g=actx.createGain();o.type=type;o.frequency.value=freq;o.detune.value=detune;
  g.gain.setValueAtTime(0,t);g.gain.linearRampToValueAtTime(vol,t+dur*0.35);g.gain.linearRampToValueAtTime(0.0001,t+dur);
  o.connect(g);g.connect(master);o.start(t);o.stop(t+dur+0.1);}
function startMusic(){
  if(!actx){actx=new (window.AudioContext||window.webkitAudioContext)();master=actx.createGain();master.gain.value=0.0;master.connect(actx.destination);
    // léger fondu d'entrée
    master.gain.linearRampToValueAtTime(0.13,actx.currentTime+3);}
  if(actx.state==='suspended')actx.resume();
  musicOn=true;document.getElementById('musicBtn').textContent='🔊';
  // nappe d'accords lente (toutes les 5 s)
  function pad(){if(!musicOn)return;const t=actx.currentTime+0.1;const ch=chords[ci%chords.length];ci++;
    ch.forEach(f=>{softNote(f,6,'sine',0.32,t);softNote(f*2,6,'sine',0.08,t,4);});
    padTimer=setTimeout(pad,5000);}
  // mélodie clairsemée, lente et aléatoire
  function mel(){if(!musicOn)return;const t=actx.currentTime+0.05;
    if(Math.random()<0.8){const f=melNotes[mi%melNotes.length];mi+=1+(Math.random()<0.4?1:0);softNote(f,2.2,'triangle',0.16,t);softNote(f,2.2,'sine',0.06,t+0.02);}
    melTimer=setTimeout(mel,1400+Math.random()*900);}
  pad();mel();
}
function stopMusic(){musicOn=false;clearTimeout(padTimer);clearTimeout(melTimer);document.getElementById('musicBtn').textContent='🔇';if(actx)actx.suspend();}
document.getElementById('musicBtn').onclick=()=>{musicOn?stopMusic():startMusic();};
document.addEventListener('click',function once(){if(!actx)startMusic();document.removeEventListener('click',once);},{once:true});



let lastScoreBefore=0;
/* ===== PARTICULES & EFFETS ===== */
function burst(x,y,opts){opts=opts||{};const n=opts.n||18;const emojis=opts.emojis;const cs=opts.colors||['#ff4d6d','#ffd23f','#19e3c2','#9b5de5','#4dd7ff','#aef078'];
  for(let i=0;i<n;i++){const p=document.createElement('div');const ang=Math.random()*Math.PI*2;const dist=40+Math.random()*90;const dx=Math.cos(ang)*dist,dy=Math.sin(ang)*dist-40;
    if(emojis){p.textContent=emojis[i%emojis.length];p.style.fontSize=(16+Math.random()*14)+'px';}
    else{p.style.width=p.style.height=(6+Math.random()*7)+'px';p.style.background=cs[i%cs.length];p.style.borderRadius=Math.random()<.5?'50%':'2px';}
    p.style.cssText+=`position:fixed;left:${x}px;top:${y}px;z-index:60;pointer-events:none;`;document.body.appendChild(p);
    const a=p.animate([{transform:'translate(0,0) scale(1) rotate(0)',opacity:1},{transform:`translate(${dx}px,${dy+120}px) scale(.4) rotate(${Math.random()*540-270}deg)`,opacity:0}],{duration:700+Math.random()*500,easing:'cubic-bezier(.2,.7,.3,1)'});
    a.onfinish=()=>p.remove();}}
function burstAt(el,opts){if(!el)return;const r=el.getBoundingClientRect();burst(r.left+r.width/2,r.top+r.height/2,opts);}
function screenFlash(color){const f=document.createElement('div');f.style.cssText=`position:fixed;inset:0;z-index:55;pointer-events:none;background:${color||'rgba(255,255,255,.25)'};`;document.body.appendChild(f);f.animate([{opacity:.6},{opacity:0}],{duration:300,easing:'ease-out'}).onfinish=()=>f.remove();}
function floatText(x,y,txt,color){const d=document.createElement('div');d.textContent=txt;d.style.cssText=`position:fixed;left:${x}px;top:${y}px;z-index:60;pointer-events:none;font-family:Bungee;font-size:22px;color:${color||'#ffd23f'};text-shadow:0 2px 6px rgba(0,0,0,.5);transform:transl(-50%,-50%);`;document.body.appendChild(d);d.animate([{transform:'translate(-50%,0) scale(.6)',opacity:0},{transform:'translate(-50%,-30px) scale(1.1)',opacity:1},{transform:'translate(-50%,-70px) scale(1)',opacity:0}],{duration:900,easing:'ease-out'}).onfinish=()=>d.remove();}
function pulseCoins(){const c=document.querySelector('.coins');if(c){c.classList.remove('pulse');void c.offsetWidth;c.classList.add('pulse');}}
function flashStatus(el,bad){if(!el)return;el.classList.remove('flash','bad');void el.offsetWidth;el.classList.add(bad?'bad':'flash');}
/* ripple sur les boutons */
document.addEventListener('pointerdown',e=>{const b=e.target.closest('.bigbtn,.mbtn,.qbtn,.card,.lvbtn,.chip,.key,.rps button');if(!b)return;const r=b.getBoundingClientRect();const rp=document.createElement('span');rp.className='ripple';const size=Math.max(r.width,r.height);rp.style.width=rp.style.height=size+'px';rp.style.left=(e.clientX-r.left-size/2)+'px';rp.style.top=(e.clientY-r.top-size/2)+'px';b.appendChild(rp);setTimeout(()=>rp.remove(),500);},true);

function confetti(){
  sfx('win');vibrate([40,40,90]);
  if(curGameKey){const gained=score-lastScoreBefore;recordResult(curGameKey,true,gained>0?gained:(SAVE.best[curGameKey]||1));
    if(dailyActive===curGameKey){const today=new Date().toISOString().slice(0,10);if(SAVE.dailyDate!==today){SAVE.dailyDate=today;addCoins(30);dailyActive=null;setTimeout(()=>{const st=document.querySelector('.status');if(st)st.innerHTML+=' · ⭐ +30 🪙';},120);}}}
  const cs=['#ff4d6d','#ffd23f','#19e3c2','#9b5de5','#4dd7ff'];
  screenFlash('rgba(255,210,63,.2)');
  burst(window.innerWidth/2,window.innerHeight*0.4,{n:30,emojis:['⭐','✨','🎉','🏆','💫']});
  for(let i=0;i<40;i++){const c=document.createElement('div');c.className='confetti';c.style.left=Math.random()*100+'vw';c.style.background=cs[i%5];c.style.transform=`rotate(${Math.random()*360}deg)`;document.body.appendChild(c);
  const f=c.animate([{top:'-20px',opacity:1},{top:'100vh',opacity:.2}],{duration:1200+Math.random()*800,easing:'ease-in'});f.onfinish=()=>c.remove();}}

/* ===== DEFINITION DES JEUX ===== */
const GAMES={
  morpion:{emoji:'⭕',title:'Morpion',color:'c1',cat:'reflexion',rules:['Aligne 3 symboles : ligne, colonne ou diagonale.','Touche une case vide pour poser ton symbole.','Le premier à aligner 3 gagne.'],modes:['bot','duo']},
  puissance4:{emoji:'🔴',title:'Puissance 4',color:'c5',cat:'reflexion',rules:['Fais tomber des jetons dans les colonnes.','Aligne 4 jetons : horizontal, vertical ou diagonale.','Bloque ton adversaire !'],modes:['bot','duo']},
  dames:{emoji:'⚪',title:'Dames',color:'c2',cat:'reflexion',rules:['Déplace tes pions en diagonale.','Saute par-dessus un pion adverse pour le capturer.','Au bout du plateau, ton pion devient une dame 👑.','Élimine tous les pions adverses.'],modes:['bot','duo']},
  bataille:{emoji:'🚢',title:'Bataille navale',color:'c4',cat:'arcade',rules:['Des bateaux sont cachés dans la grille.','Touche une case pour tirer.','💥 = touché, 🌊 = à l\'eau.','Coule tous les bateaux !'],modes:['solo']},
  memory:{emoji:'🧠',title:'Memory',color:'c4',cat:'memoire',rules:['Retourne deux cartes par tour.','Si elles sont identiques, tu les gardes.','Mémorise les positions.','Trouve toutes les paires !'],modes:['solo','duo']},
  simon:{emoji:'🎵',title:'Suite mémoire',color:'c6',cat:'memoire',rules:['Regarde la suite de couleurs qui s\'allume.','Répète-la dans le même ordre.','La suite s\'allonge à chaque tour.','Va le plus loin possible !'],modes:['solo']},
  taquin:{emoji:'🧩',title:'Taquin',color:'c3',cat:'reflexion',rules:['Les chiffres sont mélangés.','Glisse les tuiles dans la case vide.','Remets-les dans l\'ordre 1 → 8.'],modes:['solo']},
  jeu2048:{emoji:'🔢',title:'2048',color:'c2',cat:'reflexion',rules:['Glisse pour bouger toutes les tuiles.','Deux tuiles identiques fusionnent (2+2=4).','Continue d\'additionner !','Atteins la plus grande tuile.'],modes:['solo']},
  snake:{emoji:'🐍',title:'Serpent',color:'c7',cat:'arcade',rules:['Dirige le serpent avec les flèches.','Mange les pommes 🍎 pour grandir.','Ne te mords pas la queue !','Fais le plus long serpent.'],modes:['solo']},
  basket:{emoji:'🏀',title:'Basket',color:'c1',cat:'arcade',rules:['Glisse vers le panier pour lancer.','Plus tu tires loin, plus le ballon monte.','Marque un max de paniers !'],modes:['solo']},
  foot:{emoji:'⚽',title:'Foot — Penalty',color:'c3',cat:'arcade',rules:['Glisse pour tirer dans une direction.','Le gardien plonge… vise les coins !','Marque le plus de buts.'],modes:['solo']},
  casse:{emoji:'🧱',title:'Casse-briques',color:'c6',cat:'arcade',rules:['Bouge la raquette pour renvoyer la balle.','Casse toutes les briques.','Ne laisse pas tomber la balle !'],modes:['solo']},
  course:{emoji:'🏎️',title:'Course esquive',color:'c1',cat:'arcade',rules:['Déplace ta voiture gauche/droite.','Évite les voitures qui arrivent.','Tiens le plus longtemps possible !'],modes:['solo']},
  pendu:{emoji:'🔤',title:'Le Pendu',color:'c2',cat:'mots',rules:['Devine le mot caché.','Choisis des lettres une par une.','Trop d\'erreurs = perdu.','Trouve le mot avant la fin !'],modes:['solo']},
  rps:{emoji:'✊',title:'Pierre-Feuille-Ciseaux',color:'c5',cat:'deux',rules:['Pierre bat Ciseaux.','Ciseaux bat Feuille.','Feuille bat Pierre.','Premier à 5 points gagne.'],modes:['bot','duo']},
  quiz:{emoji:'❓',title:'Quiz culture',color:'c4',cat:'mots',rules:['Réponds aux questions.','Choisis la bonne réponse parmi 4.','Plus tu en trouves, plus tu marques !'],modes:['solo']},
  imposteur:{emoji:'🕵️',title:'Trouve l\'imposteur',color:'c6',cat:'deux',rules:['Tous reçoivent le même mot… sauf l\'imposteur.','Regarde les indices.','Vote pour démasquer l\'imposteur !'],modes:['solo']},
  dobble:{emoji:'🔵',title:'Battle Dobble',color:'c5',cat:'deux',rules:['Deux cartes ont UN seul symbole en commun.','Touche-le le plus vite possible.','Plus rapide que l\'adversaire = tu gagnes.','Premier à 5 cartes gagne.'],modes:['bot','duo']},
  flappy:{emoji:'🐦',title:'Flappy',color:'c3',cat:'arcade',rules:['Touche l\'écran pour faire monter l\'oiseau.','Passe entre les tuyaux.','Ne touche rien !'],modes:['solo']},
  frogger:{emoji:'🐸',title:'Traversée',color:'c7',cat:'arcade',rules:['Avance la grenouille vers le haut.','Évite les voitures.','Atteins l\'autre côté !'],modes:['solo']},
  shooter:{emoji:'🚀',title:'Espace',color:'c4',cat:'arcade',rules:['Déplace ton vaisseau.','Tire sur les ennemis.','Survis le plus longtemps !'],modes:['solo']},
  taupe:{emoji:'🔨',title:'Tape la taupe',color:'c2',cat:'arcade',rules:['Les taupes sortent des trous.','Tape-les vite avant qu\'elles partent !','Marque un maximum de points.'],modes:['solo']},
  ninja:{emoji:'🍉',title:'Ninja Fruits',color:'c1',cat:'arcade',rules:['Les fruits volent en l\'air.','Tranche-les en glissant le doigt.','Évite les bombes 💣 !'],modes:['solo']},
  dino:{emoji:'🦖',title:'Dino Run',color:'c7',cat:'arcade',rules:['Touche pour sauter.','Saute par-dessus les cactus.','Cours le plus loin possible !'],modes:['solo']},
  sudoku:{emoji:'🔢',title:'Sudoku enfant',color:'c5',cat:'reflexion',rules:['Remplis la grille avec des chiffres.','Pas deux fois le même par ligne et colonne.','Complète tout !'],modes:['solo']},
  demineur:{emoji:'💣',title:'Démineur',color:'c4',cat:'reflexion',rules:['Découvre les cases sans bombe.','Les chiffres indiquent les bombes voisines.','Marque les bombes 🚩 et survis !'],modes:['solo']},
  tetris:{emoji:'🟦',title:'Blocs',color:'c6',cat:'reflexion',rules:['Les blocs tombent.','Tourne-les et déplace-les.','Complète des lignes pour les effacer !'],modes:['solo']},
  picross:{emoji:'🎨',title:'Picross',color:'c2',cat:'reflexion',rules:['Les chiffres disent combien de cases colorer.','Remplis les bonnes cases.','Révèle l\'image cachée !'],modes:['solo']},
  echecs:{emoji:'♟️',title:'Échecs',color:'c1',cat:'reflexion',rules:['Déplace tes pièces selon leurs règles.','Capture le roi adverse (échec et mat).','Réfléchis bien !'],modes:['bot','duo']},
  motmele:{emoji:'🔡',title:'Mot mêlé',color:'c3',cat:'mots',rules:['Des mots sont cachés dans la grille.','Glisse pour sélectionner un mot.','Trouve-les tous !'],modes:['solo']},
  anagramme:{emoji:'🆎',title:'Anagrammes',color:'c2',cat:'mots',rules:['Les lettres d\'un mot sont mélangées.','Remets-les dans le bon ordre.','Trouve le mot !'],modes:['solo']},
  drapeau:{emoji:'🌍',title:'Devine le drapeau',color:'c5',cat:'mots',rules:['Un drapeau s\'affiche.','Trouve le bon pays parmi 4.','Marque un max de points !'],modes:['solo']},
  calcul:{emoji:'🧮',title:'Calcul chrono',color:'c6',cat:'mots',rules:['Des calculs apparaissent.','Réponds le plus vite possible.','Marque un max en temps limité !'],modes:['solo']},
  differences:{emoji:'🔍',title:'Différences',color:'c4',cat:'memoire',rules:['Deux grilles presque identiques.','Touche la case qui change.','Trouve toutes les différences !'],modes:['solo']},
  intrus:{emoji:'👀',title:'Trouve l\'intrus',color:'c7',cat:'memoire',rules:['Plein d\'emojis identiques… sauf un.','Touche celui qui est différent.','Sois rapide !'],modes:['solo']},
  suitechiffres:{emoji:'🧠',title:'Suite chiffres',color:'c6',cat:'memoire',rules:['Une suite de chiffres s\'affiche.','Mémorise-la puis tape-la.','Elle s\'allonge à chaque tour !'],modes:['solo']},
  ludo:{emoji:'🎲',title:'Petits chevaux',color:'c1',cat:'deux',rules:['Lance le dé et avance ton pion.','Fais le tour du plateau.','Premier arrivé gagne !'],modes:['bot','duo']},
  echelles:{emoji:'🪜',title:'Serpents & échelles',color:'c7',cat:'deux',rules:['Lance le dé et avance.','Les échelles te font monter 🪜.','Les serpents te font descendre 🐍.','Atteins la case 100 !'],modes:['bot','duo']},
  pictionary:{emoji:'✏️',title:'Dessine & devine',color:'c2',cat:'deux',rules:['Un joueur dessine un mot.','L\'autre devine !','À deux, c\'est plus drôle.'],modes:['duo']},
  tank:{emoji:'⚔️',title:'Duel de tanks',color:'c4',cat:'deux',rules:['Chaque joueur contrôle un tank.','Vise et tire sur l\'adversaire.','Touche-le pour gagner !'],modes:['duo']},
  septfamilles:{emoji:'🎴',title:'7 familles',color:'c5',cat:'deux',rules:['Demande une carte à l\'adversaire.','Réunis une famille complète.','Le plus de familles gagne !'],modes:['bot']},
  donjon:{emoji:'🐉',title:'Donjon ⭐VIP',color:'c4',cat:'reflexion',vip:true,price:'1,23 €',rules:['Explore le donjon case par case.','Ramasse les 💎 trésors.','Évite ou affronte les monstres 👹.','Atteins la sortie 🚪 !'],modes:['solo']},
  slots:{emoji:'🎰',title:'Machine à sous ⭐VIP',color:'c2',cat:'arcade',vip:true,price:'1,23 €',rules:['Mise des pièces du jeu 🪙.','Fais tourner les rouleaux.','Aligne 3 symboles pour le jackpot !','100% pour s\'amuser, pas d\'argent réel.'],modes:['solo']},
  supersaut:{emoji:'🦘',title:'Super Saut Deluxe ⭐VIP',color:'c1',cat:'arcade',vip:true,price:'1,23 €',rules:['Cours et saute de plateforme en plateforme.','Ramasse les pièces 🪙.','Saute sur les ennemis 👾 pour les vaincre.','Atteins le drapeau 🏁 !'],modes:['solo']},
};
const LV={e:'Facile',m:'Moyen',h:'Difficile'};
const MODE_LABEL={solo:'🤖 Solo',bot:'⚡ Contre un bot',duo:'👥 À deux (même écran)'};
const MODE_CLASS={solo:'m-solo',bot:'m-bot',duo:'m-duo'};

let curCat='all',curSearch='';
function gameCard(k){const g=GAMES[k];const b=SAVE.best[k];
  const st=b!=null?'★'.repeat(Math.min(3,Math.max(1,stars(k,b)))):'';
  const badge=b!=null?`<span class="badge">${T('best')}: ${b} <span class="st">${st}</span></span>`:'';
  const vipTag=g.vip?`<span class="vipcorner">${(SAVE.vip||[]).includes(k)?'⭐VIP':'🔒'+g.price}</span>`:'';
  return `<button class="card ${g.color} ${g.vip?'vipcard':''}" onclick="sfx('click');openGame('${k}')"><span class="emoji">${g.emoji}</span><span class="t">${g.title.replace(' ⭐VIP','')}</span><span class="d">${g.modes.includes('duo')?(T('deux')):'Solo'}</span>${vipTag}${badge}</button>`;}
const TINY_GAMES=['morpion','memory','taupe','rps','snake','drapeau','intrus','differences','dino','flappy','ludo','echelles','pendu','quiz','basket','foot'];
function renderMenu(){
  setBack(false);applyTheme();
  const cats=['all','reflexion','arcade','memoire','mots','deux'];const lab=CAT_LABEL();
  let chips=cats.map(c=>`<button class="chip ${c===curCat?'on':''}" onclick="setCat('${c}')">${lab[c]}</button>`).join('');
  let keys=Object.keys(GAMES).filter(k=>{const g=GAMES[k];
    if(SAVE.tiny&&!TINY_GAMES.includes(k))return false;
    if(curCat!=='all'&&g.cat!==curCat)return false;
    if(curSearch&&!g.title.toLowerCase().includes(curSearch.toLowerCase()))return false;return true;});
  let cards=keys.map(gameCard).join('')||`<p style="grid-column:1/-1;text-align:center;opacity:.7">Aucun jeu trouvé.</p>`;
  S.innerHTML=`<div class="wrap"><div class="hero"><span class="crown">&#9819;</span><h2>Méga Jeux</h2><div class="line"></div><p>${Object.keys(GAMES).length} ${T('play')} · sans wifi · dès 5 ans</p></div>
    <div class="toolbar">
      <input id="searchBox" class="search" placeholder="${T('search')}" value="${curSearch}" oninput="onSearch(this.value)">
      <div class="quickrow">
        <button class="qbtn" onclick="randomGame()">${T('random')}</button>
        <button class="qbtn" onclick="dailyChallenge()">${T('daily')}</button>
        <button class="qbtn" onclick="showStats()">${T('stats')}</button>
        <button class="qbtn" onclick="showShop()">${T('shop')}</button>
        <button class="qbtn" onclick="showSettings()">⚙️</button>
      </div>
      <div class="chips">${chips}</div>
    </div>
    <div class="grid">${cards}</div>
    <p class="note">🟢 ${T('offline')}</p></div>`;
}
function setCat(c){curCat=c;sfx('click');renderMenu();}
function onSearch(v){curSearch=v;renderMenu();const el=document.getElementById('searchBox');if(el){el.focus();el.setSelectionRange(v.length,v.length);}}
function randomGame(){sfx('click');const ks=SAVE.tiny?TINY_GAMES:Object.keys(GAMES);openGame(ks[Math.random()*ks.length|0]);}

let pendingLevel='e';let curGameKey=null;
function isVipLocked(key){const g=GAMES[key];return g&&g.vip&&!(SAVE.vip||[]).includes(key);}
function unlockVip(key){if(!(SAVE.vip||[]).includes(key)){SAVE.vip=(SAVE.vip||[]).concat(key);persist();}sfx('coin');confetti();}
function vipScreen(key){
  setBack(true);const g=GAMES[key];
  S.innerHTML=`<div class="wrap"><div class="panel vippanel"><div class="vipcrown">⭐</div>
    <h3>${g.emoji} ${g.title.replace(' ⭐VIP','')}</h3>
    <div class="vipbadge">JEU VIP</div>
    <ul style="list-style:none;margin:14px 0;display:flex;flex-direction:column;gap:8px">${g.rules.map(r=>`<li>✦ ${r}</li>`).join('')}</ul>
    <div class="vipprice">${g.price}</div>
    <button class="bigbtn vipbuy" onclick="doVipBuy('${key}')">🔓 Débloquer ce jeu VIP</button>
    <p class="note" style="margin-top:10px">Achat simulé — aucun paiement réel n'est effectué dans cette version.</p>
    <button class="bigbtn" style="background:#ccc;width:100%;margin-top:8px" onclick="renderMenu()">‹ Retour</button>
  </div></div>`;
}
function doVipBuy(key){unlockVip(key);setTimeout(()=>openGame(key),400);}
function openGame(key){
  if(isVipLocked(key)){return vipScreen(key);}
  setBack(true);pendingLevel='e';
  const g=GAMES[key];
  const steps=g.rules.map((r,i)=>`<li><b>${i+1}</b>${r}</li>`).join('');
  const modes=g.modes.map(m=>`<button class="mbtn ${MODE_CLASS[m]}" onclick="startGame('${key}','${m}')">${MODE_LABEL[m]}</button>`).join('');
  S.innerHTML=`<div class="wrap"><div class="howto"><h3>${g.emoji} ${g.title}</h3><div class="sub">${T('how')}</div><ul>${steps}</ul>
    <div class="seclabel">${T('level')}</div>
    <div class="levels">
      <button class="lvbtn lv-e sel" id="lv-e" onclick="pickLevel('e')">😊 ${LV.e}</button>
      <button class="lvbtn lv-m" id="lv-m" onclick="pickLevel('m')">😎 ${LV.m}</button>
      <button class="lvbtn lv-h" id="lv-h" onclick="pickLevel('h')">🔥 ${LV.h}</button>
    </div>
    <div class="seclabel">${T('mode')}</div>
    <div class="modes">${modes}</div>
    <p class="note">${T('selLv')} : <b id="lvName">${LV.e}</b></p></div></div>`;
}
function pickLevel(l){pendingLevel=l;sfx('click');['e','m','h'].forEach(x=>document.getElementById('lv-'+x).classList.toggle('sel',x===l));document.getElementById('lvName').textContent=LV[l];}
function startGame(key,mode,forceLv){
  setBack(true);sfx('click');const lv=forceLv||pendingLevel;curGameKey=key;lastScoreBefore=score;
  ({morpion:Morpion,puissance4:Puissance4,dames:Dames,bataille:Bataille,memory:Memory,simon:Simon,taquin:Taquin,jeu2048:Jeu2048,snake:Snake,basket:Basket,foot:Foot,casse:Casse,course:Course,pendu:Pendu,rps:RPS,quiz:Quiz,imposteur:Imposteur,dobble:Dobble,
    flappy:Flappy,frogger:Frogger,shooter:Shooter,taupe:Taupe,ninja:Ninja,dino:Dino,sudoku:Sudoku,demineur:Demineur,tetris:Tetris,picross:Picross,echecs:Echecs,motmele:MotMele,anagramme:Anagramme,drapeau:Drapeau,calcul:Calcul,differences:Differences,intrus:Intrus,suitechiffres:SuiteChiffres,ludo:Ludo,echelles:Echelles,pictionary:Pictionary,tank:Tank,septfamilles:SeptFamilles,donjon:Donjon,slots:Slots,supersaut:SuperSaut})[key](mode,lv);
}
/* appelé par les jeux quand une partie se termine : pts = score ou null */
function gameEnd(won,pts){recordResult(curGameKey,won,pts);
  if(won)sfx('win');else sfx('lose');
  // défi du jour
  if(dailyActive&&dailyActive===curGameKey&&won){const today=new Date().toISOString().slice(0,10);if(SAVE.dailyDate!==today){SAVE.dailyDate=today;addCoins(30);persist();setTimeout(()=>{const st=document.querySelector('.status');if(st)st.innerHTML+=' · ⭐ Défi du jour réussi ! +30 🪙';},100);}dailyActive=null;}
}
function shell(title,lv){
  window.__paused=false;
  const wrap=document.createElement('div');wrap.className='wrap play';S.innerHTML='';S.appendChild(wrap);
  const tag=document.createElement('div');tag.className='lvtag';tag.textContent='Niveau : '+LV[lv];wrap.appendChild(tag);
  const status=document.createElement('div');status.className='status';wrap.appendChild(status);
  // bouton pause pour les jeux d'arcade
  if(curGameKey&&GAMES[curGameKey]&&GAMES[curGameKey].cat==='arcade'){
    const pb=document.createElement('button');pb.className='pausebtn';pb.textContent='⏸️';pb.id='pauseBtn';
    pb.onclick=()=>{window.__paused=!window.__paused;pb.textContent=window.__paused?'▶️':'⏸️';if(window.__paused){pb.style.background='var(--pop2)';pb.style.color='#000';}else{pb.style.background='rgba(0,0,0,.5)';pb.style.color='#fff';}};
    wrap.appendChild(pb);
  }
  return {wrap,status};
}

/* ========== 1 MORPION ========== */
function Morpion(mode,lv){
  let b=Array(9).fill(''),cur='X',over=false;const sym={X:'❌',O:'⭕'};
  const {wrap,status}=shell('Morpion',lv);
  const grid=document.createElement('div');grid.className='ttt';wrap.appendChild(grid);
  const r=document.createElement('button');r.className='bigbtn';r.textContent='↻ Rejouer';r.onclick=()=>Morpion(mode,lv);wrap.appendChild(r);
  const smart=lv==='h'?1:lv==='m'?0.6:0.25;
  function lab(){if(over)return;status.innerHTML=mode==='duo'?`Tour : <b>${cur==='X'?'J1 ❌':'J2 ⭕'}</b>`:(cur==='X'?'À toi ❌':'Ordi… 🤖');}
  function draw(){grid.innerHTML='';b.forEach((v,i)=>{const c=document.createElement('div');c.textContent=sym[v]||'';c.onclick=()=>play(i);grid.appendChild(c);});}
  function win(x){const L=[[0,1,2],[3,4,5],[6,7,8],[0,3,6],[1,4,7],[2,5,8],[0,4,8],[2,4,6]];for(const l of L)if(x[l[0]]&&x[l[0]]===x[l[1]]&&x[l[1]]===x[l[2]])return x[l[0]];return x.includes('')?null:'draw';}
  function play(i){if(over||b[i])return;if(mode!=='duo'&&cur==='O')return;b[i]=cur;sfx('place');draw();const w=win(b);if(w)return end(w);cur=cur==='X'?'O':'X';lab();if(mode!=='duo'&&cur==='O')setTimeout(bot,400);}
  function bot(){if(over)return;let i;if(Math.random()<smart)i=best();else{const f=b.map((v,k)=>v?-1:k).filter(k=>k>=0);i=f[Math.random()*f.length|0];}b[i]='O';draw();const w=win(b);if(w)return end(w);cur='X';lab();}
  function best(){for(const t of['O','X'])for(let i=0;i<9;i++)if(!b[i]){b[i]=t;if(win(b)===t){b[i]='';return i;}b[i]='';}if(!b[4])return 4;const c=[0,2,6,8].filter(i=>!b[i]);if(c.length)return c[Math.random()*c.length|0];const f=b.map((v,k)=>v?-1:k).filter(k=>k>=0);return f[Math.random()*f.length|0];}
  function end(w){over=true;if(w==='draw'){status.textContent='Égalité 🤝';return;}if(mode==='duo')status.innerHTML=`🎉 ${w==='X'?'J1':'J2'} gagne !`;else if(w==='X'){status.textContent='🎉 Gagné ! +10';addScore(10);confetti();}else status.textContent='🤖 Ordi gagne…';if(w==='X')confetti();}
  draw();lab();
}

/* ========== 2 PUISSANCE 4 ========== */
function Puissance4(mode,lv){
  const C=7,R=6;let b=Array(C*R).fill(0),cur=1,over=false;
  const {wrap,status}=shell('Puissance4',lv);
  const grid=document.createElement('div');grid.className='c4grid';wrap.appendChild(grid);
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Rejouer';rb.onclick=()=>Puissance4(mode,lv);wrap.appendChild(rb);
  const depth=lv==='h'?1:lv==='m'?0.7:0.3;
  function lab(){if(over)return;status.innerHTML=mode==='duo'?`Tour : <b>${cur===1?'J1 🔴':'J2 🟡'}</b>`:(cur===1?'À toi 🔴':'Ordi… 🟡');}
  function draw(){grid.innerHTML='';for(let i=0;i<C*R;i++){const c=document.createElement('div');c.className='c4cell'+(b[i]===1?' c4r':b[i]===2?' c4y':'');c.onclick=()=>drop(i%C);grid.appendChild(c);}}
  function fits(col){for(let r=R-1;r>=0;r--){if(b[r*C+col]===0)return r*C+col;}return -1;}
  function check(p){const dirs=[[0,1],[1,0],[1,1],[1,-1]];for(let r=0;r<R;r++)for(let c=0;c<C;c++){if(b[r*C+c]!==p)continue;for(const[dr,dc]of dirs){let k=1;for(;k<4;k++){const nr=r+dr*k,nc=c+dc*k;if(nr<0||nr>=R||nc<0||nc>=C||b[nr*C+nc]!==p)break;}if(k===4)return true;}}return false;}
  function drop(col){if(over)return;if(mode!=='duo'&&cur===2)return;const i=fits(col);if(i<0)return;b[i]=cur;sfx('place');draw();if(check(cur))return end(cur);if(!b.includes(0))return end(0);cur=cur===1?2:1;lab();if(mode!=='duo'&&cur===2)setTimeout(bot,400);}
  function bot(){if(over)return;let col=-1;
    for(let c=0;c<C;c++){const i=fits(c);if(i<0)continue;b[i]=2;if(check(2)){b[i]=0;col=c;break;}b[i]=0;}
    if(col<0)for(let c=0;c<C;c++){const i=fits(c);if(i<0)continue;b[i]=1;if(check(1)){b[i]=0;col=c;break;}b[i]=0;}
    if(col<0||Math.random()>depth){const av=[];for(let c=0;c<C;c++)if(fits(c)>=0)av.push(c);col=av[Math.random()*av.length|0];}
    const i=fits(col);b[i]=2;draw();if(check(2))return end(2);if(!b.includes(0))return end(0);cur=1;lab();}
  function end(w){over=true;if(w===0){status.textContent='Égalité 🤝';return;}if(mode==='duo')status.innerHTML=`🎉 ${w===1?'J1 🔴':'J2 🟡'} gagne !`;else if(w===1){status.textContent='🎉 Gagné ! +12';addScore(12);confetti();}else status.textContent='🤖 Ordi gagne…';if(w===1)confetti();}
  draw();lab();
}

/* ========== 3 DAMES ========== */
function Dames(mode,lv){
  let b=Array(64).fill(0);for(let i=0;i<64;i++){const r=i/8|0,c=i%8;if((r+c)%2===1){if(r<3)b[i]='b';else if(r>4)b[i]='r';}}
  let turn='r',sel=-1,over=false,moves=[];const isR=p=>p==='r'||p==='R',isB=p=>p==='b'||p==='B';const own=p=>turn==='r'?isR(p):isB(p);
  const {wrap,status}=shell('Dames',lv);
  const board=document.createElement('div');board.className='dboard';wrap.appendChild(board);
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Rejouer';rb.onclick=()=>Dames(mode,lv);wrap.appendChild(rb);
  const smart=lv==='h'?1:lv==='m'?0.6:0.2;
  function lab(){if(over)return;status.innerHTML=mode==='duo'?`Tour : <b>${turn==='r'?'J1 🔴':'J2 ⚫'}</b>`:(turn==='r'?'À toi 🔴':'Ordi… 🤖');}
  function gen(p){const caps=[],simp=[];for(let i=0;i<64;i++){const pc=b[i];if(!pc)continue;if(p==='r'&&!isR(pc))continue;if(p==='b'&&!isB(pc))continue;const r=i/8|0,c=i%8;const king=pc===pc.toUpperCase();const dirs=king?[[1,1],[1,-1],[-1,1],[-1,-1]]:(isR(pc)?[[-1,1],[-1,-1]]:[[1,1],[1,-1]]);for(const[dr,dc]of dirs){const nr=r+dr,nc=c+dc;if(nr<0||nr>7||nc<0||nc>7)continue;const ni=nr*8+nc;if(b[ni]===0)simp.push({from:i,to:ni,cap:-1});else{const foe=(p==='r')?isB(b[ni]):isR(b[ni]);if(foe){const jr=r+2*dr,jc=c+2*dc;if(jr>=0&&jr<8&&jc>=0&&jc<8&&b[jr*8+jc]===0)caps.push({from:i,to:jr*8+jc,cap:ni});}}}}return caps.length?caps:simp;}
  function draw(){board.innerHTML='';for(let i=0;i<64;i++){const r=i/8|0,c=i%8;const cell=document.createElement('div');cell.className='dcell '+((r+c)%2?'ddark':'dlight');if(sel===i)cell.classList.add('dsel');if(moves.some(m=>m.to===i&&m.from===sel))cell.classList.add('dmove');if(b[i]){const p=document.createElement('div');p.className='piece '+(isR(b[i])?'p-r':'p-b');if(b[i]===b[i].toUpperCase())p.classList.add('king');cell.appendChild(p);}cell.onclick=()=>click(i);board.appendChild(cell);}}
  function click(i){if(over)return;if(mode!=='duo'&&turn==='b')return;const all=gen(turn);if(sel>=0){const mv=moves.find(m=>m.to===i&&m.from===sel);if(mv)return move(mv);}if(own(b[i])&&all.some(m=>m.from===i)){sel=i;moves=all.filter(m=>m.from===i);draw();}else{sel=-1;moves=[];draw();}}
  function move(mv){b[mv.to]=b[mv.from];b[mv.from]=0;if(mv.cap>=0){b[mv.cap]=0;sfx('capture');}const r=mv.to/8|0;if(b[mv.to]==='r'&&r===0)b[mv.to]='R';if(b[mv.to]==='b'&&r===7)b[mv.to]='B';sel=-1;moves=[];draw();if(end())return;turn=turn==='r'?'b':'r';lab();if(mode!=='duo'&&turn==='b')setTimeout(bot,400);}
  function bot(){if(over)return;const mv=gen('b');if(!mv.length)return fin('r');mv.sort((a,c)=>(c.cap>=0)-(a.cap>=0));let pick;if(Math.random()<smart){const top=mv.filter(m=>(m.cap>=0)===(mv[0].cap>=0));pick=top[Math.random()*top.length|0];}else pick=mv[Math.random()*mv.length|0];b[pick.to]=b[pick.from];b[pick.from]=0;if(pick.cap>=0)b[pick.cap]=0;const rr=pick.to/8|0;if(b[pick.to]==='b'&&rr===7)b[pick.to]='B';draw();if(end())return;turn='r';lab();}
  function end(){const rc=b.filter(isR).length,bc=b.filter(isB).length;if(rc===0)return fin('b');if(bc===0)return fin('r');return false;}
  function fin(w){over=true;if(mode==='duo')status.innerHTML=`🎉 ${w==='r'?'J1 🔴':'J2 ⚫'} gagne !`;else if(w==='r'){status.textContent='🎉 Gagné ! +15';addScore(15);confetti();}else status.textContent='🤖 Ordi gagne…';if(w==='r')confetti();return true;}
  draw();lab();
}

/* ========== 4 BATAILLE NAVALE ========== */
function Bataille(mode,lv){
  const N=6;const fleet=lv==='e'?[3,2]:lv==='m'?[3,2,2]:[4,3,2,2];
  let grid=Array(N*N).fill(0),shots=Array(N*N).fill(0),left;
  // place ships
  function place(){grid=Array(N*N).fill(0);for(const len of fleet){let ok=false;while(!ok){const hor=Math.random()<.5;const r=Math.random()*N|0,c=Math.random()*N|0;const cells=[];let good=true;for(let k=0;k<len;k++){const rr=hor?r:r+k,cc=hor?c+k:c;if(rr>=N||cc>=N||grid[rr*N+cc]){good=false;break;}cells.push(rr*N+cc);}if(good){cells.forEach(x=>grid[x]=1);ok=true;}}}}
  place();left=grid.filter(x=>x).length;
  const {wrap,status}=shell('Bataille',lv);
  status.textContent=`Coule la flotte ! ${fleet.length} bateaux`;
  const bd=document.createElement('div');bd.className='bnboard';wrap.appendChild(bd);
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Rejouer';rb.onclick=()=>Bataille(mode,lv);wrap.appendChild(rb);
  let tries=0;
  function draw(){bd.innerHTML='';for(let i=0;i<N*N;i++){const c=document.createElement('div');c.className='bncell';if(shots[i]===1){c.classList.add('bnhit');c.textContent='💥';}else if(shots[i]===2){c.classList.add('bnmiss');c.textContent='🌊';}c.onclick=()=>fire(i);bd.appendChild(c);}}
  function fire(i){if(shots[i])return;tries++;if(grid[i]){shots[i]=1;left--;if(left===0){status.innerHTML=`🎉 Flotte coulée en ${tries} tirs ! +15`;addScore(15);confetti();}else status.textContent=`💥 Touché ! Reste ${left} cases`;}else{shots[i]=2;status.textContent='🌊 À l\'eau…';}draw();}
  draw();
}

/* ========== 5 MEMORY ========== */
function Memory(mode,lv){
  const icons=['🐶','🐱','🦊','🐸','🐵','🦁','🐼','🐯','🐰','🐨'];
  const pairs=lv==='e'?6:lv==='m'?8:10;const cols=lv==='h'?5:4;
  let deck=[...icons.slice(0,pairs),...icons.slice(0,pairs)].sort(()=>Math.random()-.5);
  let flip=[],matched=[],lock=false,scores=[0,0],pl=0,moves=0;
  const {wrap,status}=shell('Memory',lv);
  const grid=document.createElement('div');grid.className='mboard';grid.style.gridTemplateColumns=`repeat(${cols},64px)`;wrap.appendChild(grid);
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Rejouer';rb.onclick=()=>Memory(mode,lv);wrap.appendChild(rb);
  function lab(){status.innerHTML=mode==='duo'?`J1:${scores[0]} · J2:${scores[1]} — Tour <b>${pl===0?'J1':'J2'}</b>`:`Coups:${moves} — ${matched.length/2}/${pairs}`;}
  function draw(){grid.innerHTML='';deck.forEach((ic,i)=>{const c=document.createElement('div');c.className='mcard';if(flip.includes(i)||matched.includes(i))c.classList.add('flip');c.innerHTML=`<div class="mface mfront">?</div><div class="mface mback">${ic}</div>`;c.onclick=()=>fl(i);grid.appendChild(c);});}
  function fl(i){if(lock||flip.includes(i)||matched.includes(i))return;flip.push(i);draw();if(flip.length===2){moves++;lock=true;const[a,b2]=flip;if(deck[a]===deck[b2]){sfx('pop');matched.push(a,b2);if(mode==='duo')scores[pl]++;flip=[];lock=false;lab();draw();if(matched.length===deck.length)win();}else setTimeout(()=>{flip=[];lock=false;if(mode==='duo')pl=pl?0:1;lab();draw();},800);}else lab();}
  function win(){if(mode==='duo'){const w=scores[0]>scores[1]?'J1':scores[1]>scores[0]?'J2':'Égalité';status.innerHTML=`🎉 ${w} gagne ! (${scores[0]}-${scores[1]})`;}else{status.textContent=`🎉 Gagné en ${moves} coups ! +10`;addScore(10);}confetti();}
  draw();lab();
}

/* ========== 6 SIMON ========== */
function Simon(mode,lv){
  const cols=['#ff4d6d','#19e3c2','#ffd23f','#4dd7ff'];let seq=[],idx=0,playing=false;
  const speed=lv==='e'?700:lv==='m'?500:330;
  const {wrap,status}=shell('Simon',lv);
  status.textContent='Mémorise la suite !';
  const pad=document.createElement('div');pad.style.display='grid';pad.style.gridTemplateColumns='110px 110px';pad.style.gap='10px';wrap.appendChild(pad);
  const cells=cols.map((c,i)=>{const d=document.createElement('div');d.style.cssText=`width:110px;height:110px;border-radius:18px;background:${c};opacity:.45;cursor:pointer;transition:.1s;`;d.onclick=()=>tap(i);pad.appendChild(d);return d;});
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='▶ Commencer';rb.onclick=()=>{seq=[];next();};wrap.appendChild(rb);
  function flash(i){return new Promise(r=>{cells[i].style.opacity='1';setTimeout(()=>{cells[i].style.opacity='.45';setTimeout(r,150);},speed);});}
  async function next(){idx=0;seq.push(Math.random()*4|0);playing=false;status.textContent=`Regarde… (niveau ${seq.length})`;for(const s of seq)await flash(s);playing=true;status.textContent='À toi de répéter !';}
  function tap(i){if(!playing)return;sfx('bip');cells[i].style.opacity='1';setTimeout(()=>cells[i].style.opacity='.45',120);if(i===seq[idx]){idx++;if(idx===seq.length){playing=false;addScore(2);setTimeout(next,600);}}else{playing=false;status.innerHTML=`❌ Raté ! Score : ${seq.length-1}. +${(seq.length-1)*2}`;addScore((seq.length-1)*2);if(seq.length>3)confetti();}}
}

/* ========== 7 TAQUIN ========== */
function Taquin(mode,lv){
  const sz=lv==='h'?4:3;let tiles=[];
  function solv(){let a;do{a=[...Array(sz*sz).keys()];for(let i=a.length-1;i>0;i--){const j=Math.random()*(i+1)|0;[a[i],a[j]]=[a[j],a[i]];}}while(!solvable(a)||done(a));return a;}
  function solvable(a){let inv=0;const f=a.filter(x=>x!==0);for(let i=0;i<f.length;i++)for(let j=i+1;j<f.length;j++)if(f[i]>f[j])inv++;if(sz%2)return inv%2===0;const row=(sz-(a.indexOf(0)/sz|0));return (inv+row)%2===0;}
  function done(a){for(let i=0;i<a.length-1;i++)if(a[i]!==i+1)return false;return a[a.length-1]===0;}
  tiles=solv();
  const {wrap,status}=shell('Taquin',lv);
  status.textContent='Remets dans l\'ordre !';
  const g=document.createElement('div');g.className='taquin';g.style.gridTemplateColumns=`repeat(${sz},82px)`;wrap.appendChild(g);
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Mélanger';rb.onclick=()=>Taquin(mode,lv);wrap.appendChild(rb);
  let mv=0;
  function draw(){g.innerHTML='';tiles.forEach((t,i)=>{const c=document.createElement('div');c.className='tqc'+(t===0?' empty':'');c.textContent=t||'';c.onclick=()=>move(i);g.appendChild(c);});}
  function move(i){const z=tiles.indexOf(0);const r=i/sz|0,cc=i%sz,zr=z/sz|0,zc=z%sz;if(Math.abs(r-zr)+Math.abs(cc-zc)===1){[tiles[i],tiles[z]]=[tiles[z],tiles[i]];mv++;sfx('place');draw();if(done(tiles)){status.innerHTML=`🎉 Résolu en ${mv} coups ! +12`;addScore(12);confetti();}}}
  draw();
}

/* ========== 8 2048 ========== */
function Jeu2048(mode,lv){
  const target=lv==='e'?256:lv==='m'?512:1024;
  let g=Array(16).fill(0);
  const cols={2:'#eee4da',4:'#ede0c8',8:'#f2b179',16:'#f59563',32:'#f67c5f',64:'#f65e3b',128:'#edcf72',256:'#edcc61',512:'#edc850',1024:'#edc53f',2048:'#edc22e'};
  const {wrap,status}=shell('2048',lv);
  status.textContent=`Atteins ${target} !`;
  const grid=document.createElement('div');grid.className='g2048';wrap.appendChild(grid);
  const pad=document.createElement('div');pad.className='dirpad';pad.innerHTML=`<div class="blank"></div><button data-d="U">▲</button><div class="blank"></div><button data-d="L">◀</button><button data-d="D">▼</button><button data-d="R">▶</button>`;wrap.appendChild(pad);
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Rejouer';rb.onclick=()=>Jeu2048(mode,lv);wrap.appendChild(rb);
  pad.querySelectorAll('button').forEach(b=>b.onclick=()=>step(b.dataset.d));
  function add(){const e=[];g.forEach((v,i)=>{if(!v)e.push(i);});if(!e.length)return;g[e[Math.random()*e.length|0]]=Math.random()<.9?2:4;}
  function draw(){grid.innerHTML='';g.forEach(v=>{const t=document.createElement('div');t.className='t2048';t.textContent=v||'';if(v){t.style.background=cols[v]||'#3c3a32';t.style.color=v>4?'#f9f6f2':'#776e65';}grid.appendChild(t);});}
  function step(d){const before=g.join(',');let won=false;
    const lines=[];for(let i=0;i<4;i++){let line=[];for(let j=0;j<4;j++){let idx;if(d==='L')idx=i*4+j;else if(d==='R')idx=i*4+(3-j);else if(d==='U')idx=j*4+i;else idx=(3-j)*4+i;line.push(idx);}lines.push(line);}
    for(const line of lines){let vals=line.map(i=>g[i]).filter(x=>x);for(let k=0;k<vals.length-1;k++)if(vals[k]===vals[k+1]){vals[k]*=2;if(vals[k]>=target)won=true;addScore(1);vals.splice(k+1,1);}while(vals.length<4)vals.push(0);line.forEach((i,k)=>g[i]=vals[k]);}
    if(g.join(',')!==before)add();draw();
    if(won){status.innerHTML=`🎉 ${target} atteint ! Bravo ! +20`;addScore(20);confetti();return;}
    if(!g.includes(0)&&!canMove()){status.textContent='Fini ! Plus de coups possibles.';}}
  function canMove(){for(let i=0;i<16;i++){if((i%4<3&&g[i]===g[i+1])||(i<12&&g[i]===g[i+4]))return true;}return false;}
  // swipe
  let sx,sy;grid.addEventListener('touchstart',e=>{sx=e.touches[0].clientX;sy=e.touches[0].clientY;});
  grid.addEventListener('touchend',e=>{const dx=e.changedTouches[0].clientX-sx,dy=e.changedTouches[0].clientY-sy;if(Math.abs(dx)>Math.abs(dy))step(dx>0?'R':'L');else step(dy>0?'D':'U');});
  add();add();draw();
}

/* ========== 9 SNAKE ========== */
function Snake(mode,lv){
  const {wrap,status}=shell('Snake',lv);
  const sz=16,n=18;const cv=document.createElement('canvas');cv.id='snk';cv.width=sz*n;cv.height=sz*n;wrap.appendChild(cv);
  const pad=document.createElement('div');pad.className='dirpad';pad.innerHTML=`<div class="blank"></div><button data-d="U">▲</button><div class="blank"></div><button data-d="L">◀</button><button data-d="D">▼</button><button data-d="R">▶</button>`;wrap.appendChild(pad);
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Rejouer';rb.onclick=()=>Snake(mode,lv);wrap.appendChild(rb);
  const ctx=cv.getContext('2d');let snake=[{x:8,y:8}],dir={x:1,y:0},food=rndF(),pts=0,alive=true;
  const speed=lv==='e'?170:lv==='m'?120:80;
  function rndF(){return{x:Math.random()*n|0,y:Math.random()*n|0};}
  pad.querySelectorAll('button').forEach(b=>b.onclick=()=>{const d=b.dataset.d;const nd={U:{x:0,y:-1},D:{x:0,y:1},L:{x:-1,y:0},R:{x:1,y:0}}[d];if(nd.x!==-dir.x||nd.y!==-dir.y)if(!(nd.x===-dir.x&&nd.y===-dir.y))dir=nd;});
  document.onkeydown=e=>{const m={ArrowUp:{x:0,y:-1},ArrowDown:{x:0,y:1},ArrowLeft:{x:-1,y:0},ArrowRight:{x:1,y:0}}[e.key];if(m&&(m.x!==-dir.x||m.y!==-dir.y))dir=m;};
  status.textContent='🍎 0';
  function tick(){if(!alive)return;const h={x:snake[0].x+dir.x,y:snake[0].y+dir.y};
    if(h.x<0||h.y<0||h.x>=n||h.y>=n||snake.some(s=>s.x===h.x&&s.y===h.y)){alive=false;status.innerHTML=`💀 Fini ! 🍎 ${pts} · +${pts*3}`;addScore(pts*3);if(pts>3)confetti();return;}
    snake.unshift(h);if(h.x===food.x&&h.y===food.y){pts++;sfx('coin');status.textContent='🍎 '+pts;do{food=rndF();}while(snake.some(s=>s.x===food.x&&s.y===food.y));}else snake.pop();
    ctx.clearRect(0,0,cv.width,cv.height);ctx.fillStyle='#ff4d6d';ctx.fillRect(food.x*sz+2,food.y*sz+2,sz-4,sz-4);
    const sc=SAVE.skin.snake||'#aef078';snake.forEach((s,i)=>{ctx.fillStyle=i===0?sc:sc+'cc';ctx.fillRect(s.x*sz+1,s.y*sz+1,sz-2,sz-2);});
    setTimeout(tick,speed);}
  tick();
}

/* ========== 10 BASKET ========== */
function Basket(mode,lv){
  const {wrap,status}=shell('Basket',lv);
  const time0=lv==='e'?40:lv==='m'?30:22;
  const cv=document.createElement('canvas');cv.id='bcanvas';cv.width=320;cv.height=440;wrap.appendChild(cv);
  const ctx=cv.getContext('2d');let pts=0,time=time0,running=true;
  const hoop={x:160,y:90,w:lv==='h'?48:64};let ball={x:160,y:400,vx:0,vy:0,r:16,flying:false},drag=null;
  function reset(){ball={x:160,y:400,vx:0,vy:0,r:16,flying:false};}
  const timer=setInterval(()=>{time--;status.textContent=`⏱ ${time}s · 🏀 ${pts}`;if(time<=0){clearInterval(timer);running=false;status.innerHTML=`Fini ! 🏀 <b>${pts}</b> · +${pts*2}`;addScore(pts*2);if(pts>0)confetti();}},1000);
  status.textContent=`⏱ ${time}s · 🏀 0`;
  function pos(e){const r=cv.getBoundingClientRect();const t=e.touches?e.touches[0]:e;return{x:(t.clientX-r.left)*cv.width/r.width,y:(t.clientY-r.top)*cv.height/r.height};}
  cv.addEventListener('touchstart',s=>{if(ball.flying||!running)return;drag=pos(s);s.preventDefault();});
  cv.addEventListener('mousedown',s=>{if(ball.flying||!running)return;drag=pos(s);});
  cv.addEventListener('touchmove',e=>{if(drag)e.preventDefault();},{passive:false});
  function rel(e){if(!drag||ball.flying||!running)return;const p=pos(e.changedTouches?{clientX:e.changedTouches[0].clientX,clientY:e.changedTouches[0].clientY}:e);ball.vx=(p.x-drag.x)*.12;ball.vy=(p.y-drag.y)*.16;ball.flying=true;drag=null;}
  cv.addEventListener('touchend',rel);cv.addEventListener('mouseup',rel);
  function loop(){ctx.clearRect(0,0,320,440);ctx.fillStyle='#ff4d6d';ctx.fillRect(hoop.x-hoop.w/2-8,hoop.y-30,8,60);ctx.strokeStyle='#ffd23f';ctx.lineWidth=4;ctx.beginPath();ctx.moveTo(hoop.x-hoop.w/2,hoop.y);ctx.lineTo(hoop.x+hoop.w/2,hoop.y);ctx.stroke();
    if(ball.flying){ball.vy+=.45;ball.x+=ball.vx;ball.y+=ball.vy;if(ball.vy>0&&Math.abs(ball.x-hoop.x)<hoop.w/2-4&&Math.abs(ball.y-hoop.y)<14){pts++;sfx('pop');burst(window.innerWidth/2,120,{n:8,emojis:['🏀']});status.textContent=`⏱ ${time}s · 🏀 ${pts}`;reset();}if(ball.y>460||ball.x<-30||ball.x>350)reset();}
    ctx.fillStyle=SAVE.skin.ball||'#ff8a2b';ctx.beginPath();ctx.arc(ball.x,ball.y,ball.r,0,7);ctx.fill();ctx.strokeStyle='#7a3a00';ctx.lineWidth=2;ctx.stroke();
    if(drag){ctx.strokeStyle='rgba(255,255,255,.4)';ctx.beginPath();ctx.moveTo(ball.x,ball.y);ctx.lineTo(drag.x,drag.y);ctx.stroke();}
    if(running||ball.flying)requestAnimationFrame(loop);}
  loop();
}

/* ========== 11 FOOT ========== */
function Foot(mode,lv){
  const {wrap,status}=shell('Foot',lv);
  const max=5;const saveZone=lv==='e'?26:lv==='m'?34:44;
  const cv=document.createElement('canvas');cv.id='fcanvas';cv.width=320;cv.height=380;wrap.appendChild(cv);
  const ctx=cv.getContext('2d');let goals=0,shots=0,active=true,ball={x:160,y:330},drag=null,keeper={x:160};
  status.textContent='Glisse pour tirer ! ⚽';
  function pos(e){const r=cv.getBoundingClientRect();const t=e.touches?e.touches[0]:e;return{x:(t.clientX-r.left)*cv.width/r.width,y:(t.clientY-r.top)*cv.height/r.height};}
  cv.addEventListener('touchstart',s=>{if(!active)return;drag=pos(s);s.preventDefault();});
  cv.addEventListener('mousedown',s=>{if(!active)return;drag=pos(s);});
  cv.addEventListener('touchmove',e=>{if(drag){drag=pos(e);render();e.preventDefault();}},{passive:false});
  cv.addEventListener('mousemove',e=>{if(drag){drag=pos(e);render();}});
  cv.addEventListener('touchend',e=>shoot(e.changedTouches[0]));cv.addEventListener('mouseup',e=>shoot(e));
  function shoot(e){if(!drag||!active)return;const r=cv.getBoundingClientRect();const ex=(e.clientX-r.left)*cv.width/r.width;const tx=160+(ex-drag.x)*1.6;const kx=40+Math.random()*240;active=false;shots++;let p=0;const sx=ball.x,sy=ball.y;
    (function fly(){p+=.04;keeper.x=160+(kx-160)*Math.min(1,p*1.4);ball.x=sx+(Math.max(40,Math.min(280,tx))-sx)*p;ball.y=sy+(80-sy)*p;render();if(p<1)requestAnimationFrame(fly);else judge(ball.x,kx);})();drag=null;}
  function judge(bx,kx){const saved=Math.abs(bx-kx)<saveZone;if(!saved&&bx>40&&bx<280){goals++;status.textContent=`⚽ BUT ! (${goals}/${shots})`;}else status.textContent=`🧤 Arrêté ! (${goals}/${shots})`;
    if(shots>=max)setTimeout(()=>{status.innerHTML=`Fini ! ⚽ <b>${goals}/${max}</b> · +${goals*4}`;addScore(goals*4);if(goals>0)confetti();},800);
    else setTimeout(()=>{ball={x:160,y:330};keeper={x:160};active=true;render();},900);}
  function render(){ctx.clearRect(0,0,320,380);ctx.strokeStyle='#fff';ctx.lineWidth=5;ctx.strokeRect(40,40,240,90);ctx.fillStyle='#ffd23f';ctx.fillRect(keeper.x-22,70,44,46);ctx.fillStyle='#0a0c1f';ctx.beginPath();ctx.arc(keeper.x,66,11,0,7);ctx.fill();
    ctx.fillStyle='#fff';ctx.beginPath();ctx.arc(ball.x,ball.y,13,0,7);ctx.fill();ctx.strokeStyle='#000';ctx.lineWidth=2;ctx.stroke();
    if(drag){ctx.strokeStyle='rgba(255,255,255,.5)';ctx.lineWidth=3;ctx.beginPath();ctx.moveTo(160,330);ctx.lineTo(drag.x,drag.y);ctx.stroke();}}
  render();
}

/* ========== 12 CASSE-BRIQUES ========== */
function Casse(mode,lv){
  const {wrap,status}=shell('Casse',lv);
  const cv=document.createElement('canvas');cv.id='brk';cv.width=320;cv.height=400;wrap.appendChild(cv);
  const ctx=cv.getContext('2d');const rows=lv==='e'?3:lv==='m'?4:5,cols=6;
  const sp=lv==='e'?3:lv==='m'?4.2:5.5;
  let bricks=[];for(let r=0;r<rows;r++)for(let c=0;c<cols;c++)bricks.push({x:8+c*51,y:30+r*22,alive:1});
  let pad={x:130,w:lv==='h'?54:72},ball={x:160,y:300,vx:sp,vy:-sp,r:7},alive=true,broken=0;
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Rejouer';rb.onclick=()=>Casse(mode,lv);wrap.appendChild(rb);
  status.textContent='Casse les briques !';
  function move(e){const r=cv.getBoundingClientRect();const t=e.touches?e.touches[0]:e;pad.x=Math.max(0,Math.min(320-pad.w,(t.clientX-r.left)*cv.width/r.width-pad.w/2));}
  cv.addEventListener('touchmove',e=>{move(e);e.preventDefault();},{passive:false});cv.addEventListener('mousemove',move);
  const bcol=['#ff4d6d','#ffd23f','#19e3c2','#9b5de5','#4dd7ff'];
  function loop(){if(!alive)return;if(window.__paused){requestAnimationFrame(loop);return;}ctx.clearRect(0,0,320,400);
    bricks.forEach((b,i)=>{if(b.alive){ctx.fillStyle=bcol[(b.y/22|0)%5];ctx.fillRect(b.x,b.y,46,16);}});
    ctx.fillStyle='#fff';ctx.fillRect(pad.x,380,pad.w,10);
    ball.x+=ball.vx;ball.y+=ball.vy;if(ball.x<ball.r||ball.x>320-ball.r)ball.vx*=-1;if(ball.y<ball.r)ball.vy*=-1;
    if(ball.y>372&&ball.y<384&&ball.x>pad.x&&ball.x<pad.x+pad.w){ball.vy=-Math.abs(ball.vy);ball.vx+=(ball.x-(pad.x+pad.w/2))*.05;}
    if(ball.y>400){alive=false;status.innerHTML=`💀 Perdu ! ${broken} briques · +${broken*2}`;addScore(broken*2);return;}
    bricks.forEach(b=>{if(b.alive&&ball.x>b.x&&ball.x<b.x+46&&ball.y>b.y&&ball.y<b.y+16){b.alive=0;ball.vy*=-1;broken++;}});
    ctx.fillStyle='#ffd23f';ctx.beginPath();ctx.arc(ball.x,ball.y,ball.r,0,7);ctx.fill();
    if(broken===bricks.length){alive=false;status.innerHTML=`🎉 Toutes cassées ! +${broken*2+10}`;addScore(broken*2+10);confetti();return;}
    requestAnimationFrame(loop);}
  loop();
}

/* ========== 13 COURSE ESQUIVE ========== */
function Course(mode,lv){
  const {wrap,status}=shell('Course',lv);
  const cv=document.createElement('canvas');cv.id='run';cv.width=240;cv.height=400;wrap.appendChild(cv);
  const pad=document.createElement('div');pad.style.cssText='display:flex;gap:30px;';
  const L=document.createElement('button'),R=document.createElement('button');[L,R].forEach((b,i)=>{b.className='bigbtn';b.textContent=i?'▶':'◀';b.style.width='90px';pad.appendChild(b);});wrap.appendChild(pad);
  const ctx=cv.getContext('2d');const lanes=[40,100,160];let lane=1,cars=[],t=0,alive=true,dist=0;
  const spawn=lv==='e'?70:lv==='m'?48:32,vy=lv==='e'?3:lv==='m'?4.5:6;
  L.onclick=()=>{if(lane>0)lane--;};R.onclick=()=>{if(lane<2)lane++;};
  document.onkeydown=e=>{if(e.key==='ArrowLeft'&&lane>0)lane--;if(e.key==='ArrowRight'&&lane<2)lane++;};
  status.textContent='Évite les voitures !';
  function loop(){if(!alive)return;if(window.__paused){requestAnimationFrame(loop);return;}t++;dist++;ctx.clearRect(0,0,240,400);
    ctx.strokeStyle='rgba(255,255,255,.3)';ctx.setLineDash([14,14]);[70,130].forEach(x=>{ctx.beginPath();ctx.moveTo(x,(t*vy)%28-28);ctx.lineTo(x,400);ctx.stroke();});ctx.setLineDash([]);
    if(t%spawn===0)cars.push({lane:Math.random()*3|0,y:-50});
    cars.forEach(c=>{c.y+=vy;ctx.fillStyle='#ff4d6d';ctx.fillRect(lanes[c.lane],c.y,40,60);});
    cars=cars.filter(c=>c.y<420);
    ctx.fillStyle='#aef078';ctx.fillRect(lanes[lane],330,40,60);
    if(cars.some(c=>c.lane===lane&&c.y>270&&c.y<390)){alive=false;status.innerHTML=`💥 Crash ! Distance ${dist} · +${dist/10|0}`;addScore(dist/10|0);if(dist>500)confetti();return;}
    if(t%20===0)status.textContent='🏁 '+dist;
    requestAnimationFrame(loop);}
  loop();
}

/* ========== 14 PENDU ========== */
function Pendu(mode,lv){
  const banks={e:['CHAT','LUNE','POMME','VELO','SOLEIL','FLEUR','MAISON','BALLON'],m:['ORDINATEUR','GIRAFE','MONTAGNE','BIBLIOTHEQUE','PAPILLON','CHOCOLAT'],h:['ANTICONSTITUTIONNEL','PARALLELEPIPEDE','HIPPOPOTAME','EXTRAORDINAIRE']};
  const word=banks[lv][Math.random()*banks[lv].length|0];
  const maxErr=lv==='e'?8:lv==='m'?6:5;let errs=0,found=new Set();
  const {wrap,status}=shell('Pendu',lv);
  const cont=document.createElement('div');cont.className='pendu';wrap.appendChild(cont);
  const hang=document.createElement('div');hang.style.fontSize='30px';cont.appendChild(hang);
  const disp=document.createElement('div');disp.className='penword';cont.appendChild(disp);
  const kb=document.createElement('div');kb.className='keys';cont.appendChild(kb);
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Nouveau mot';rb.onclick=()=>Pendu(mode,lv);wrap.appendChild(rb);
  const figs=['😀','🙂','😐','😟','😣','😖','😵','💀','⚰️'];
  function show(){disp.textContent=word.split('').map(c=>found.has(c)?c:'_').join(' ');hang.textContent=figs[Math.min(errs,figs.length-1)];status.textContent=`Erreurs : ${errs}/${maxErr}`;}
  function guess(c,btn){btn.disabled=true;if(word.includes(c))found.add(c);else errs++;show();
    if(word.split('').every(x=>found.has(x))){status.innerHTML=`🎉 Trouvé : ${word} ! +12`;addScore(12);confetti();kb.querySelectorAll('button').forEach(b=>b.disabled=true);}
    else if(errs>=maxErr){status.innerHTML=`💀 Perdu ! Le mot : ${word}`;kb.querySelectorAll('button').forEach(b=>b.disabled=true);}}
  'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.split('').forEach(c=>{const b=document.createElement('button');b.className='key';b.textContent=c;b.onclick=()=>guess(c,b);kb.appendChild(b);});
  show();
}

/* ========== 15 PIERRE FEUILLE CISEAUX ========== */
function RPS(mode,lv){
  const {wrap,status}=shell('RPS',lv);
  let me=0,foe=0,target=5,p1pick=null;
  const opts=[['Pierre','✊'],['Feuille','✋'],['Ciseaux','✌️']];
  status.textContent=mode==='duo'?'J1 choisis (en cachette) 👇':'Choisis ! Premier à 5';
  const row=document.createElement('div');row.className='rps';wrap.appendChild(row);
  const sc=document.createElement('div');sc.style.fontWeight='600';wrap.appendChild(sc);
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Rejouer';rb.onclick=()=>RPS(mode,lv);wrap.appendChild(rb);
  function score(){sc.innerHTML=mode==='duo'?`🔴 J1 : ${me} · 🔵 J2 : ${foe}`:`Toi : ${me} · 🤖 : ${foe}`;}
  function botPick(){if(lv==='e')return Math.random()*3|0;return Math.random()*3|0;}
  function beats(a,b){return (a===0&&b===2)||(a===1&&b===0)||(a===2&&b===1);}
  function resolve(a,b){if(a===b){status.textContent='Égalité ! Rejoue';}else if(beats(a,b)){me++;sfx('pop');status.textContent=`✅ ${opts[a][1]} bat ${opts[b][1]} !`;}else{foe++;status.textContent=`❌ ${opts[b][1]} bat ${opts[a][1]}…`;}score();
    if(me>=target||foe>=target){const w=mode==='duo'?(me>foe?'J1':'J2'):(me>foe?'Toi':'le bot');status.innerHTML=`🎉 ${w} gagne la manche !`+(me>foe?' +15':'');if(me>foe){addScore(15);confetti();}row.querySelectorAll('button').forEach(b=>b.disabled=true);}}
  opts.forEach((o,i)=>{const b=document.createElement('button');b.textContent=o[1];b.onclick=()=>{
    if(mode==='duo'){if(p1pick===null){p1pick=i;status.textContent='J2 à toi de choisir 👇';}else{resolve(p1pick,i);p1pick=null;if(me<target&&foe<target)status.textContent+=' — J1 rejoue';}}
    else resolve(i,botPick());};row.appendChild(b);});
  score();
}

/* ========== 16 QUIZ ========== */
function Quiz(mode,lv){
  const all={e:[
    {q:'Quelle couleur en mélangeant bleu et jaune ?',o:['Vert','Orange','Violet','Rose'],a:0},
    {q:'Combien de pattes a une araignée ?',o:['6','8','4','10'],a:1},
    {q:'Quel animal fait "miaou" ?',o:['Chien','Chat','Vache','Coq'],a:1},
    {q:'Quelle est la planète où on vit ?',o:['Mars','Lune','Terre','Soleil'],a:2},
    {q:'Combien font 5 + 3 ?',o:['7','8','9','6'],a:1},
  ],m:[
    {q:'Capitale de la France ?',o:['Lyon','Marseille','Paris','Nice'],a:2},
    {q:'Combien de continents ?',o:['5','6','7','8'],a:2},
    {q:'Quel est le plus grand océan ?',o:['Atlantique','Pacifique','Indien','Arctique'],a:1},
    {q:'Qui a peint la Joconde ?',o:['Picasso','Van Gogh','De Vinci','Monet'],a:2},
    {q:'Combien font 12 × 3 ?',o:['36','24','42','33'],a:0},
  ],h:[
    {q:'Symbole chimique de l\'or ?',o:['Or','Au','Ag','Go'],a:1},
    {q:'En quelle année l\'homme a marché sur la Lune ?',o:['1969','1959','1972','1965'],a:0},
    {q:'Plus grande planète du système solaire ?',o:['Saturne','Terre','Jupiter','Neptune'],a:2},
    {q:'Racine carrée de 144 ?',o:['11','12','14','13'],a:1},
    {q:'Quel pays a la plus grande population ?',o:['Inde','USA','Chine','Brésil'],a:0},
  ]};
  let qs=[...all[lv]].sort(()=>Math.random()-.5),idx=0,good=0;
  const {wrap,status}=shell('Quiz',lv);
  const qd=document.createElement('div');qd.style.cssText='font-weight:600;font-size:17px;text-align:center;margin-bottom:6px;';wrap.appendChild(qd);
  const od=document.createElement('div');od.className='quizopt';wrap.appendChild(od);
  function render(){if(idx>=qs.length){status.innerHTML=`🎉 Fini ! ${good}/${qs.length} · +${good*4}`;addScore(good*4);qd.textContent='';od.innerHTML='';if(good>=qs.length-1)confetti();return;}
    status.textContent=`Question ${idx+1}/${qs.length} · ✅ ${good}`;const q=qs[idx];qd.textContent=q.q;od.innerHTML='';
    q.o.forEach((o,i)=>{const b=document.createElement('button');b.textContent=o;b.onclick=()=>{if(i===q.a){b.classList.add('good');good++;sfx('pop');}else{b.classList.add('bad');sfx('err');od.children[q.a].classList.add('good');}od.querySelectorAll('button').forEach(x=>x.disabled=true);setTimeout(()=>{idx++;render();},800);};od.appendChild(b);});}
  render();
}

/* ========== 17 IMPOSTEUR ========== */
function Imposteur(mode,lv){
  const sets=[{word:'PLAGE',hints:['sable','soleil','vagues','parasol','maillot']},{word:'ÉCOLE',hints:['cartable','maîtresse','récré','cahier','cloche']},{word:'PIZZA',hints:['fromage','four','tomate','part','livreur']},{word:'CHIEN',hints:['os','aboie','laisse','niche','poils']},{word:'NOËL',hints:['cadeaux','sapin','neige','barbe','rouge']}];
  const set=sets[Math.random()*sets.length|0];const names=['Léa','Tom','Max','Zoé'];const impostor=Math.random()*5|0;
  const vague=lv==='e';
  const {wrap,status}=shell('Imposteur',lv);
  const card=document.createElement('div');card.className='reveal';
  if(impostor===0)card.innerHTML=`Ton rôle :<div class="word">🕵️ IMPOSTEUR</div>Devine le mot sans te faire prendre !`;else card.innerHTML=`Ton mot secret :<div class="word">${set.word}</div>`;
  wrap.appendChild(card);status.textContent='Démasque l\'imposteur 👇';
  const list=document.createElement('div');list.className='icards';wrap.appendChild(list);
  [1,2,3,4].forEach(idx=>{const p=document.createElement('div');p.className='iplayer';const hint=idx===impostor?(set.hints[Math.random()*set.hints.length|0]+(vague?' (?)':'')):set.hints[idx%set.hints.length];p.innerHTML=`<div class="av">🙂</div><div><b>${names[idx-1]}</b><br><small>indice : « ${hint} »</small></div>`;p.onclick=()=>vote(idx,p);list.appendChild(p);});
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Nouvelle partie';rb.onclick=()=>Imposteur(mode,lv);wrap.appendChild(rb);
  let done=false;
  function vote(idx,el){if(done)return;done=true;if(impostor===0){status.innerHTML=`Tu étais l'imposteur 🕵️ — mot : <b>${set.word}</b>. +8`;addScore(8);confetti();}else if(idx===impostor){el.classList.add('out');status.innerHTML=`🎉 Bravo ! ${names[idx-1]} était l'imposteur ! +12`;addScore(12);confetti();}else status.innerHTML=`❌ Raté ! C'était <b>${names[impostor-1]}</b>. Mot : ${set.word}`;}
}

/* ========== 18 DOBBLE ========== */
function Dobble(mode,lv){
  const all=['🍎','🌟','🐶','🚗','⚽','🎈','🌈','🍕','🦋','🎸','🐠','🌵','☂️','🍩','👻'];
  let my=0,foe=0,target=5,common,c1,c2,roundOver=false,botTimer=null;
  const {wrap,status}=shell('Dobble',lv);
  const dob=document.createElement('div');dob.className='dobwrap';wrap.appendChild(dob);
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Rejouer';rb.onclick=()=>Dobble(mode,lv);wrap.appendChild(rb);
  const botMin=lv==='e'?2200:lv==='m'?1400:800,botRng=lv==='e'?2500:lv==='m'?1800:1000;
  function nr(){roundOver=false;clearTimeout(botTimer);const pool=[...all].sort(()=>Math.random()-.5);common=pool[0];c1=[common,...pool.slice(1,4)].sort(()=>Math.random()-.5);c2=[common,...pool.slice(4,7)].sort(()=>Math.random()-.5);render();
    if(mode==='bot')botTimer=setTimeout(()=>{if(!roundOver){roundOver=true;foe++;status.textContent='🤖 Le bot a trouvé !';setTimeout(no,800);}},botMin+Math.random()*botRng);}
  function card(syms,onPick,label,flip){const c=document.createElement('div');c.className='dobcard';if(flip)c.style.transform='rotate(180deg)';const ang=[[50,50],[150,50],[50,150],[140,140]];syms.forEach((s,i)=>{const el=document.createElement('div');el.className='dobsym';el.textContent=s;el.style.left=ang[i][0]+'px';el.style.top=ang[i][1]+'px';el.style.transform=`rotate(${Math.random()*60-30|0}deg) scale(${(0.9+Math.random()*0.5).toFixed(2)})`;el.onclick=()=>onPick(s);c.appendChild(el);});const lab=document.createElement('div');lab.className='doblabel';lab.textContent=label;const box=document.createElement('div');box.style.cssText='display:flex;flex-direction:column;align-items:center;gap:6px;';box.appendChild(lab);box.appendChild(c);return box;}
  function pick(who,s){if(roundOver)return;if(s===common){roundOver=true;clearTimeout(botTimer);if(mode==='duo'){if(who===1){my++;status.textContent='🔴 J1 marque !';}else{foe++;status.textContent='🔵 J2 marque !';}}else{my++;sfx('pop');status.textContent='✅ Trouvé ! +1';}setTimeout(no,700);}else{sfx('err');status.textContent='❌ Mauvais symbole !';}}
  function no(){if(my>=target||foe>=target){let m;if(mode==='duo')m=my>foe?'🎉 J1 gagne !':'🎉 J2 gagne !';else if(my>foe){m='🏆 Tu gagnes ! +20';addScore(20);}else m='🤖 Le bot gagne…';status.innerHTML=m+` (${my}-${foe})`;dob.innerHTML='';if(my>foe)confetti();return;}nr();}
  function render(){dob.innerHTML='';const h=document.createElement('div');h.style.fontWeight='600';h.innerHTML=mode==='duo'?`🔴 J1:${my} · 🔵 J2:${foe} (but ${target})`:`Toi:${my} · 🤖:${foe} (but ${target})`;dob.appendChild(h);
    if(mode==='duo'){dob.appendChild(card(c2,s=>pick(2,s),'🔵 J2',true));dob.appendChild(card(c1,s=>pick(1,s),'🔴 J1',false));}else{dob.appendChild(card(c2,()=>{},'🤖 Bot',false));dob.appendChild(card(c1,s=>pick(1,s),'👉 Ta carte',false));}}
  status.textContent='Trouve le symbole commun !';nr();
}

/* fond mosaïque : un carré par jeu */
function buildMosaic(){
  const mos=document.getElementById('bgMosaic');
  const cols=['#ff4da6','#19e3c2','#ffd23f','#9b5de5','#4dd7ff','#ff8a2b','#aef078'];
  let html='<div class="sun"></div>';
  // grandes bandes néon réparties verticalement
  const n=8;
  for(let i=0;i<n;i++){const c=cols[i%cols.length];const top=4+i*12;
    html+=`<div class="neon" style="top:${top}%;color:${c};background:${c};animation-delay:${(i*0.25).toFixed(2)}s"></div>`;}
  html+='<div class="grid3d"></div>';
  mos.innerHTML=html;
}

/* ========== FLAPPY ========== */
function Flappy(mode,lv){
  const {wrap,status}=shell('Flappy',lv);
  const cv=document.createElement('canvas');cv.width=300;cv.height=420;cv.style.background='linear-gradient(#4dc3ff,#bdeaff)';cv.style.borderRadius='18px';wrap.appendChild(cv);
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Rejouer';rb.onclick=()=>Flappy(mode,lv);wrap.appendChild(rb);
  const ctx=cv.getContext('2d');const gap=lv==='e'?140:lv==='m'?110:88;const sp=lv==='e'?1.8:lv==='m'?2.4:3.2;
  let by=210,vy=0,pipes=[],t=0,pts=0,alive=true;
  function flap(){if(alive){vy=-5.2;sfx('jump');}}
  cv.addEventListener('touchstart',e=>{flap();e.preventDefault();});cv.addEventListener('mousedown',flap);
  document.onkeydown=e=>{if(e.code==='Space')flap();};
  status.textContent='Touche pour voler ! 0';
  function loop(){if(!alive)return;if(window.__paused){requestAnimationFrame(loop);return;}t++;vy+=.32;by+=vy;
    if(t%90===0)pipes.push({x:300,h:60+Math.random()*180,scored:false});
    ctx.clearRect(0,0,300,420);
    pipes.forEach(p=>{p.x-=sp;ctx.fillStyle='#2fae4e';ctx.fillRect(p.x,0,46,p.h);ctx.fillRect(p.x,p.h+gap,46,420);
      if(!p.scored&&p.x+46<60){p.scored=true;pts++;status.textContent='🐦 '+pts;}
      if(60+18>p.x&&60-18<p.x+46&&(by-14<p.h||by+14>p.h+gap))alive=false;});
    pipes=pipes.filter(p=>p.x>-50);
    if(by>410||by<0)alive=false;
    ctx.font='28px serif';ctx.fillText('🐦',46,by+10);
    if(!alive){status.innerHTML=`💀 Fini ! 🐦 ${pts} · +${pts*3}`;addScore(pts*3);if(pts>3)confetti();return;}
    requestAnimationFrame(loop);}
  loop();
}

/* ========== FROGGER ========== */
function Frogger(mode,lv){
  const {wrap,status}=shell('Frogger',lv);
  const cv=document.createElement('canvas');cv.width=300;cv.height=360;cv.style.background='#1a3a1a';cv.style.borderRadius='18px';wrap.appendChild(cv);
  const pad=document.createElement('div');pad.className='dirpad';pad.innerHTML='<div class="blank"></div><button data-d="U">▲</button><div class="blank"></div><button data-d="L">◀</button><button data-d="D">▼</button><button data-d="R">▶</button>';wrap.appendChild(pad);
  const ctx=cv.getContext('2d');const cell=60;let fx=2,fy=5,wins=0;
  const sp=lv==='e'?1:lv==='m'?1.6:2.4;
  let cars=[];for(let r=1;r<=4;r++)cars.push({y:r,x:Math.random()*300,dir:r%2?1:-1,w:50});
  pad.querySelectorAll('button').forEach(b=>b.onclick=()=>{const d=b.dataset.d;if(d==='U'&&fy>0)fy--;if(d==='D'&&fy<5)fy++;if(d==='L'&&fx>0)fx--;if(d==='R'&&fx<4)fx++;if(fy===0){wins++;addScore(8);status.textContent='🎉 Traversé ! x'+wins;fy=5;fx=2;}});
  document.onkeydown=e=>{const m={ArrowUp:'U',ArrowDown:'D',ArrowLeft:'L',ArrowRight:'R'}[e.key];if(m)pad.querySelector('[data-d="'+m+'"]').click();};
  status.textContent='Traverse la route ! 🐸';
  let alive=true;
  function loop(){if(!alive)return;if(window.__paused){requestAnimationFrame(loop);return;}ctx.clearRect(0,0,300,360);
    for(let r=1;r<=4;r++){ctx.fillStyle='#333';ctx.fillRect(0,r*cell,300,cell);}
    ctx.fillStyle='#2a7a2a';ctx.fillRect(0,0,300,cell);ctx.fillRect(0,5*cell,300,cell);
    cars.forEach(c=>{c.x+=sp*c.dir*2;if(c.x>300)c.x=-c.w;if(c.x<-c.w)c.x=300;ctx.fillStyle='#ff4d6d';ctx.fillRect(c.x,c.y*cell+8,c.w,cell-16);
      if(fy===c.y&&fx*cell+30>c.x&&fx*cell+30<c.x+c.w){alive=false;}});
    ctx.font='40px serif';ctx.fillText('🐸',fx*cell+10,fy*cell+46);
    if(!alive){status.innerHTML=`💥 Écrasé ! Traversées : ${wins} · +${wins*8}`;if(wins>0)confetti();return;}
    requestAnimationFrame(loop);}
  loop();
}

/* ========== SHOOTER ========== */
function Shooter(mode,lv){
  const {wrap,status}=shell('Shooter',lv);
  const cv=document.createElement('canvas');cv.width=300;cv.height=400;cv.style.background='#05071a';cv.style.borderRadius='18px';wrap.appendChild(cv);
  const ctx=cv.getContext('2d');let px=150,bullets=[],foes=[],pts=0,t=0,alive=true,lives=3;
  const rate=lv==='e'?80:lv==='m'?55:38;
  cv.addEventListener('touchmove',e=>{const r=cv.getBoundingClientRect();px=(e.touches[0].clientX-r.left)*300/r.width;e.preventDefault();},{passive:false});
  cv.addEventListener('mousemove',e=>{const r=cv.getBoundingClientRect();px=(e.clientX-r.left)*300/r.width;});
  setInterval(()=>{if(alive)bullets.push({x:px,y:370});},300);
  status.textContent='❤️3 · 🚀 0';
  function loop(){if(!alive)return;if(window.__paused){requestAnimationFrame(loop);return;}t++;ctx.clearRect(0,0,300,400);
    if(t%rate===0)foes.push({x:20+Math.random()*260,y:-20});
    foes.forEach(f=>{f.y+=lv==='h'?2.4:1.6;ctx.font='24px serif';ctx.fillText('👾',f.x-12,f.y);if(f.y>380){lives--;f.y=9999;status.textContent='❤️'+lives+' · 🚀 '+pts;if(lives<=0)alive=false;}});
    bullets.forEach(b=>{b.y-=6;ctx.fillStyle='#ffd23f';ctx.fillRect(b.x-2,b.y,4,12);
      foes.forEach(f=>{if(f.y<9000&&Math.abs(b.x-f.x)<16&&Math.abs(b.y-f.y)<16){f.y=9999;b.y=-99;pts++;status.textContent='❤️'+lives+' · 🚀 '+pts;}});});
    foes=foes.filter(f=>f.y<500);bullets=bullets.filter(b=>b.y>-20);
    ctx.font='28px serif';ctx.fillText('🚀',px-14,395);
    if(!alive){status.innerHTML=`💀 Fini ! 🚀 ${pts} · +${pts*2}`;addScore(pts*2);if(pts>5)confetti();return;}
    requestAnimationFrame(loop);}
  loop();
}

/* ========== TAPE LA TAUPE ========== */
function Taupe(mode,lv){
  const {wrap,status}=shell('Taupe',lv);
  const speed=lv==='e'?1100:lv==='m'?750:480;const time0=20;
  const g=document.createElement('div');g.style.cssText='display:grid;grid-template-columns:repeat(3,84px);gap:10px;';wrap.appendChild(g);
  const holes=[];for(let i=0;i<9;i++){const h=document.createElement('div');h.style.cssText='width:84px;height:84px;border-radius:50%;background:#5a3a1a;display:grid;place-items:center;font-size:40px;cursor:pointer;';holes.push(h);g.appendChild(h);h.onclick=()=>{if(h.dataset.up==='1'){h.dataset.up='0';h.textContent='';pts++;sfx('hit');status.textContent=`⏱${time} · 🔨${pts}`;}};}
  let pts=0,time=time0,active=-1,running=true;
  const timer=setInterval(()=>{time--;status.textContent=`⏱${time} · 🔨${pts}`;if(time<=0){clearInterval(timer);clearInterval(pop);running=false;status.innerHTML=`Fini ! 🔨 ${pts} · +${pts*2}`;addScore(pts*2);if(pts>5)confetti();}},1000);
  const pop=setInterval(()=>{if(!running)return;holes.forEach(h=>{h.dataset.up='0';h.textContent='';});const i=Math.random()*9|0;holes[i].dataset.up='1';holes[i].textContent='🐹';},speed);
  status.textContent=`⏱${time} · 🔨0`;
}

/* ========== NINJA FRUITS ========== */
function Ninja(mode,lv){
  const {wrap,status}=shell('Ninja',lv);
  const cv=document.createElement('canvas');cv.width=320;cv.height=400;cv.style.background='#1a1230';cv.style.borderRadius='18px';wrap.appendChild(cv);
  const ctx=cv.getContext('2d');let objs=[],pts=0,lives=3,t=0,alive=true;
  const fruits=['🍉','🍎','🍊','🍓','🍇','🥝'];const rate=lv==='e'?60:lv==='m'?42:30;
  function slice(x,y){objs.forEach(o=>{if(Math.abs(o.x-x)<32&&Math.abs(o.y-y)<32&&!o.cut){o.cut=1;if(o.bomb){sfx('hit');screenFlash('rgba(255,77,109,.35)');alive=false;}else{pts++;sfx('pop');status.textContent='❤️'+lives+' · 🍉'+pts;}}});}
  cv.addEventListener('touchmove',e=>{const r=cv.getBoundingClientRect();slice((e.touches[0].clientX-r.left)*320/r.width,(e.touches[0].clientY-r.top)*400/r.height);e.preventDefault();},{passive:false});
  cv.addEventListener('mousemove',e=>{if(e.buttons){const r=cv.getBoundingClientRect();slice((e.clientX-r.left)*320/r.width,(e.clientY-r.top)*400/r.height);}});
  status.textContent='❤️3 · 🍉0';
  function loop(){if(!alive)return;if(window.__paused){requestAnimationFrame(loop);return;}t++;ctx.clearRect(0,0,320,400);
    if(t%rate===0){const bomb=Math.random()<(lv==='h'?.22:.12);objs.push({x:30+Math.random()*260,y:420,vy:-(9+Math.random()*3),vx:(Math.random()-.5)*4,bomb,cut:0,e:bomb?'💣':fruits[Math.random()*fruits.length|0]});}
    objs.forEach(o=>{o.vy+=.18;o.y+=o.vy;o.x+=o.vx;ctx.font='34px serif';ctx.globalAlpha=o.cut?.3:1;ctx.fillText(o.e,o.x-17,o.y);ctx.globalAlpha=1;
      if(o.y>440&&!o.cut&&!o.bomb){o.cut=2;lives--;status.textContent='❤️'+lives+' · 🍉'+pts;if(lives<=0)alive=false;}});
    objs=objs.filter(o=>o.y<460);
    if(!alive){status.innerHTML=`💥 Fini ! 🍉 ${pts} · +${pts*2}`;addScore(pts*2);if(pts>5)confetti();return;}
    requestAnimationFrame(loop);}
  loop();
}

/* ========== DINO RUN ========== */
function Dino(mode,lv){
  const {wrap,status}=shell('Dino',lv);
  const cv=document.createElement('canvas');cv.width=340;cv.height=180;cv.style.background='#f7f3e8';cv.style.borderRadius='18px';wrap.appendChild(cv);
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Rejouer';rb.onclick=()=>Dino(mode,lv);wrap.appendChild(rb);
  const ctx=cv.getContext('2d');let y=130,vy=0,onG=true,obs=[],dist=0,alive=true,t=0;
  const sp=lv==='e'?4:lv==='m'?6:8;
  function jump(){if(onG){vy=-11;onG=false;sfx('jump');}}
  cv.addEventListener('touchstart',e=>{jump();e.preventDefault();});cv.addEventListener('mousedown',jump);document.onkeydown=e=>{if(e.code==='Space'||e.key==='ArrowUp')jump();};
  status.textContent='Touche pour sauter ! 🦖';
  function loop(){if(!alive)return;if(window.__paused){requestAnimationFrame(loop);return;}t++;dist++;vy+=.6;y+=vy;if(y>=130){y=130;vy=0;onG=true;}
    ctx.clearRect(0,0,340,180);ctx.strokeStyle='#888';ctx.beginPath();ctx.moveTo(0,162);ctx.lineTo(340,162);ctx.stroke();
    if(t%Math.max(40,90-dist/40|0)===0)obs.push({x:340});
    obs.forEach(o=>{o.x-=sp;ctx.font='26px serif';ctx.fillText('🌵',o.x,160);if(o.x<60&&o.x>20&&y>110)alive=false;});
    obs=obs.filter(o=>o.x>-30);
    ctx.font='30px serif';ctx.fillText('🦖',24,y+24);
    ctx.fillStyle='#555';ctx.font='14px Fredoka';ctx.fillText('🏁 '+dist,280,24);
    if(!alive){status.innerHTML=`💥 Fini ! ${dist} · +${dist/15|0}`;addScore(dist/15|0);if(dist>400)confetti();return;}
    requestAnimationFrame(loop);}
  loop();
}

/* ========== SUDOKU ENFANT (4x4) ========== */
function Sudoku(mode,lv){
  const {wrap,status}=shell('Sudoku',lv);
  // grille 4x4 valide
  const base=[[1,2,3,4],[3,4,1,2],[2,1,4,3],[4,3,2,1]];
  // mélange par permutation de symboles
  const perm=[1,2,3,4].sort(()=>Math.random()-.5);
  let sol=base.map(r=>r.map(v=>perm[v-1]));
  const holes=lv==='e'?5:lv==='m'?8:10;
  let grid=sol.map(r=>r.slice());const cells=[];let removed=0;
  while(removed<holes){const r=Math.random()*4|0,c=Math.random()*4|0;if(grid[r][c]){grid[r][c]=0;removed++;}}
  let sel=null;
  status.textContent='Complète la grille !';
  const g=document.createElement('div');g.style.cssText='display:grid;grid-template-columns:repeat(4,56px);gap:2px;background:#333;padding:3px;border-radius:10px;';wrap.appendChild(g);
  for(let r=0;r<4;r++)for(let c=0;c<4;c++){const d=document.createElement('div');const fixed=grid[r][c]!==0;d.style.cssText=`width:56px;height:56px;display:grid;place-items:center;font-size:26px;font-weight:700;border-radius:6px;cursor:pointer;background:${fixed?'#3a2f50':'#fff7e6'};color:${fixed?'#fff':'#0a0c1f'};`;d.textContent=grid[r][c]||'';d.dataset.r=r;d.dataset.c=c;if(!fixed)d.onclick=()=>{cells.forEach(x=>x.style.outline='');sel=d;d.style.outline='3px solid #19e3c2';};cells.push(d);g.appendChild(d);}
  const np=document.createElement('div');np.style.cssText='display:flex;gap:8px;margin-top:4px;';[1,2,3,4].forEach(n=>{const b=document.createElement('button');b.className='bigbtn';b.style.padding='10px 16px';b.textContent=n;b.onclick=()=>{if(!sel)return;const r=+sel.dataset.r,c=+sel.dataset.c;grid[r][c]=n;sel.textContent=n;check();};np.appendChild(b);});wrap.appendChild(np);
  function check(){for(let r=0;r<4;r++)for(let c=0;c<4;c++)if(grid[r][c]!==sol[r][c])return;status.innerHTML='🎉 Résolu ! +14';addScore(14);confetti();}
}

/* ========== DEMINEUR ========== */
function Demineur(mode,lv){
  const {wrap,status}=shell('Demineur',lv);
  const N=lv==='e'?6:lv==='m'?8:9;const mines=lv==='e'?5:lv==='m'?10:15;
  let bombs=new Set(),revealed=new Set(),flags=new Set(),over=false,first=true;
  status.textContent=`💣 ${mines} bombes — touche une case`;
  const g=document.createElement('div');g.style.cssText=`display:grid;grid-template-columns:repeat(${N},36px);gap:2px;`;wrap.appendChild(g);
  const flagBtn=document.createElement('button');flagBtn.className='bigbtn';flagBtn.style.background='#ff8a8a';let flagMode=false;flagBtn.textContent='🚩 Mode drapeau : OFF';flagBtn.onclick=()=>{flagMode=!flagMode;flagBtn.textContent='🚩 Mode drapeau : '+(flagMode?'ON':'OFF');};wrap.appendChild(flagBtn);
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Rejouer';rb.onclick=()=>Demineur(mode,lv);wrap.appendChild(rb);
  function place(safe){while(bombs.size<mines){const i=Math.random()*N*N|0;if(i!==safe)bombs.add(i);}}
  function near(i){const r=i/N|0,c=i%N;let n=0;for(let dr=-1;dr<=1;dr++)for(let dc=-1;dc<=1;dc++){const nr=r+dr,nc=c+dc;if(nr>=0&&nr<N&&nc>=0&&nc<N&&bombs.has(nr*N+nc))n++;}return n;}
  function reveal(i){if(revealed.has(i)||flags.has(i))return;revealed.add(i);const n=near(i);if(n===0){const r=i/N|0,c=i%N;for(let dr=-1;dr<=1;dr++)for(let dc=-1;dc<=1;dc++){const nr=r+dr,nc=c+dc;if(nr>=0&&nr<N&&nc>=0&&nc<N)reveal(nr*N+nc);}}}
  function draw(){g.innerHTML='';for(let i=0;i<N*N;i++){const d=document.createElement('div');d.style.cssText='width:36px;height:36px;display:grid;place-items:center;font-weight:700;font-size:16px;border-radius:5px;cursor:pointer;';if(flags.has(i)){d.style.background='#ffd23f';d.textContent='🚩';}else if(!revealed.has(i)){d.style.background='#4a5080';}else if(bombs.has(i)){d.style.background='#ff4d6d';d.textContent='💣';}else{d.style.background='#e8e0cf';d.style.color='#0a0c1f';const n=near(i);d.textContent=n||'';}
    d.onclick=()=>click(i);g.appendChild(d);}}
  function click(i){if(over)return;if(flagMode){if(revealed.has(i))return;flags.has(i)?flags.delete(i):flags.add(i);draw();return;}
    if(flags.has(i))return;if(first){place(i);first=false;}
    if(bombs.has(i)){over=true;bombs.forEach(b=>revealed.add(b));draw();status.innerHTML='💥 Boum ! Perdu.';return;}
    reveal(i);sfx('bip');draw();
    if(revealed.size===N*N-mines){over=true;status.innerHTML='🎉 Gagné ! +15';addScore(15);confetti();}}
  draw();
}

/* ========== TETRIS ========== */
function Tetris(mode,lv){
  const {wrap,status}=shell('Tetris',lv);
  const COLS=8,ROWS=14,cell=22;
  const cv=document.createElement('canvas');cv.width=COLS*cell;cv.height=ROWS*cell;cv.style.background='#10132e';cv.style.borderRadius='10px';wrap.appendChild(cv);
  const pad=document.createElement('div');pad.style.cssText='display:flex;gap:8px;margin-top:4px;';
  ['◀','🔄','▶','▼'].forEach((s,i)=>{const b=document.createElement('button');b.className='bigbtn';b.style.padding='10px 14px';b.textContent=s;b.onclick=()=>act(i);pad.appendChild(b);});wrap.appendChild(pad);
  const ctx=cv.getContext('2d');const speed=lv==='e'?650:lv==='m'?450:280;
  const shapes=[[[1,1,1,1]],[[1,1],[1,1]],[[0,1,0],[1,1,1]],[[1,0],[1,0],[1,1]],[[0,1],[0,1],[1,1]],[[1,1,0],[0,1,1]],[[0,1,1],[1,1,0]]];
  const cols2=['#19e3c2','#ffd23f','#9b5de5','#ff8a2b','#4dd7ff','#aef078','#ff4d6d'];
  let grid=Array(ROWS*COLS).fill(0),cur,cx,cy,ci,pts=0,alive=true;
  function spawn(){ci=Math.random()*shapes.length|0;cur=shapes[ci].map(r=>r.slice());cx=COLS/2-1|0;cy=0;if(hit(cx,cy,cur))alive=false;}
  function hit(x,y,s){for(let r=0;r<s.length;r++)for(let c=0;c<s[r].length;c++)if(s[r][c]){const nx=x+c,ny=y+r;if(nx<0||nx>=COLS||ny>=ROWS||(ny>=0&&grid[ny*COLS+nx]))return true;}return false;}
  function merge(){for(let r=0;r<cur.length;r++)for(let c=0;c<cur[r].length;c++)if(cur[r][c]&&cy+r>=0)grid[(cy+r)*COLS+cx+c]=ci+1;}
  function clear(){for(let r=ROWS-1;r>=0;r--){let full=true;for(let c=0;c<COLS;c++)if(!grid[r*COLS+c])full=false;if(full){grid.splice(r*COLS,COLS);grid.unshift(...Array(COLS).fill(0));pts++;r++;}}}
  function rot(){const s=cur,n=s.length,m=s[0].length,nw=[];for(let c=0;c<m;c++){nw.push([]);for(let r=n-1;r>=0;r--)nw[c].push(s[r][c]);}if(!hit(cx,cy,nw))cur=nw;}
  function act(i){if(!alive)return;if(i===0&&!hit(cx-1,cy,cur))cx--;if(i===2&&!hit(cx+1,cy,cur))cx++;if(i===1)rot();if(i===3){while(!hit(cx,cy+1,cur))cy++;}draw();}
  document.onkeydown=e=>{({ArrowLeft:0,ArrowUp:1,ArrowRight:2,ArrowDown:3})[e.key]!=null&&act(({ArrowLeft:0,ArrowUp:1,ArrowRight:2,ArrowDown:3})[e.key]);};
  function draw(){ctx.clearRect(0,0,cv.width,cv.height);for(let i=0;i<ROWS*COLS;i++)if(grid[i]){ctx.fillStyle=cols2[grid[i]-1];ctx.fillRect((i%COLS)*cell+1,(i/COLS|0)*cell+1,cell-2,cell-2);}
    for(let r=0;r<cur.length;r++)for(let c=0;c<cur[r].length;c++)if(cur[r][c]){ctx.fillStyle=cols2[ci];ctx.fillRect((cx+c)*cell+1,(cy+r)*cell+1,cell-2,cell-2);}
    status.textContent='Lignes : '+pts;}
  function tick(){if(!alive){status.innerHTML=`💀 Fini ! Lignes : ${pts} · +${pts*5}`;addScore(pts*5);if(pts>2)confetti();return;}
    if(!hit(cx,cy+1,cur))cy++;else{merge();clear();spawn();}draw();setTimeout(tick,speed);}
  spawn();draw();tick();
}

/* ========== PICROSS (5x5) ========== */
function Picross(mode,lv){
  const {wrap,status}=shell('Picross',lv);
  const N=5;const imgs=[
    [0,1,1,1,0, 1,1,1,1,1, 1,1,1,1,1, 0,1,1,1,0, 0,0,1,0,0], // coeur-ish
    [1,0,0,0,1, 0,1,0,1,0, 0,0,1,0,0, 0,1,0,1,0, 1,0,0,0,1], // croix
    [0,0,1,0,0, 0,1,1,1,0, 1,1,1,1,1, 0,1,1,1,0, 0,0,1,0,0], // losange
  ];
  const sol=imgs[Math.random()*imgs.length|0];
  let state=Array(N*N).fill(0);
  const rowH=[],colH=[];
  for(let r=0;r<N;r++){let h=[],cnt=0;for(let c=0;c<N;c++){if(sol[r*N+c])cnt++;else{if(cnt)h.push(cnt);cnt=0;}}if(cnt)h.push(cnt);rowH.push(h.length?h.join(' '):'0');}
  for(let c=0;c<N;c++){let h=[],cnt=0;for(let r=0;r<N;r++){if(sol[r*N+c])cnt++;else{if(cnt)h.push(cnt);cnt=0;}}if(cnt)h.push(cnt);colH.push(h.length?h.join('\n'):'0');}
  status.textContent='Colorie selon les chiffres !';
  const tbl=document.createElement('div');tbl.style.cssText='display:grid;grid-template-columns:40px repeat('+N+',38px);gap:2px;';wrap.appendChild(tbl);
  tbl.appendChild(document.createElement('div'));
  colH.forEach(h=>{const d=document.createElement('div');d.style.cssText='font-size:11px;text-align:center;white-space:pre;font-weight:700;color:var(--cyan);';d.textContent=h;tbl.appendChild(d);});
  for(let r=0;r<N;r++){const rh=document.createElement('div');rh.style.cssText='font-size:12px;display:grid;place-items:center;font-weight:700;color:var(--pop2);';rh.textContent=rowH[r];tbl.appendChild(rh);
    for(let c=0;c<N;c++){const i=r*N+c;const d=document.createElement('div');d.style.cssText='width:38px;height:38px;border-radius:6px;background:#fff7e6;cursor:pointer;';d.onclick=()=>{state[i]=state[i]?0:1;d.style.background=state[i]?'#0a0c1f':'#fff7e6';check();};tbl.appendChild(d);}}
  function check(){for(let i=0;i<N*N;i++)if(state[i]!==sol[i])return;status.innerHTML='🎉 Image révélée ! +14';addScore(14);confetti();}
}

/* ========== ECHECS (simplifié, bot aléatoire-légal) ========== */
function Echecs(mode,lv){
  const {wrap,status}=shell('Echecs',lv);
  // notation : pièces blanches majuscules (joueur), noires minuscules (bot/J2)
  let b=['r','n','b','q','k','b','n','r','p','p','p','p','p','p','p','p',...Array(32).fill(''),'P','P','P','P','P','P','P','P','R','N','B','Q','K','B','N','R'];
  let turn='w',sel=-1,moves=[],over=false;
  const gly={K:'♔',Q:'♕',R:'♖',B:'♗',N:'♘',P:'♙',k:'♚',q:'♛',r:'♜',b:'♝',n:'♞',p:'♟'};
  const board=document.createElement('div');board.className='dboard';wrap.appendChild(board);
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Rejouer';rb.onclick=()=>Echecs(mode,lv);wrap.appendChild(rb);
  const isW=p=>p&&p===p.toUpperCase(),isB=p=>p&&p===p.toLowerCase();
  function lab(){if(over)return;status.innerHTML=mode==='duo'?`Tour : <b>${turn==='w'?'Blancs ♙':'Noirs ♟'}</b>`:(turn==='w'?'À toi (Blancs) ♙':'Ordi… 🤖');}
  function gen(i){const p=b[i];if(!p)return[];const r=i/8|0,c=i%8;const mine=turn==='w'?isW:isB;if(!mine(p))return[];const res=[];const t=p.toUpperCase();
    const add=(nr,nc,cap)=>{if(nr<0||nr>7||nc<0||nc>7)return false;const ni=nr*8+nc;const tg=b[ni];if(tg&&mine(tg))return false;if(cap==='only'&&!tg)return false;if(cap==='no'&&tg)return false;res.push(ni);return!tg;};
    if(t==='P'){const dir=isW(p)?-1:1;const start=isW(p)?6:1;if(add(r+dir,c,'no')){if(r===start)add(r+2*dir,c,'no');}[[dir,-1],[dir,1]].forEach(([dr,dc])=>{const nr=r+dr,nc=c+dc;if(nr>=0&&nr<8&&nc>=0&&nc<8){const tg=b[nr*8+nc];if(tg&&!mine(tg))res.push(nr*8+nc);}});}
    if(t==='N')[[-2,-1],[-2,1],[-1,-2],[-1,2],[1,-2],[1,2],[2,-1],[2,1]].forEach(([dr,dc])=>add(r+dr,c+dc));
    if(t==='K')[[-1,-1],[-1,0],[-1,1],[0,-1],[0,1],[1,-1],[1,0],[1,1]].forEach(([dr,dc])=>add(r+dr,c+dc));
    const slide=dirs=>dirs.forEach(([dr,dc])=>{let nr=r+dr,nc=c+dc;while(add(nr,nc)){nr+=dr;nc+=dc;}});
    if(t==='R')slide([[-1,0],[1,0],[0,-1],[0,1]]);
    if(t==='B')slide([[-1,-1],[-1,1],[1,-1],[1,1]]);
    if(t==='Q')slide([[-1,0],[1,0],[0,-1],[0,1],[-1,-1],[-1,1],[1,-1],[1,1]]);
    return res;}
  function draw(){board.innerHTML='';for(let i=0;i<64;i++){const r=i/8|0,c=i%8;const cell=document.createElement('div');cell.className='dcell '+((r+c)%2?'ddark':'dlight');if(sel===i)cell.classList.add('dsel');if(moves.includes(i))cell.classList.add('dmove');if(b[i]){cell.style.fontSize='28px';cell.textContent=gly[b[i]];cell.style.color=isW(b[i])?'#fff':'#111';cell.style.textShadow=isW(b[i])?'0 0 2px #000':'none';}cell.onclick=()=>click(i);board.appendChild(cell);}}
  function click(i){if(over)return;if(mode!=='duo'&&turn==='b')return;if(sel>=0&&moves.includes(i))return move(sel,i);const mine=turn==='w'?isW:isB;if(mine(b[i])){sel=i;moves=gen(i);draw();}else{sel=-1;moves=[];draw();}}
  function move(from,to){const captured=b[to];b[to]=b[from];b[from]='';const tr=to/8|0;if(b[to]==='P'&&tr===0)b[to]='Q';if(b[to]==='p'&&tr===7)b[to]='q';sel=-1;moves=[];draw();
    if(captured&&captured.toUpperCase()==='K')return fin(turn);
    turn=turn==='w'?'b':'w';lab();if(mode!=='duo'&&turn==='b')setTimeout(bot,400);}
  function bot(){if(over)return;let all=[];for(let i=0;i<64;i++)if(isB(b[i])){gen(i).forEach(t=>all.push({from:i,to:t,cap:b[t]}));}if(!all.length)return fin('w');
    // niveau : préférer captures (haut niveau)
    const caps=all.filter(m=>m.cap);let pick;if(lv!=='e'&&caps.length&&Math.random()<(lv==='h'?.9:.6)){caps.sort((a,c)=>val(c.cap)-val(a.cap));pick=caps[0];}else pick=all[Math.random()*all.length|0];
    move(pick.from,pick.to);}
  function val(p){return{P:1,N:3,B:3,R:5,Q:9,K:99}[p.toUpperCase()]||0;}
  function fin(w){over=true;if(mode==='duo')status.innerHTML=`🎉 ${w==='w'?'Blancs':'Noirs'} gagnent ! (roi capturé)`;else if(w==='w'){status.innerHTML='🎉 Échec et mat ! +20';addScore(20);confetti();}else status.textContent='🤖 L\'ordi gagne…';if(w==='w')confetti();}
  draw();lab();
}

/* ========== MOT MELE ========== */
function MotMele(mode,lv){
  const {wrap,status}=shell('MotMele',lv);
  const banks={e:['CHAT','CHIEN','LUNE','VELO'],m:['SOLEIL','POMME','MAISON','FLEUR','BALLON'],h:['GIRAFE','MONTAGNE','PAPILLON','CHOCOLAT']};
  const words=banks[lv].slice(0,4);const N=lv==='h'?11:9;
  let grid=Array(N*N).fill('');const found=new Set();const placed=[];
  function tryPlace(w){for(let tries=0;tries<60;tries++){const dir=[[0,1],[1,0],[1,1]][Math.random()*3|0];const r=Math.random()*N|0,c=Math.random()*N|0;let ok=true;const cells=[];for(let k=0;k<w.length;k++){const nr=r+dir[0]*k,nc=c+dir[1]*k;if(nr>=N||nc>=N){ok=false;break;}const idx=nr*N+nc;if(grid[idx]&&grid[idx]!==w[k]){ok=false;break;}cells.push(idx);}if(ok){cells.forEach((idx,k)=>grid[idx]=w[k]);placed.push({w,cells});return true;}}return false;}
  words.forEach(tryPlace);
  const A='ABCDEFGHIJKLMNOPQRSTUVWXYZ';for(let i=0;i<N*N;i++)if(!grid[i])grid[i]=A[Math.random()*26|0];
  status.textContent='Trouve : '+words.join(', ');
  const g=document.createElement('div');g.style.cssText=`display:grid;grid-template-columns:repeat(${N},30px);gap:2px;`;wrap.appendChild(g);
  let selecting=false,selCells=[];
  const divs=[];
  for(let i=0;i<N*N;i++){const d=document.createElement('div');d.style.cssText='width:30px;height:30px;display:grid;place-items:center;background:#fff7e6;color:#0a0c1f;border-radius:5px;font-weight:700;cursor:pointer;font-size:14px;';d.textContent=grid[i];d.dataset.i=i;divs.push(d);
    d.onclick=()=>toggle(i,d);g.appendChild(d);}
  function toggle(i,d){const pos=selCells.indexOf(i);if(pos>=0){selCells.splice(pos,1);d.style.background='#fff7e6';}else{selCells.push(i);d.style.background='#ffd23f';}checkSel();}
  function checkSel(){for(const p of placed){if(found.has(p.w))continue;if(p.cells.length===selCells.length&&p.cells.every(c=>selCells.includes(c))){found.add(p.w);p.cells.forEach(c=>{divs[c].style.background='#aef078';});selCells=[];status.textContent=`✅ ${p.w} ! (${found.size}/${words.length})`;if(found.size===words.length){status.innerHTML='🎉 Tous trouvés ! +15';addScore(15);confetti();}return;}}}
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Rejouer';rb.onclick=()=>MotMele(mode,lv);wrap.appendChild(rb);
}

/* ========== ANAGRAMME ========== */
function Anagramme(mode,lv){
  const {wrap,status}=shell('Anagramme',lv);
  const banks={e:['CHAT','LUNE','VELO','POMME','OURS'],m:['SOLEIL','MAISON','FLEUR','JARDIN','ECOLE'],h:['ORDINATEUR','PAPILLON','CHOCOLAT','MONTAGNE']};
  let round=0,good=0;const total=5;
  const qd=document.createElement('div');qd.style.cssText='font-family:Bungee;font-size:30px;letter-spacing:6px;color:var(--pop2);';wrap.appendChild(qd);
  const input=document.createElement('input');input.style.cssText='font-family:Fredoka;font-size:20px;padding:10px;border-radius:12px;border:none;text-align:center;text-transform:uppercase;width:200px;';input.placeholder='ta réponse';wrap.appendChild(input);
  const ok=document.createElement('button');ok.className='bigbtn';ok.textContent='Valider';wrap.appendChild(ok);
  let word;
  function next(){if(round>=total){status.innerHTML=`🎉 Fini ! ${good}/${total} · +${good*4}`;addScore(good*4);qd.textContent='';input.style.display='none';ok.style.display='none';if(good>=total-1)confetti();return;}
    word=banks[lv][Math.random()*banks[lv].length|0];let sh;do{sh=word.split('').sort(()=>Math.random()-.5).join('');}while(sh===word);qd.textContent=sh;input.value='';status.textContent=`Mot ${round+1}/${total} · ✅ ${good}`;}
  ok.onclick=()=>{if(input.value.toUpperCase().trim()===word){good++;status.textContent='✅ Bravo !';}else status.textContent='❌ C\'était '+word;round++;setTimeout(next,700);};
  next();
}

/* ========== DEVINE LE DRAPEAU ========== */
function Drapeau(mode,lv){
  const {wrap,status}=shell('Drapeau',lv);
  const all=[['🇫🇷','France'],['🇪🇸','Espagne'],['🇮🇹','Italie'],['🇩🇪','Allemagne'],['🇬🇧','Royaume-Uni'],['🇯🇵','Japon'],['🇺🇸','États-Unis'],['🇧🇷','Brésil'],['🇨🇦','Canada'],['🇨🇳','Chine'],['🇮🇳','Inde'],['🇵🇹','Portugal'],['🇧🇪','Belgique'],['🇳🇱','Pays-Bas'],['🇸🇪','Suède'],['🇲🇽','Mexique']];
  const total=lv==='e'?5:lv==='m'?7:10;let round=0,good=0;
  const flag=document.createElement('div');flag.style.fontSize='90px';wrap.appendChild(flag);
  const opts=document.createElement('div');opts.className='quizopt';wrap.appendChild(opts);
  function next(){if(round>=total){status.innerHTML=`🎉 Fini ! ${good}/${total} · +${good*4}`;addScore(good*4);flag.textContent='';opts.innerHTML='';if(good>=total-1)confetti();return;}
    const pool=[...all].sort(()=>Math.random()-.5);const correct=pool[0];const choices=[correct,...pool.slice(1,4)].sort(()=>Math.random()-.5);
    flag.textContent=correct[0];status.textContent=`Drapeau ${round+1}/${total} · ✅ ${good}`;opts.innerHTML='';
    choices.forEach(ch=>{const b=document.createElement('button');b.textContent=ch[1];b.onclick=()=>{if(ch===correct){b.classList.add('good');good++;}else{b.classList.add('bad');}opts.querySelectorAll('button').forEach(x=>{x.disabled=true;if(x.textContent===correct[1])x.classList.add('good');});setTimeout(()=>{round++;next();},700);};opts.appendChild(b);});}
  next();
}

/* ========== CALCUL CHRONO ========== */
function Calcul(mode,lv){
  const {wrap,status}=shell('Calcul',lv);
  const time0=lv==='e'?40:30;let time=time0,good=0,a,b,op,ans;
  const qd=document.createElement('div');qd.style.cssText='font-family:Bungee;font-size:38px;color:var(--pop2);';wrap.appendChild(qd);
  const opts=document.createElement('div');opts.className='quizopt';wrap.appendChild(opts);
  function gen(){const max=lv==='e'?10:lv==='m'?20:50;a=1+Math.random()*max|0;b=1+Math.random()*max|0;const ops=lv==='h'?['+','-','×']:lv==='m'?['+','-']:['+'];op=ops[Math.random()*ops.length|0];ans=op==='+'?a+b:op==='-'?a-b:a*b;if(op==='-'&&ans<0){[a,b]=[b,a];ans=a-b;}
    qd.textContent=`${a} ${op} ${b}`;const set=new Set([ans]);while(set.size<4)set.add(ans+(Math.random()*10-5|0));const choices=[...set].sort(()=>Math.random()-.5);opts.innerHTML='';
    choices.forEach(ch=>{const btn=document.createElement('button');btn.textContent=ch;btn.onclick=()=>{if(ch===ans){good++;sfx('coin');status.textContent=`⏱${time} · ✅${good}`;}else sfx('err');gen();};opts.appendChild(btn);});}
  const timer=setInterval(()=>{time--;status.textContent=`⏱${time} · ✅${good}`;if(time<=0){clearInterval(timer);qd.textContent='';opts.innerHTML='';status.innerHTML=`Fini ! ✅ ${good} · +${good*2}`;addScore(good*2);if(good>5)confetti();}},1000);
  status.textContent=`⏱${time} · ✅0`;gen();
}

/* ========== DIFFERENCES ========== */
function Differences(mode,lv){
  const {wrap,status}=shell('Differences',lv);
  const N=lv==='e'?4:lv==='m'?5:6;const emojis=['🌸','🌼','🌺','🌻','🌷'];
  const base=emojis[Math.random()*emojis.length|0];
  const diffCount=lv==='e'?3:lv==='m'?4:5;
  let grid=Array(N*N).fill(base);const diffs=new Set();
  while(diffs.size<diffCount){const i=Math.random()*N*N|0;diffs.add(i);}
  let other;do{other=emojis[Math.random()*emojis.length|0];}while(other===base);
  diffs.forEach(i=>grid[i]=other);
  let found=new Set();
  status.textContent=`Trouve ${diffCount} différences !`;
  const lbl=document.createElement('div');lbl.style.opacity=.7;lbl.textContent='Modèle : tout des '+base;wrap.appendChild(lbl);
  const g=document.createElement('div');g.style.cssText=`display:grid;grid-template-columns:repeat(${N},44px);gap:4px;`;wrap.appendChild(g);
  for(let i=0;i<N*N;i++){const d=document.createElement('div');d.style.cssText='width:44px;height:44px;display:grid;place-items:center;background:#fff7e6;border-radius:8px;font-size:26px;cursor:pointer;';d.textContent=grid[i];d.onclick=()=>{if(diffs.has(i)&&!found.has(i)){found.add(i);d.style.background='#aef078';status.textContent=`✅ ${found.size}/${diffCount}`;if(found.size===diffCount){status.innerHTML='🎉 Toutes trouvées ! +12';addScore(12);confetti();}}else if(!diffs.has(i)){status.textContent='❌ Pareil ! continue';}};g.appendChild(d);}
  const rb=document.createElement('button');rb.className='bigbtn';rb.textContent='↻ Rejouer';rb.onclick=()=>Differences(mode,lv);wrap.appendChild(rb);
}

/* ========== TROUVE L'INTRUS ========== */
function Intrus(mode,lv){
  const {wrap,status}=shell('Intrus',lv);
  const N=lv==='e'?5:lv==='m'?7:9;const pairs=[['🐶','🐺'],['🍎','🍅'],['😺','😸'],['🌝','🌚'],['🦋','🐝'],['⭐','✨']];
  let round=0,good=0;const total=5;const timeBonus=lv==='h';
  const g=document.createElement('div');g.style.cssText=`display:grid;grid-template-columns:repeat(${N},36px);gap:5px;`;wrap.appendChild(g);
  function next(){if(round>=total){status.innerHTML=`🎉 Fini ! ${good}/${total} · +${good*3}`;addScore(good*3);g.innerHTML='';if(good>=total-1)confetti();return;}
    const pair=pairs[Math.random()*pairs.length|0];const odd=Math.random()*N*N|0;g.innerHTML='';status.textContent=`Manche ${round+1}/${total} · ✅${good}`;
    for(let i=0;i<N*N;i++){const d=document.createElement('div');d.style.cssText='width:36px;height:36px;display:grid;place-items:center;font-size:22px;cursor:pointer;';d.textContent=i===odd?pair[1]:pair[0];d.onclick=()=>{if(i===odd){good++;status.textContent='✅ Trouvé !';}else status.textContent='❌ Raté…';round++;setTimeout(next,500);};g.appendChild(d);}}
  next();
}

/* ========== SUITE DE CHIFFRES ========== */
function SuiteChiffres(mode,lv){
  const {wrap,status}=shell('SuiteChiffres',lv);
  let seq=[],level=lv==='e'?2:lv==='m'?3:4;
  const disp=document.createElement('div');disp.style.cssText='font-family:Bungee;font-size:46px;color:var(--pop2);min-height:60px;';wrap.appendChild(disp);
  const pad=document.createElement('div');pad.style.cssText='display:grid;grid-template-columns:repeat(3,64px);gap:8px;';wrap.appendChild(pad);
  for(let n=1;n<=9;n++){const b=document.createElement('button');b.className='bigbtn';b.style.padding='16px 0';b.textContent=n;b.onclick=()=>tap(n);b.disabled=true;pad.appendChild(b);}
  const btns=[...pad.children];let idx=0,phase='show';
  function show(){phase='show';btns.forEach(b=>b.disabled=true);seq=[];for(let i=0;i<level;i++)seq.push(1+Math.random()*9|0);let k=0;status.textContent='Mémorise…';
    const iv=setInterval(()=>{disp.textContent=seq[k];k++;if(k>seq.length){clearInterval(iv);disp.textContent='?';phase='input';idx=0;btns.forEach(b=>b.disabled=false);status.textContent='Tape la suite !';}},700);}
  function tap(n){if(phase!=='input')return;if(n===seq[idx]){idx++;disp.textContent=seq.slice(0,idx).join(' ');if(idx===seq.length){addScore(level);level++;status.textContent='✅ Niveau '+level;setTimeout(show,800);}}else{status.innerHTML=`❌ Raté ! Suite : ${level} chiffres · +${(level-1)*2}`;addScore((level-1)*2);btns.forEach(b=>b.disabled=true);if(level>4)confetti();}}
  show();
}

/* ========== PETITS CHEVAUX (course simple au dé) ========== */
function Ludo(mode,lv){
  const {wrap,status}=shell('Ludo',lv);
  const track=30;let pos=[0,0];let turn=0;
  const info=document.createElement('div');info.style.cssText='font-size:16px;text-align:center;';wrap.appendChild(info);
  const bar=document.createElement('div');bar.style.cssText='width:100%;max-width:420px;';wrap.appendChild(bar);
  function renderBar(){bar.innerHTML='';for(let p=0;p<2;p++){const row=document.createElement('div');row.style.cssText='display:flex;align-items:center;gap:6px;margin:6px 0;';const lbl=document.createElement('span');lbl.style.cssText='width:64px;font-weight:700;';lbl.textContent=mode==='duo'?(p?'J2 🔵':'J1 🔴'):(p?'🤖 Bot':'Toi 🔴');row.appendChild(lbl);
    const tr=document.createElement('div');tr.style.cssText='flex:1;height:18px;background:#2b2f5a;border-radius:9px;position:relative;';const fill=document.createElement('div');fill.style.cssText=`position:absolute;left:0;top:0;bottom:0;border-radius:9px;width:${pos[p]/track*100}%;background:${p?'#4dd7ff':'#ff4d6d'};`;tr.appendChild(fill);const horse=document.createElement('span');horse.style.cssText=`position:absolute;top:-4px;left:${Math.min(96,pos[p]/track*100)}%;font-size:18px;`;horse.textContent='🐎';tr.appendChild(horse);row.appendChild(tr);bar.appendChild(row);}}
  const dice=document.createElement('button');dice.className='bigbtn';dice.textContent='🎲 Lancer le dé';wrap.appendChild(dice);
  let over=false;
  function play(){if(over)return;const d=1+Math.random()*6|0;pos[turn]=Math.min(track,pos[turn]+d);status.textContent=`🎲 ${d} → ${mode==='duo'?(turn?'J2':'J1'):(turn?'Bot':'Toi')} avance`;renderBar();
    if(pos[turn]>=track){over=true;const w=turn===0?(mode==='duo'?'J1 🔴':'Toi 🔴'):(mode==='duo'?'J2 🔵':'le Bot');status.innerHTML=`🎉 ${w} gagne !`+(turn===0?' +12':'');if(turn===0){addScore(12);confetti();}dice.disabled=true;return;}
    turn=turn?0:1;
    if(mode!=='duo'&&turn===1){dice.disabled=true;setTimeout(()=>{play();dice.disabled=false;},700);}else info.textContent='À '+(turn?(mode==='duo'?'J2':'Bot'):(mode==='duo'?'J1':'toi'))+' de jouer';}
  dice.onclick=()=>{if(mode!=='duo'&&turn===1)return;play();};
  status.textContent='Premier à la fin gagne !';renderBar();info.textContent='À toi de jouer';
}

/* ========== SERPENTS ET ECHELLES ========== */
function Echelles(mode,lv){
  const {wrap,status}=shell('Echelles',lv);
  const ladders={3:22,8:26,20:38,28:64,42:60};const snakes={17:4,54:34,62:19,87:24,99:78};
  let pos=[1,1],turn=0,over=false;
  const grid=document.createElement('div');grid.style.cssText='display:grid;grid-template-columns:repeat(10,30px);gap:1px;';wrap.appendChild(grid);
  const cells=[];for(let i=0;i<100;i++){const d=document.createElement('div');d.style.cssText='width:30px;height:30px;display:grid;place-items:center;font-size:10px;border-radius:3px;background:#2b2f5a;color:#aaa;';cells.push(d);}
  // numérotation serpentin de bas en haut
  function draw(){grid.innerHTML='';for(let row=9;row>=0;row--){for(let col=0;col<10;col++){const n=row%2===1?row*10+(10-col):row*10+col+1;const d=cells[n-1];d.textContent=ladders[n]?'🪜':snakes[n]?'🐍':n;d.style.background=ladders[n]?'#2a5a2a':snakes[n]?'#5a2a2a':'#2b2f5a';
    let marks='';if(pos[0]===n)marks+='🔴';if(pos[1]===n)marks+=mode==='duo'?'🔵':'🤖';if(marks){d.textContent=marks;d.style.fontSize='13px';}grid.appendChild(d);}}}
  const dice=document.createElement('button');dice.className='bigbtn';dice.textContent='🎲 Lancer';wrap.appendChild(dice);
  function play(){if(over)return;const d=1+Math.random()*6|0;pos[turn]=Math.min(100,pos[turn]+d);let extra='';if(ladders[pos[turn]]){pos[turn]=ladders[pos[turn]];extra=' 🪜 monte !';}else if(snakes[pos[turn]]){pos[turn]=snakes[pos[turn]];extra=' 🐍 descend !';}
    status.textContent=`🎲 ${d}${extra}`;draw();
    if(pos[turn]>=100){over=true;const w=turn===0?'🔴 '+(mode==='duo'?'J1':'Toi'):(mode==='duo'?'🔵 J2':'🤖 Bot');status.innerHTML=`🎉 ${w} gagne !`+(turn===0?' +12':'');if(turn===0){addScore(12);confetti();}dice.disabled=true;return;}
    turn=turn?0:1;if(mode!=='duo'&&turn===1){dice.disabled=true;setTimeout(()=>{play();dice.disabled=false;},700);}}
  dice.onclick=()=>{if(mode!=='duo'&&turn===1)return;play();};
  status.textContent='Atteins la case 100 !';draw();
}

/* ========== PICTIONARY (2 joueurs) ========== */
function Pictionary(mode,lv){
  const {wrap,status}=shell('Pictionary',lv);
  const words={e:['CHAT','SOLEIL','MAISON','ARBRE','FLEUR','VOITURE','POISSON','BALLON'],m:['AVION','CHÂTEAU','ROBOT','PIZZA','GUITARE','FUSÉE'],h:['ORDINATEUR','DINOSAURE','MONTAGNE','PARAPLUIE']};
  let word=words[lv][Math.random()*words[lv].length|0];
  const secret=document.createElement('div');secret.style.cssText='background:var(--ink);padding:14px;border-radius:14px;text-align:center;';
  secret.innerHTML=`<div style="opacity:.7;font-size:13px">Mot à dessiner (J1 regarde, J2 ne regarde pas !)</div><div style="font-family:Bungee;font-size:24px;color:var(--pop2);filter:blur(8px);cursor:pointer" id="secW">${word}</div><div style="font-size:11px;opacity:.6">touche pour révéler/cacher</div>`;
  wrap.appendChild(secret);
  const sw=secret.querySelector('#secW');sw.onclick=()=>{sw.style.filter=sw.style.filter?'':'blur(8px)';};
  const cv=document.createElement('canvas');cv.width=320;cv.height=300;cv.style.cssText='background:#fff;border-radius:14px;cursor:crosshair;';wrap.appendChild(cv);
  const ctx=cv.getContext('2d');ctx.lineWidth=4;ctx.lineCap='round';ctx.strokeStyle='#0a0c1f';let drawing=false;
  function p(e){const r=cv.getBoundingClientRect();const t=e.touches?e.touches[0]:e;return{x:(t.clientX-r.left)*320/r.width,y:(t.clientY-r.top)*300/r.height};}
  function down(e){drawing=true;const{x,y}=p(e);ctx.beginPath();ctx.moveTo(x,y);e.preventDefault&&e.preventDefault();}
  function mv(e){if(!drawing)return;const{x,y}=p(e);ctx.lineTo(x,y);ctx.stroke();e.preventDefault&&e.preventDefault();}
  cv.addEventListener('mousedown',down);cv.addEventListener('mousemove',mv);cv.addEventListener('mouseup',()=>drawing=false);
  cv.addEventListener('touchstart',down);cv.addEventListener('touchmove',mv,{passive:false});cv.addEventListener('touchend',()=>drawing=false);
  const row=document.createElement('div');row.style.cssText='display:flex;gap:8px;';
  const clr=document.createElement('button');clr.className='bigbtn';clr.style.background='#ccc';clr.textContent='🧹 Effacer';clr.onclick=()=>ctx.clearRect(0,0,320,300);
  const win=document.createElement('button');win.className='bigbtn';win.textContent='✅ Deviné !';win.onclick=()=>{status.innerHTML=`🎉 Bravo ! Le mot était ${word}. +10`;addScore(10);confetti();};
  const nw=document.createElement('button');nw.className='bigbtn';nw.style.background='var(--cyan)';nw.style.color='#0a0c1f';nw.textContent='↻ Autre mot';nw.onclick=()=>Pictionary(mode,lv);
  row.appendChild(clr);row.appendChild(win);wrap.appendChild(row);wrap.appendChild(nw);
  status.textContent='J1 dessine, J2 devine !';
}

/* ========== DUEL DE TANKS (2 joueurs) ========== */
function Tank(mode,lv){
  const {wrap,status}=shell('Tank',lv);
  const cv=document.createElement('canvas');cv.width=320;cv.height=300;cv.style.background='#3a4a2a';cv.style.borderRadius='14px';wrap.appendChild(cv);
  const ctx=cv.getContext('2d');
  let t1={x:40,y:150,ang:0},t2={x:280,y:150,ang:Math.PI},bullets=[],over=false;
  const ctrl=document.createElement('div');ctrl.style.cssText='display:flex;justify-content:space-between;width:100%;max-width:420px;';
  function pad(label,up,dn,fire){const box=document.createElement('div');box.style.cssText='display:flex;flex-direction:column;gap:6px;align-items:center;';const l=document.createElement('div');l.textContent=label;l.style.fontWeight='700';box.appendChild(l);
    const u=document.createElement('button');u.className='bigbtn';u.style.padding='8px 16px';u.textContent='↻ tourne';u.onclick=up;box.appendChild(u);
    const f=document.createElement('button');f.className='bigbtn';f.style.cssText='padding:8px 16px;background:var(--pop)';f.textContent='💥 Tire';f.onclick=fire;box.appendChild(f);return box;}
  function rot(t){t.ang+=0.4;}
  function shoot(t,owner){if(over)return;bullets.push({x:t.x,y:t.y,vx:Math.cos(t.ang)*4,vy:Math.sin(t.ang)*4,o:owner});}
  ctrl.appendChild(pad('🔴 J1',()=>rot(t1),null,()=>shoot(t1,1)));
  ctrl.appendChild(pad('🔵 J2',()=>rot(t2),null,()=>shoot(t2,2)));
  wrap.appendChild(ctrl);
  function loop(){ctx.clearRect(0,0,320,300);
    [[t1,'#ff4d6d',1],[t2,'#4dd7ff',2]].forEach(([t,col])=>{ctx.fillStyle=col;ctx.fillRect(t.x-12,t.y-12,24,24);ctx.strokeStyle=col;ctx.lineWidth=4;ctx.beginPath();ctx.moveTo(t.x,t.y);ctx.lineTo(t.x+Math.cos(t.ang)*20,t.y+Math.sin(t.ang)*20);ctx.stroke();});
    bullets.forEach(b=>{b.x+=b.vx;b.y+=b.vy;ctx.fillStyle='#ffd23f';ctx.beginPath();ctx.arc(b.x,b.y,4,0,7);ctx.fill();
      const tgt=b.o===1?t2:t1;if(Math.abs(b.x-tgt.x)<14&&Math.abs(b.y-tgt.y)<14&&!over){over=true;status.innerHTML=`🎉 J${b.o} gagne le duel !`;confetti();}});
    bullets=bullets.filter(b=>b.x>0&&b.x<320&&b.y>0&&b.y<300);
    if(!over)requestAnimationFrame(loop);}
  status.textContent='Tourne, vise, tire !';loop();
}

/* ========== 7 FAMILLES (simplifié vs bot) ========== */
function SeptFamilles(mode,lv){
  const {wrap,status}=shell('SeptFamilles',lv);
  const fams=[['🦁','🐯','🐱','🐶'],['🍎','🍌','🍊','🍇'],['🚗','🚕','🚙','🚌'],['⚽','🏀','🎾','🏈']];
  const famName=['Animaux','Fruits','Voitures','Sports'];
  // distribuer
  let deck=[];fams.forEach((f,fi)=>f.forEach((c,ci)=>deck.push({f:fi,c})));deck.sort(()=>Math.random()-.5);
  let me=deck.slice(0,8),bot=deck.slice(8,16);
  let myFams=[],botFams=[];
  status.textContent='Réunis des familles ! (4 cartes)';
  const hand=document.createElement('div');hand.style.cssText='display:flex;flex-wrap:wrap;gap:6px;justify-content:center;';wrap.appendChild(hand);
  const info=document.createElement('div');info.style.cssText='text-align:center;font-size:14px;';wrap.appendChild(info);
  const ask=document.createElement('div');ask.style.cssText='display:flex;gap:8px;flex-wrap:wrap;justify-content:center;';wrap.appendChild(ask);
  function checkFams(){for(let fi=0;fi<4;fi++){if(myFams.includes(fi)||botFams.includes(fi))continue;
    if(me.filter(c=>c.f===fi).length===4){myFams.push(fi);me=me.filter(c=>c.f!==fi);}
    if(bot.filter(c=>c.f===fi).length===4){botFams.push(fi);bot=bot.filter(c=>c.f!==fi);}}}
  function render(){checkFams();hand.innerHTML='';me.forEach(c=>{const d=document.createElement('div');d.style.cssText='width:46px;height:60px;background:#fff7e6;border-radius:8px;display:grid;place-items:center;font-size:26px;';d.textContent=c.c;hand.appendChild(d);});
    info.innerHTML=`Tes familles : ${myFams.length} 🏆 · Bot : ${botFams.length}`;
    ask.innerHTML='';
    if(myFams.length+botFams.length===4){const w=myFams.length>botFams.length?'🎉 Tu gagnes !':myFams.length<botFams.length?'🤖 Le bot gagne…':'Égalité';status.innerHTML=w+(myFams.length>botFams.length?' +12':'');if(myFams.length>botFams.length){addScore(12);confetti();}return;}
    [0,1,2,3].forEach(fi=>{if(myFams.includes(fi)||botFams.includes(fi))return;const b=document.createElement('button');b.className='bigbtn';b.style.cssText='padding:8px 12px;font-size:14px;';b.textContent='Demander '+famName[fi];b.onclick=()=>askFam(fi);ask.appendChild(b);});}
  function askFam(fi){const got=bot.filter(c=>c.f===fi);if(got.length){bot=bot.filter(c=>c.f!==fi);me.push(...got);status.textContent=`✅ Le bot te donne ${got.length} ${famName[fi]} !`;render();}
    else{status.textContent='❌ Le bot n\'a pas ! À lui de jouer…';setTimeout(botTurn,600);}}
  function botTurn(){const want=[0,1,2,3].filter(fi=>!myFams.includes(fi)&&!botFams.includes(fi)&&bot.some(c=>c.f===fi));const fi=want[Math.random()*want.length|0];if(fi==null){render();return;}const got=me.filter(c=>c.f===fi);if(got.length){me=me.filter(c=>c.f!==fi);bot.push(...got);status.textContent=`🤖 Le bot te prend ${got.length} ${famName[fi]} !`;setTimeout(botTurn,700);}else{status.textContent='🤖 raté, à toi !';}render();}
  render();
}


/* ===== STATS ===== */
function showStats(){setBack(true);sfx('click');
  const s=SAVE.stats;const rate=s.played?Math.round(s.wins/s.played*100):0;
  let rows=Object.keys(s.perGame).sort((a,b)=>s.perGame[b].p-s.perGame[a].p).slice(0,8).map(k=>{
    const g=GAMES[k];const pg=s.perGame[k];return `<div class="statline"><span>${g?g.emoji+' '+g.title:k}</span><span><b>${pg.p}</b> parties · ${pg.w} 🏆</span></div>`;}).join('')||'<p style="opacity:.6">Joue pour voir tes stats !</p>';
  let fav=Object.keys(s.perGame).sort((a,b)=>s.perGame[b].p-s.perGame[a].p)[0];
  S.innerHTML=`<div class="wrap"><div class="panel"><h3>📊 Mes statistiques</h3>
    <div class="statline"><span>Parties jouées</span><b>${s.played}</b></div>
    <div class="statline"><span>Victoires</span><b>${s.wins}</b></div>
    <div class="statline"><span>Taux de victoire</span><b>${rate}%</b></div>
    <div class="statline"><span>Pièces gagnées 🪙</span><b>${SAVE.coins}</b></div>
    <div class="statline"><span>Jeu préféré</span><b>${fav&&GAMES[fav]?GAMES[fav].emoji+' '+GAMES[fav].title:'—'}</b></div>
    <div style="margin-top:14px;font-weight:700;color:var(--purple)">Détail par jeu</div>
    ${rows}
    <button class="bigbtn" style="margin-top:16px;width:100%" onclick="renderMenu()">‹ Retour</button>
  </div></div>`;
}

/* ===== BOUTIQUE (skins) ===== */
const SHOP={snake:[['#aef078','Vert',0],['#ffd23f','Or',20],['#ff4d6d','Rouge',20],['#4dd7ff','Bleu',30],['#9b5de5','Violet',40]],
  ball:[['#ff8a2b','Orange',0],['#ffd23f','Doré',20],['#19e3c2','Cyan',30],['#ff4d6d','Rose',30]]};
function showShop(){setBack(true);sfx('click');
  function block(cat,label){return `<div style="font-weight:700;color:var(--purple);margin:10px 0 6px">${label}</div>`+SHOP[cat].map(([col,name,price])=>{
    const owned=SAVE.coins>=0&&(price===0||(SAVE['owned_'+cat]||[]).includes(col));
    const active=SAVE.skin[cat]===col;
    let btn;if(active)btn=`<button class="owned" disabled>✓ Actif</button>`;
    else if(price===0||owned)btn=`<button onclick="equip('${cat}','${col}')">Choisir</button>`;
    else btn=`<button onclick="buy('${cat}','${col}',${price})">${price} 🪙</button>`;
    return `<div class="shopitem"><span class="sw" style="background:${col}"></span><span>${name}</span>${btn}</div>`;}).join('');}
  const vipKeys=Object.keys(GAMES).filter(k=>GAMES[k].vip);
  const vipBlock=`<div style="font-weight:700;color:var(--pop2);margin:4px 0 8px">⭐ Jeux VIP</div>`+vipKeys.map(k=>{const g=GAMES[k];const owned=(SAVE.vip||[]).includes(k);
    return `<div class="shopitem vipitem"><span style="font-size:26px">${g.emoji}</span><span>${g.title.replace(' ⭐VIP','')}<br><small style="opacity:.6">${g.price}</small></span>${owned?'<button class="owned" disabled>✓ Débloqué</button>':`<button onclick="doVipBuy('${k}')">${g.price}</button>`}</div>`;}).join('');
  S.innerHTML=`<div class="wrap"><div class="panel"><h3>🛍️ Boutique</h3>
    <p style="opacity:.7;font-size:14px">Tu as <b>${SAVE.coins} 🪙</b>. Gagne des pièces en jouant !</p>
    ${vipBlock}
    ${block('snake','🐍 Couleur du serpent')}
    ${block('ball','🏀 Couleur de la balle')}
    <button class="bigbtn" style="margin-top:16px;width:100%" onclick="renderMenu()">‹ Retour</button>
  </div></div>`;
}
function buy(cat,col,price){if(spendCoins(price)){SAVE['owned_'+cat]=(SAVE['owned_'+cat]||[]).concat(col);SAVE.skin[cat]=col;sfx('coin');persist();showShop();}else{sfx('lose');}}
function equip(cat,col){SAVE.skin[cat]=col;sfx('click');persist();showShop();}

/* ===== REGLAGES ===== */
function showSettings(){setBack(true);sfx('click');
  function seg(label,opts,cur,fn){return `<div class="setrow"><span>${label}</span><div class="segbtns">${opts.map(([v,t])=>`<button class="${v===cur?'on':''}" onclick="${fn}('${v}')">${t}</button>`).join('')}</div></div>`;}
  S.innerHTML=`<div class="wrap"><div class="panel"><h3>⚙️ Réglages</h3>
    ${seg('🎨 Thème',[['sombre','Sombre'],['clair','Clair'],['ocean','Océan']],SAVE.theme,'setTheme')}
    ${seg('🌐 Langue',[['fr','FR'],['en','EN']],SAVE.lang,'setLang')}
    ${seg('👶 Mode tout-petit',[['1','Oui'],['0','Non']],SAVE.tiny?'1':'0','setTiny')}
    ${seg('🔊 Effets sonores',[['1','Oui'],['0','Non']],sfxOn?'1':'0','setSfx')}
    <div class="setrow"><span>🎵 Musique</span><div class="segbtns"><button class="${musicOn?'on':''}" onclick="toggleMusicS()">${musicOn?'Activée':'Coupée'}</button></div></div>
    <div class="setrow"><span>📱 Installer l'appli</span><button class="bigbtn" style="padding:8px 16px;font-size:14px" onclick="window.__installApp&&window.__installApp()">Installer</button></div>
    <button class="bigbtn" style="margin-top:16px;width:100%" onclick="renderMenu()">‹ Retour</button>
  </div></div>`;
}
function setTheme(v){SAVE.theme=v;applyTheme();persist();sfx('click');showSettings();}
function setLang(v){SAVE.lang=v;persist();sfx('click');showSettings();}
function setTiny(v){SAVE.tiny=v==='1';persist();sfx('click');showSettings();}
function setSfx(v){sfxOn=v==='1';if(sfxOn)sfx('click');}setTimeout(()=>{},0);
function toggleMusicS(){musicOn?stopMusic():startMusic();setTimeout(showSettings,50);}

/* ===== DEFI DU JOUR ===== */
function dailyChallenge(){sfx('click');
  const today=new Date().toISOString().slice(0,10);
  const ks=Object.keys(GAMES);
  // jeu déterministe selon la date
  let seed=0;for(const ch of today)seed=(seed*31+ch.charCodeAt(0))>>>0;
  const key=ks[seed%ks.length];const g=GAMES[key];
  const done=SAVE.dailyDate===today;
  setBack(true);
  S.innerHTML=`<div class="wrap"><div class="panel" style="text-align:center"><h3>⭐ Défi du jour</h3>
    <div style="font-size:64px">${g.emoji}</div>
    <div style="font-family:Cinzel;font-size:24px;font-weight:900;margin:6px 0">${g.title}</div>
    <p style="opacity:.75">${done?'✅ Déjà réussi aujourd\'hui ! Reviens demain.':'Gagne cette partie pour décrocher le bonus du jour : +30 🪙 !'}</p>
    <button class="bigbtn" style="margin-top:14px;width:100%" onclick="startDaily('${key}')">▶ Jouer le défi</button>
    <button class="bigbtn" style="margin-top:10px;width:100%;background:#ccc" onclick="renderMenu()">‹ Retour</button>
  </div></div>`;
}
let dailyActive=null;
function startDaily(key){dailyActive=key;const g=GAMES[key];const mode=g.modes.includes('solo')?'solo':g.modes[0];startGame(key,mode,'m');}


/* ===== PWA : installable + hors-ligne ===== */
(function(){
  // manifest via blob
  const manifest={name:'Méga Jeux',short_name:'Méga Jeux',start_url:'.',display:'standalone',background_color:'#0f1230',theme_color:'#0f1230',
    icons:[{src:'data:image/svg+xml,'+encodeURIComponent('<svg xmlns="http://www.w3.org/2000/svg" width="192" height="192"><rect width="192" height="192" rx="36" fill="#0f1230"/><text x="96" y="130" font-size="110" text-anchor="middle">🎮</text></svg>'),sizes:'192x192',type:'image/svg+xml'},
      {src:'data:image/svg+xml,'+encodeURIComponent('<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512"><rect width="512" height="512" rx="96" fill="#0f1230"/><text x="256" y="350" font-size="300" text-anchor="middle">🎮</text></svg>'),sizes:'512x512',type:'image/svg+xml'}]};
  try{const blob=new Blob([JSON.stringify(manifest)],{type:'application/json'});const url=URL.createObjectURL(blob);const l=document.createElement('link');l.rel='manifest';l.href=url;document.head.appendChild(l);}catch(e){}
  // service worker inline (cache la page elle-même)
  if('serviceWorker' in navigator){
    const sw=`self.addEventListener('install',e=>self.skipWaiting());self.addEventListener('activate',e=>self.clients.claim());self.addEventListener('fetch',e=>{e.respondWith(caches.open('mj').then(c=>c.match(e.request).then(r=>r||fetch(e.request).then(resp=>{c.put(e.request,resp.clone());return resp;}).catch(()=>caches.match('./')))));});`;
    try{const b=new Blob([sw],{type:'text/javascript'});navigator.serviceWorker.register(URL.createObjectURL(b)).catch(()=>{});}catch(e){}
  }
  // bouton d'installation
  let deferred=null;
  window.addEventListener('beforeinstallprompt',e=>{e.preventDefault();deferred=e;const b=document.getElementById('installBtn');if(b)b.style.display='inline-block';});
  window.__installApp=function(){if(deferred){deferred.prompt();deferred=null;}else{alert("Pour installer : ouvre le menu de ton navigateur et choisis « Ajouter à l'écran d'accueil ».");}};
})();

/* ===== INTRO ARCADE : bandes qui apparaissent puis disparaissent (5s) ===== */
(function(){
  const st=document.getElementById('arcStripes');if(!st)return;
  const palette=[['#ff4d6d','#ffd23f'],['#19e3c2','#4dd7ff'],['#9b5de5','#ff6ad5'],['#aef078','#3fc56b'],['#ffd23f','#ff8a2b'],['#4dd7ff','#9b5de5']];
  const rows=Math.ceil(window.innerHeight/ (window.innerHeight*0.07)) + 2;
  for(let i=0;i<rows;i++){const b=document.createElement('b');const p=palette[i%palette.length];
    b.style.top=(i*7.2)+'vh';b.style.setProperty('--c1',p[0]);b.style.setProperty('--c2',p[1]);
    b.style.setProperty('--o',i%2?'right':'left');
    b.style.setProperty('--d',(i*0.06)+'s');b.style.setProperty('--d2',(i*0.06+0.5)+'s');
    st.appendChild(b);}
  let closed=false;
  function closeIntro(){if(closed)return;closed=true;const o=document.getElementById('arcadeIntro');
    if(window.startMusic&&!window.musicOn){try{startMusic();}catch(e){}}
    o.classList.add('hide');setTimeout(()=>o.remove(),800);}
  setTimeout(closeIntro,5000);                 // disparaît au bout de 5 s
  const introEl=document.getElementById('arcadeIntro');if(introEl)introEl.addEventListener('click',closeIntro); // ou au clic
})();

buildMosaic();
loadSave().then(()=>renderMenu());
</script>
</body>
</html>
