<!DOCTYPE html>
<html lang="en"> 
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="theme-color" content="#080b18">
<title>GAUTAM AI — MAYAJAL Unified Demo (V51)</title>
<style>
:root{--bg:#070a16;--panel:#10172c;--line:#819bff33;--cyan:#43e8ff;--muted:#9aa8c8;--white:#f4f7ff;--ok:#52e6ae}
*{box-sizing:border-box}
body{margin:0;background:radial-gradient(circle at 50% -10%,#1b2450 0,#0a1022 38%,var(--bg) 75%);color:var(--white);font-family:Inter,system-ui,Arial,sans-serif;min-height:100vh}
button,input,textarea,select{font:inherit}button{color:inherit;cursor:pointer}
.app{max-width:480px;margin:auto;min-height:100vh;padding:16px 15px 96px}
.app.locked{display:none}
.top{display:flex;align-items:center;justify-content:space-between;gap:10px;margin-bottom:16px}
.brand{display:flex;align-items:center;gap:9px}
.logo{width:40px;height:40px;border-radius:13px;background:linear-gradient(145deg,#42eaff,#8668ff 58%,#ff63c6);display:grid;place-items:center;color:#080b18;font-weight:900;font-size:19px}
.brand h1{font-size:17px;letter-spacing:2px;margin:0}.brand small{display:block;color:var(--muted);font-size:8px;letter-spacing:2px;margin-top:2px}
.status{font-size:9px;color:#8ef5ce;border:1px solid #39d9a64a;background:#39d9a611;border-radius:20px;padding:6px 9px;white-space:nowrap}
.view{display:none}.view.active{display:block}
.hero,.panel{border:1px solid var(--line);background:linear-gradient(145deg,#151e3bdf,#0c1228ed);border-radius:22px;padding:16px}
.eyebrow{font-size:9px;letter-spacing:2px;color:var(--cyan);font-weight:800}
.hero h2,.page-title{margin:6px 0 6px;line-height:1.15}.hero h2{font-size:25px}.page-title{font-size:21px}
.muted{font-size:11px;color:var(--muted);line-height:1.55;margin:0}
.section-head{display:flex;justify-content:space-between;align-items:end;margin:18px 2px 9px}.section-head h3{font-size:14px;margin:0}.section-head span{font-size:9px;color:var(--muted)}
.grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:9px}
.tool{border:1px solid var(--line);border-radius:16px;padding:12px;background:linear-gradient(145deg,#141d36e8,#0d1428);min-height:94px;text-align:left}
.tool strong{display:block;font-size:12px;margin-top:6px}.tool small{display:block;color:var(--muted);font-size:9px;line-height:1.4;margin-top:4px}
.daily{border:1px solid var(--line);border-radius:17px;background:#0f172e;padding:13px}
.video-row{display:flex;align-items:center;justify-content:space-between;gap:9px;padding:8px 0;border-top:1px solid #ffffff0d}.video-row:first-child{border-top:0;padding-top:0}
.num{width:24px;height:24px;border-radius:8px;background:#26345c;display:grid;place-items:center;font-size:10px;color:#b6c6ff}
.pill{font-size:9px;padding:3px 7px;border-radius:999px;border:1px solid var(--line);color:#b9caff;background:#131d36}.pill.ok{color:var(--ok);border-color:#39d9a655}
.field{width:100%;background:#080f22;border:1px solid #7189c755;border-radius:11px;padding:10px 11px;color:white;outline:none;margin:7px 0;font-size:12px}
textarea.field{min-height:82px;resize:vertical}
.primary{border:0;border-radius:11px;padding:11px 14px;background:linear-gradient(100deg,#31cce9,#8a69ff);color:#07101f;font-weight:800;font-size:11px;width:100%;margin-top:6px}
.secondary{border:1px solid var(--line);border-radius:10px;background:#182342;padding:8px 10px;font-size:10px}
.row{display:flex;gap:8px;align-items:center}.row>*{flex:1}
.notice{background:#17213b;border-left:3px solid var(--cyan);padding:10px;border-radius:8px;color:#c5d1ee;font-size:10px;line-height:1.55;margin-top:10px;white-space:pre-wrap}
.back{border:1px solid var(--line);background:#17213d;border-radius:10px;padding:7px 11px;font-size:10px;margin-bottom:10px}
.bottom{position:fixed;bottom:0;left:50%;transform:translateX(-50%);width:min(480px,100%);padding:8px 10px calc(8px + env(safe-area-inset-bottom));background:#080d1bf0;backdrop-filter:blur(18px);border-top:1px solid var(--line);display:flex;justify-content:space-around;z-index:10}
.nav{border:0;background:none;color:#8290b3;font-size:9px;display:grid;justify-items:center;gap:2px}.nav.active{color:var(--cyan)}
.auth-screen{max-width:480px;min-height:100vh;margin:auto;padding:24px 18px;display:grid;align-content:center}
.auth-card{border:1px solid #819bff44;background:linear-gradient(145deg,#151e3bee,#0c1228f5);border-radius:24px;padding:22px}
</style>
</head>
<body>
<section class="auth-screen" id="authScreen">
  <div class="auth-card">
    <div style="display:flex;align-items:center;gap:10px;margin-bottom:14px">
      <div class="logo">G</div>
      <div><h1 style="margin:0;font-size:20px;letter-spacing:2px">GAUTAM AI</h1><small style="color:var(--muted);font-size:10px">V51 UNIFIED BROWSER DEMO</small></div>
    </div>
    <input class="field" id="authUser" value="gautam_creator">
    <input class="field" id="authPass" type="password" value="demo1234">
    <div class="row">
      <button class="primary" id="loginBtn" type="button">Login</button>
      <button class="secondary" id="quickBtn" type="button" style="padding:11px">Quick Enter</button>
    </div>
  </div>
</section>
<main class="app locked" id="mainApp">
  <header class="top">
    <div class="brand"><div class="logo">G</div><div><h1>GAUTAM AI</h1><small>MAYAJAL • V51 DEMO</small></div></div>
    <div class="row" style="flex:0;gap:5px"><span class="status" id="apiBadge">● LOCAL DEMO</span><button class="secondary" id="logoutBtn" type="button">Exit</button></div>
  </header>
  <section id="home" class="view active">
    <div class="hero"><div class="eyebrow">COMMAND CENTER</div><h2>Think Beyond.<br>Ship V51 Cleanly.</h2><p class="muted">V1–V4 UI shell + V32–V41 YouTube tools + V42–V51 Anime/Wav2Lip demo.</p></div>
    <div class="section-head"><h3>Workspaces</h3><span>TAP</span></div>
    <div class="grid">
      <button class="tool" data-open="assistant">✦<strong>AI Assistant</strong><small>Hindi/English prompt builder</small></button>
      <button class="tool" data-open="youtube">▶<strong>YouTube Suite</strong><small>SEO & analytics preview</small></button>
      <button class="tool" data-open="studio">◈<strong>MAYAJAL Studio</strong><small>Queue 01–05 briefs</small></button>
      <button class="tool" data-open="backend">⌘<strong>Backend</strong><small>Test /health endpoint</small></button>
    </div>
    <div class="section-head"><h3>Daily Queue</h3><span>01–05</span></div>
    <div class="daily" id="queueList"></div>
  </section>
  <section id="assistant" class="view"><button class="back" data-home>← Home</button><div class="panel"><div class="eyebrow">V9/V10</div><h2 class="page-title">AI Assistant</h2><textarea id="aiPrompt" class="field" placeholder="Enter topic..."></textarea><button class="primary" id="runAiBtn" type="button">Generate Draft</button><div class="notice" id="aiOut" hidden></div></div></section>
  <section id="youtube" class="view"><button class="back" data-home>← Home</button><div class="panel"><div class="eyebrow">V32–V41</div><h2 class="page-title">YouTube Suite</h2><input id="ytTopic" class="field" placeholder="e.g. Hindi mystery anime"><button class="primary" id="runYtBtn" type="button">Preview Report</button><div class="notice" id="ytOut" hidden></div></div></section>
  <section id="studio" class="view"><button class="back" data-home>← Home</button><div class="panel"><div class="eyebrow">V40–V42</div><h2 class="page-title">MAYAJAL Studio</h2><input id="projTitle" class="field" placeholder="Episode title"><select id="projSlot" class="field"><option value="01">01 — Anime Story</option><option value="02">02 — Story Video</option><option value="03">03 — Short A</option><option value="04">04 — Short B</option><option value="05">05 — Short C</option></select><button class="primary" id="addBriefBtn" type="button">Queue Brief</button><div class="notice" id="studioOut" hidden></div></div></section>
  <section id="backend" class="view"><button class="back" data-home>← Home</button><div class="panel"><div class="eyebrow">API</div><h2 class="page-title">Backend Check</h2><input id="baseUrl" class="field" type="url" placeholder="https://your-backend.onrender.com"><button class="primary" id="healthBtn" type="button">Test GET /health</button><div class="notice" id="healthOut">Not tested yet.</div></div></section>
  <nav class="bottom">
    <button class="nav active" data-tab="home">⌂<br>Home</button>
    <button class="nav" data-tab="assistant">✦<br>AI</button>
    <button class="nav" data-tab="youtube">▶<br>YT</button>
    <button class="nav" data-tab="studio">◈<br>Studio</button>
    <button class="nav" data-tab="backend">⌘<br>Server</button>
  </nav>
</main>
<script>
const slots=[['01','Anime Story','~10m'],['02','Story Video','~10m'],['03','Short A','9:16'],['04','Short B','9:16'],['05','Short C','9:16']];
const queue={};
function esc(s){return String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]))}
function openView(id){document.querySelectorAll('.view').forEach(v=>v.classList.toggle('active',v.id===id));document.querySelectorAll('.nav').forEach(n=>n.classList.toggle('active',n.dataset.tab===id))}
function renderQueue(){document.getElementById('queueList').innerHTML=slots.map(([n,t,s])=>`<div class="video-row"><div class="num">${n}</div><div style="flex:1"><b style="font-size:11px;display:block">${esc(queue[n]||t)}</b><small style="font-size:9px;color:var(--muted)">${esc(s)}</small></div><span class="pill ${queue[n]?'ok':''}">${queue[n]?'QUEUED':'READY'}</span></div>`).join('')}
function enter(){document.getElementById('authScreen').style.display='none';document.getElementById('mainApp').classList.remove('locked');renderQueue();openView('home')}
document.getElementById('quickBtn').onclick=enter;
document.getElementById('loginBtn').onclick=enter;
document.getElementById('logoutBtn').onclick=()=>{document.getElementById('mainApp').classList.add('locked');document.getElementById('authScreen').style.display='grid'};
document.querySelectorAll('[data-open]').forEach(b=>b.onclick=()=>openView(b.dataset.open));
document.querySelectorAll('[data-home]').forEach(b=>b.onclick=()=>openView('home'));
document.querySelectorAll('.nav').forEach(b=>b.onclick=()=>openView(b.dataset.tab));
document.getElementById('runAiBtn').onclick=()=>{const o=document.getElementById('aiOut');o.hidden=false;o.textContent='Draft ready: '+(document.getElementById('aiPrompt').value.trim()||'Sample Hindi anime hook')};
document.getElementById('runYtBtn').onclick=()=>{const o=document.getElementById('ytOut');o.hidden=false;o.textContent='Demo report for: '+(document.getElementById('ytTopic').value.trim()||'general')};
document.getElementById('addBriefBtn').onclick=()=>{const t=document.getElementById('projTitle').value.trim(),s=document.getElementById('projSlot').value,o=document.getElementById('studioOut');o.hidden=false;if(!t){o.textContent='Enter a title.';return}queue[s]=t;renderQueue();o.textContent='Queued ['+s+'] '+t};
document.getElementById('healthBtn').onclick=async()=>{const o=document.getElementById('healthOut');try{const u=new URL(document.getElementById('baseUrl').value.trim());const r=await fetch(u.origin+'/health');o.textContent='HTTP '+r.status+': '+(await r.text()).slice(0,200)}catch(e){o.textContent='Offline or CORS blocked: '+e.message}};
</script>
</body>
</html>
