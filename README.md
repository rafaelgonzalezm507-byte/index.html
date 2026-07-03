<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1.0">
<title>OSCIDEC | Operaciones de Seguridad, Ciberinteligencia y Desarrollo de Código</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700;900&family=Share+Tech+Mono&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
/* ══════════════════════════════════════════════════════
   VARIABLES & RESET
══════════════════════════════════════════════════════ */
:root {
  --blue-glow: #1a6fff;
  --blue-bright: #4d9fff;
  --blue-neon: #00c8ff;
  --blue-deep: #0a1628;
  --blue-mid: #0d1f3c;
  --silver: #c8d8f0;
  --silver-bright: #e8f0ff;
  --white: #ffffff;
  --dark: #020810;
  --darker: #010510;
  --text-dim: #7090b8;
  --text-muted: #3a5070;
  --green: #10b981;
  --amber: #f59e0b;
  --red: #ef4444;
  --border: rgba(26,111,255,0.2);
  --border-bright: rgba(77,159,255,0.4);
}
*,*::before,*::after{box-sizing:border-box;margin:0;padding:0}
html{scroll-behavior:smooth;font-size:16px}
body{
  background:var(--darker);
  color:var(--silver);
  font-family:'Inter',sans-serif;
  overflow-x:hidden;
  line-height:1.6;
}

/* ══════════════════════════════════════════════════════
   SCROLLBAR — FUTURISTA AZUL METÁLICO
══════════════════════════════════════════════════════ */
::-webkit-scrollbar{width:8px;background:var(--darker)}
::-webkit-scrollbar-track{
  background:linear-gradient(180deg,#020810,#0a1628 50%,#020810);
  border-left:1px solid rgba(26,111,255,0.1);
}
::-webkit-scrollbar-thumb{
  background:linear-gradient(180deg,#4d9fff,#1a6fff 40%,#0040cc 80%,#4d9fff);
  border-radius:2px;
  border:1px solid rgba(0,200,255,0.3);
  box-shadow:0 0 10px rgba(26,111,255,0.8),0 0 20px rgba(26,111,255,0.3),inset 0 1px 0 rgba(255,255,255,0.2);
}
::-webkit-scrollbar-thumb:hover{
  background:linear-gradient(180deg,#00c8ff,#4d9fff 50%,#1a6fff);
  box-shadow:0 0 16px rgba(0,200,255,1),0 0 32px rgba(77,159,255,0.5);
}
::-webkit-scrollbar-corner{background:var(--darker)}
html{scrollbar-width:thin;scrollbar-color:#1a6fff #020810}

/* ══════════════════════════════════════════════════════
   SCROLL PROGRESS
══════════════════════════════════════════════════════ */
#progressBar{
  position:fixed;top:0;left:0;height:2px;width:0%;
  background:linear-gradient(90deg,#00c8ff,#1a6fff,#4d9fff,#00c8ff);
  background-size:300% 100%;
  animation:progressShimmer 2s linear infinite;
  z-index:9999;
  box-shadow:0 0 12px rgba(0,200,255,0.9),0 0 24px rgba(26,111,255,0.5);
  transition:width .1s;
}
@keyframes progressShimmer{0%{background-position:300% 0}100%{background-position:0% 0}}

/* ══════════════════════════════════════════════════════
   CANVAS BG
══════════════════════════════════════════════════════ */
#bgCanvas{position:fixed;top:0;left:0;width:100%;height:100%;z-index:-1;pointer-events:none}

/* ══════════════════════════════════════════════════════
   LOGO OSCIDEC — FUTURISTA AZUL METÁLICO
══════════════════════════════════════════════════════ */
.logo-oscidec{
  font-family:'Orbitron',monospace;
  font-weight:900;
  font-size:clamp(1.1rem,2.5vw,1.4rem);
  letter-spacing:0.25em;
  text-transform:uppercase;
  background:linear-gradient(135deg,
    #ffffff 0%,
    #c8d8ff 20%,
    #4d9fff 40%,
    #1a6fff 50%,
    #4d9fff 60%,
    #c8d8ff 80%,
    #ffffff 100%
  );
background-size:200% 200%;
  -webkit-background-clip:text;
  -webkit-text-fill-color:transparent;
  background-clip:text;
  animation:logoShimmer 4s ease-in-out infinite;
  text-shadow:none;
  filter:drop-shadow(0 0 12px rgba(77,159,255,0.8));
  cursor:pointer;
  text-decoration:none;
  display:inline-block;
}
.logo-oscidec:hover{
  animation:logoShimmerFast 1s ease-in-out infinite;
  filter:drop-shadow(0 0 20px rgba(0,200,255,1));
}
@keyframes logoShimmer{
  0%,100%{background-position:0% 50%}
  50%{background-position:100% 50%}
}
@keyframes logoShimmerFast{
  0%{background-position:0% 50%}
  100%{background-position:200% 50%}
}
.logo-tagline{
  font-size:8px;
  letter-spacing:0.15em;
  color:var(--text-dim);
  text-transform:uppercase;
  font-family:'Share Tech Mono',monospace;
  display:block;
  margin-top:2px;
}

/* ══════════════════════════════════════════════════════
   TOPBAR
══════════════════════════════════════════════════════ */
.topbar{
  background:rgba(2,8,16,0.95);
  border-bottom:1px solid rgba(26,111,255,0.15);
  padding:5px 24px;
  display:flex;justify-content:space-between;align-items:center;
  font-size:9px;color:var(--blue-bright);
  position:sticky;top:0;z-index:80;
  backdrop-filter:blur(20px);
  font-family:'Share Tech Mono',monospace;
  letter-spacing:0.08em;
}
.topbar-pulse{
  display:inline-block;width:5px;height:5px;border-radius:50%;
  background:var(--blue-neon);margin-right:6px;
  animation:topPulse 2s infinite;
}
@keyframes topPulse{0%,100%{opacity:1;box-shadow:0 0 6px var(--blue-neon)}50%{opacity:0.4;box-shadow:none}}

/* ══════════════════════════════════════════════════════
   NAV
══════════════════════════════════════════════════════ */
nav{
  background:rgba(2,8,16,0.92);
  border-bottom:1px solid var(--border);
  padding:14px 24px;
  display:flex;justify-content:space-between;align-items:center;
  position:sticky;top:26px;z-index:70;
  backdrop-filter:blur(20px);
}
.nav-links{display:flex;gap:0;list-style:none}
.nav-links li a{
  display:block;padding:8px 14px;
  font-size:10px;text-transform:uppercase;letter-spacing:0.12em;
  color:var(--silver);text-decoration:none;
  font-family:'Share Tech Mono',monospace;
  transition:all .2s;position:relative;
}
.nav-links li a::after{
  content:'';position:absolute;bottom:0;left:50%;right:50%;
  height:1px;background:var(--blue-neon);
  transition:all .25s;opacity:0;
}
.nav-links li a:hover{color:var(--white)}
.nav-links li a:hover::after{left:14px;right:14px;opacity:1;box-shadow:0 0 8px var(--blue-neon)}
.nav-links li a.active{color:var(--blue-neon)}

.nav-cta{
  background:linear-gradient(135deg,var(--blue-glow),#0040cc);
  color:var(--white);border:none;padding:9px 20px;border-radius:4px;
  font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:0.12em;
  cursor:pointer;font-family:'Share Tech Mono',monospace;
  transition:all .2s;text-decoration:none;display:inline-block;
  box-shadow:0 0 20px rgba(26,111,255,0.4);
}
.nav-cta:hover{
  background:linear-gradient(135deg,var(--blue-neon),var(--blue-glow));
  box-shadow:0 0 30px rgba(0,200,255,0.6);transform:translateY(-1px);
}

/* ══════════════════════════════════════════════════════
   PAGE SECTIONS (SPA routing)
══════════════════════════════════════════════════════ */
.page{display:none;min-height:100vh;animation:pageIn .3s ease}
.page.active{display:block}
@keyframes pageIn{from{opacity:0;transform:translateY(8px)}to{opacity:1;transform:translateY(0)}}

/* ══════════════════════════════════════════════════════
   SECTION HEADER
══════════════════════════════════════════════════════ */
.section-header{margin-bottom:48px}
.section-eyebrow{
  font-size:9px;text-transform:uppercase;letter-spacing:0.2em;
  color:var(--blue-neon);font-family:'Share Tech Mono',monospace;
  margin-bottom:8px;display:block;
}
.section-title{
  font-family:'Orbitron',monospace;font-weight:700;
  font-size:clamp(1.4rem,3vw,2.2rem);
  color:var(--white);letter-spacing:0.05em;text-transform:uppercase;
}
 .section-title span{
  background:linear-gradient(135deg,var(--blue-neon),var(--blue-bright));
  -webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;
}

/* ══════════════════════════════════════════════════════
   HERO
══════════════════════════════════════════════════════ */
.hero{
  min-height:calc(100vh - 80px);
  display:flex;flex-direction:column;justify-content:center;align-items:center;
  text-align:center;padding:60px 24px 40px;
  position:relative;
}
.hero-badge{
  border:1px solid var(--border-bright);
  background:rgba(26,111,255,0.06);
  padding:6px 18px;border-radius:2px;
  font-size:10px;color:var(--blue-neon);
  font-family:'Share Tech Mono',monospace;letter-spacing:0.12em;
  margin-bottom:32px;display:inline-flex;align-items:center;gap:8px;
  backdrop-filter:blur(8px);
}
.hero-title{
  font-family:'Orbitron',monospace;font-weight:900;
  font-size:clamp(2rem,6vw,4.5rem);
  letter-spacing:0.15em;text-transform:uppercase;
  line-height:1.1;margin-bottom:8px;
  color:var(--white);
  text-shadow:0 0 60px rgba(77,159,255,0.3);
}
.hero-subtitle-brand{
  font-family:'Orbitron',monospace;font-weight:700;
  font-size:clamp(0.6rem,1.5vw,0.85rem);
  letter-spacing:0.3em;text-transform:uppercase;
  color:var(--text-dim);margin-bottom:28px;display:block;
}
.hero-desc{
  max-width:700px;font-size:14px;color:var(--text-dim);
  line-height:1.8;margin-bottom:40px;font-family:'Inter',sans-serif;
}
.hero-btns{display:flex;gap:14px;flex-wrap:wrap;justify-content:center;margin-bottom:60px}
.btn-primary{
  background:linear-gradient(135deg,var(--blue-glow),#0040cc);
  color:var(--white);border:none;padding:14px 32px;border-radius:4px;
  font-size:11px;font-weight:700;text-transform:uppercase;letter-spacing:0.12em;
  cursor:pointer;font-family:'Share Tech Mono',monospace;
  transition:all .25s;box-shadow:0 0 24px rgba(26,111,255,0.5);
}
.btn-primary:hover{
  background:linear-gradient(135deg,var(--blue-neon),var(--blue-glow));
  box-shadow:0 0 40px rgba(0,200,255,0.7);transform:translateY(-2px);
}
.btn-outline{
  background:transparent;color:var(--silver-bright);
  border:1px solid rgba(77,159,255,0.35);padding:13px 28px;border-radius:4px;
  font-size:11px;font-family:'Share Tech Mono',monospace;
  text-transform:uppercase;letter-spacing:0.1em;cursor:pointer;transition:all .25s;
}
.btn-outline:hover{
  border-color:var(--blue-neon);color:var(--blue-neon);
  background:rgba(26,111,255,0.08);box-shadow:0 0 20px rgba(0,200,255,0.2);
}

/* STATS ROW */
.hero-stats{
  display:grid;grid-template-columns:repeat(4,1fr);gap:1px;
  width:100%;max-width:800px;
  border:1px solid var(--border);background:var(--border);
  border-radius:6px;overflow:hidden;
}
.hero-stat{
  background:rgba(10,22,40,0.9);padding:20px 16px;text-align:center;
}
.hero-stat-val{
  font-family:'Orbitron',monospace;font-weight:700;font-size:1.3rem;
  color:var(--blue-neon);display:block;
}
.hero-stat-lbl{font-size:9px;color:var(--text-dim);text-transform:uppercase;letter-spacing:0.1em;margin-top:4px;font-family:'Share Tech Mono',monospace}

/* ══════════════════════════════════════════════════════
   TERMINAL
══════════════════════════════════════════════════════ */
.terminal-wrap{
  max-width:960px;margin:0 auto;
  border:1px solid var(--border-bright);border-radius:10px;overflow:hidden;
  box-shadow:0 0 40px rgba(26,111,255,0.12),inset 0 0 60px rgba(26,111,255,0.03);
}
.terminal-bar{
  background:rgba(10,22,40,0.95);border-bottom:1px solid var(--border);
  padding:10px 16px;display:flex;justify-content:space-between;align-items:center;
}
.term-dots{display:flex;gap:6px}
.term-dots span{width:11px;height:11px;border-radius:50%;display:inline-block}
.term-body{
  background:rgba(1,5,16,0.97);padding:18px;height:340px;
  overflow-y:auto;font-family:'Share Tech Mono',monospace;font-size:12px;
  color:var(--blue-neon);
  scrollbar-width:thin;scrollbar-color:rgba(26,111,255,0.4) rgba(10,22,40,0.5);
}
.term-body::-webkit-scrollbar{width:4px}
.term-body::-webkit-scrollbar-thumb{background:rgba(26,111,255,0.5);border-radius:2px;box-shadow:0 0 6px rgba(26,111,255,0.6)}
.term-prompt-row{display:flex;align-items:center;gap:8px;margin-top:6px}
.term-prompt-label{color:var(--blue-neon);font-weight:700;white-space:nowrap}
#termInput{
  background:transparent;border:none;outline:none;
  color:var(--white);font-family:'Share Tech Mono',monospace;font-size:12px;
  width:100%;caret-color:var(--blue-neon);
}
.term-line{margin:2px 0;line-height:1.5}
.term-out{color:var(--silver)}
.term-success{color:var(--green)}
.term-error{color:var(--red)}
.term-warn{color:var(--amber)}
.term-info{color:var(--blue-bright)}
.term-cmd{color:var(--white)}
.term-comment{color:var(--text-muted)}

/* ══════════════════════════════════════════════════════
   CARDS
══════════════════════════════════════════════════════ */
.card{
  background:rgba(10,22,40,0.7);
  border:1px solid var(--border);
  border-radius:8px;padding:24px;
  transition:all .25s;
  cursor:default;
}
.card:hover{
  border-color:var(--border-bright);
  box-shadow:0 0 20px rgba(26,111,255,0.1);
  transform:translateY(-2px);
}
.card-icon{font-size:1.5rem;margin-bottom:14px;display:block}
.card-title{
  font-family:'Orbitron',monospace;font-size:11px;font-weight:700;
  text-transform:uppercase;letter-spacing:0.1em;color:var(--white);margin-bottom:8px;
}
.card-desc{font-size:11px;color:var(--text-dim);line-height:1.65;font-family:'Inter',sans-serif}

/* Grid layouts */
.grid-3{display:grid;grid-template-columns:repeat(auto-fit,minmax(260px,1fr));gap:16px}
.grid-4{display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:14px}
.grid-2{display:grid;grid-template-columns:repeat(auto-fit,minmax(320px,1fr));gap:20px}

/* ══════════════════════════════════════════════════════
   CONTAINER
══════════════════════════════════════════════════════ */
.container{max-width:1200px;margin:0 auto;padding:0 24px}
.section-pad{padding:72px 0}

/* ══════════════════════════════════════════════════════
   BLOG
══════════════════════════════════════════════════════ */
.blog-card{
  background:rgba(10,22,40,0.7);border:1px solid var(--border);
  border-radius:8px;overflow:hidden;transition:all .25s;
}
.blog-card:hover{border-color:var(--border-bright);box-shadow:0 0 20px rgba(26,111,255,0.1);transform:translateY(-2px)}
.blog-card-header{padding:20px 20px 0}
.blog-tag{
  font-size:8px;text-transform:uppercase;letter-spacing:0.15em;
  font-family:'Share Tech Mono',monospace;padding:3px 10px;border-radius:2px;
  display:inline-block;margin-bottom:10px;
}
.blog-tag.red{background:rgba(239,68,68,0.15);color:#f87171;border:1px solid rgba(239,68,68,0.25)}
.blog-tag.blue{background:rgba(26,111,255,0.15);color:var(--blue-bright);border:1px solid var(--border)}
.blog-tag.green{background:rgba(16,185,129,0.15);color:#34d399;border:1px solid rgba(16,185,129,0.25)}
.blog-tag.amber{background:rgba(245,158,11,0.15);color:#fbbf24;border:1px solid rgba(245,158,11,0.25)}
.blog-title{
  font-family:'Orbitron',monospace;font-size:12px;font-weight:700;
  color:var(--white);margin-bottom:10px;line-height:1.4;text-transform:uppercase;letter-spacing:0.05em;
}
.blog-excerpt{font-size:11px;color:var(--text-dim);line-height:1.6;margin-bottom:16px;font-family:'Inter',sans-serif}
.blog-meta{
  border-top:1px solid var(--border);padding:12px 20px;
  display:flex;justify-content:space-between;align-items:center;
  font-size:9px;color:var(--text-muted);font-family:'Share Tech Mono',monospace;letter-spacing:0.08em;
}
.blog-read-btn{
  font-size:9px;color:var(--blue-bright);cursor:pointer;
  background:none;border:none;font-family:'Share Tech Mono',monospace;
  letter-spacing:0.1em;text-transform:uppercase;transition:color .2s;
}
.blog-read-btn:hover{color:var(--blue-neon)}

/* Blog full article modal */
.modal-overlay{
  position:fixed;inset:0;background:rgba(0,0,0,0.9);
  z-index:1000;display:none;align-items:center;justify-content:center;
  padding:20px;backdrop-filter:blur(8px);
}
.modal-overlay.open{display:flex}
.modal-box{
  background:#06101e;border:1px solid var(--border-bright);
  border-radius:10px;max-width:720px;width:100%;max-height:85vh;
  overflow-y:auto;padding:32px;position:relative;
  box-shadow:0 0 60px rgba(26,111,255,0.2);
}
.modal-close{
  position:absolute;top:16px;right:16px;
  background:none;border:none;color:var(--text-dim);cursor:pointer;
  font-size:1.2rem;transition:color .2s;
}
.modal-close:hover{color:var(--blue-neon)}

/* ══════════════════════════════════════════════════════
   CHATBOT / WHATSAPP WIDGET
══════════════════════════════════════════════════════ */
.chatbot-fab{
  position:fixed;bottom:28px;right:28px;z-index:500;
  width:58px;height:58px;border-radius:50%;
  background:linear-gradient(135deg,#25d366,#128c7e);
  border:none;cursor:pointer;
  display:flex;align-items:center;justify-content:center;
  box-shadow:0 4px 20px rgba(37,211,102,0.5);
  transition:all .25s;font-size:1.5rem;color:white;
  animation:fabPulse 3s ease-in-out infinite;
}
.chatbot-fab:hover{transform:scale(1.1);box-shadow:0 6px 30px rgba(37,211,102,0.7)}
@keyframes fabPulse{0%,100%{box-shadow:0 4px 20px rgba(37,211,102,0.5)}50%{box-shadow:0 4px 32px rgba(37,211,102,0.8),0 0 0 8px rgba(37,211,102,0.1)}}
.chatbot-fab .fab-badge{
  position:absolute;top:-3px;right:-3px;
  background:var(--red);color:white;border-radius:50%;
  width:18px;height:18px;font-size:9px;
  display:flex;align-items:center;justify-content:center;
  font-family:'Share Tech Mono',monospace;font-weight:700;
  border:2px solid var(--darker);
}
[06/13, 8:58 a. m.] Tincito: .chatbot-panel{
  position:fixed;bottom:96px;right:28px;z-index:500;
  width:340px;background:#06101e;
  border:1px solid var(--border-bright);border-radius:12px;
  box-shadow:0 0 40px rgba(26,111,255,0.2);
  display:none;flex-direction:column;overflow:hidden;
  animation:slideUp .3s ease;
}
.chatbot-panel.open{display:flex}
@keyframes slideUp{from{opacity:0;transform:translateY(16px)}to{opacity:1;transform:translateY(0)}}
.chat-header{
  background:linear-gradient(135deg,#25d366,#128c7e);
  padding:14px 16px;display:flex;align-items:center;gap:10px;
}
.chat-avatar{
  width:38px;height:38px;border-radius:50%;
  background:rgba(255,255,255,0.2);
  display:flex;align-items:center;justify-content:center;
  font-size:1.2rem;color:white;flex-shrink:0;
}
.chat-header-info h4{font-size:13px;font-weight:700;color:white;margin-bottom:2px}
.chat-header-info span{font-size:10px;color:rgba(255,255,255,0.8)}
.chat-close-btn{margin-left:auto;background:none;border:none;color:rgba(255,255,255,0.8);cursor:pointer;font-size:1rem;transition:color .2s}
.chat-close-btn:hover{color:white}
.chat-messages{
  flex:1;max-height:260px;overflow-y:auto;padding:16px;
  display:flex;flex-direction:column;gap:10px;
  scrollbar-width:thin;scrollbar-color:rgba(26,111,255,0.3) transparent;
}
.chat-bubble{
  max-width:80%;padding:10px 13px;border-radius:12px;
  font-size:12px;line-height:1.5;font-family:'Inter',sans-serif;
}
.chat-bubble.bot{
  background:rgba(26,111,255,0.12);border:1px solid var(--border);
  color:var(--silver);border-radius:4px 12px 12px 12px;align-self:flex-start;
}
.chat-bubble.user{
  background:linear-gradient(135deg,#25d366,#128c7e);
  color:white;border-radius:12px 4px 12px 12px;align-self:flex-end;
}
.chat-quick-btns{
  padding:10px 16px;display:flex;flex-wrap:wrap;gap:6px;
  border-top:1px solid var(--border);
}
.chat-quick-btn{
  background:rgba(26,111,255,0.1);border:1px solid var(--border);
  color:var(--blue-bright);font-size:10px;padding:5px 10px;border-radius:20px;
  cursor:pointer;font-family:'Share Tech Mono',monospace;letter-spacing:0.06em;
  transition:all .2s;white-space:nowrap;
}
.chat-quick-btn:hover{background:rgba(26,111,255,0.2);border-color:var(--border-bright);color:var(--white)}
.chat-input-row{
  display:flex;gap:8px;padding:12px 16px;
  border-top:1px solid var(--border);
}
.chat-input{
  flex:1;background:rgba(10,22,40,0.8);border:1px solid var(--border);
  color:var(--white);font-size:12px;padding:9px 12px;border-radius:6px;
  outline:none;font-family:'Inter',sans-serif;transition:border-color .2s;
}
.chat-input:focus{border-color:var(--blue-bright)}
.chat-send{
  background:linear-gradient(135deg,#25d366,#128c7e);
  border:none;color:white;width:36px;height:36px;border-radius:6px;
  cursor:pointer;font-size:0.85rem;transition:all .2s;
}
.chat-send:hover{transform:scale(1.05)}

/* ══════════════════════════════════════════════════════
   VT SCANNER
══════════════════════════════════════════════════════ */
.scanner-box{
  background:rgba(6,9,19,0.9);border:1px solid rgba(167,139,250,0.2);
  border-radius:12px;padding:32px;
  box-shadow:0 0 40px rgba(167,139,250,0.05);
}
.scanner-input{
  background:#020810;border:1px solid #1e293b;border-radius:8px;
  padding:13px 16px;font-size:13px;font-family:'Share Tech Mono',monospace;
  color:var(--blue-neon);outline:none;width:100%;
  transition:border-color .2s;
}
.scanner-input:focus{border-color:#7c3aed}
.scan-btn{
  background:#7c3aed;color:white;border:none;padding:13px 28px;
  border-radius:8px;font-size:11px;font-weight:700;
  text-transform:uppercase;letter-spacing:0.08em;cursor:pointer;
  font-family:'Share Tech Mono',monospace;transition:background .2s;
  display:flex;align-items:center;gap:8px;
}
.scan-btn:hover{background:#6d28d9}

/* ══════════════════════════════════════════════════════
   CONTACT FORM
══════════════════════════════════════════════════════ */
.form-group{margin-bottom:16px}
.form-label{
  display:block;font-size:9px;text-transform:uppercase;letter-spacing:0.12em;
  color:var(--text-dim);font-family:'Share Tech Mono',monospace;font-weight:700;margin-bottom:6px;
}
.form-input,.form-select,.form-textarea{
  width:100%;background:rgba(10,22,40,0.8);border:1px solid var(--border);
  color:var(--white);padding:11px 14px;border-radius:6px;
  font-size:12px;font-family:'Inter',sans-serif;outline:none;
  transition:border-color .2s;
}
.form-input:focus,.form-select:focus,.form-textarea:focus{border-color:var(--blue-bright)}
.form-textarea{resize:vertical;min-height:100px}
.form-select option{background:#06101e}
.form-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:14px}

/* ══════════════════════════════════════════════════════
   POLICY PAGE
══════════════════════════════════════════════════════ */
.policy-content{
  max-width:860px;margin:0 auto;
  background:rgba(10,22,40,0.5);border:1px solid var(--border);
  border-radius:10px;padding:40px;
}
.policy-h2{
  font-family:'Orbitron',monospace;font-size:14px;font-weight:700;
  color:var(--blue-bright);text-transform:uppercase;letter-spacing:0.08em;
  margin:28px 0 12px;padding-bottom:8px;border-bottom:1px solid var(--border);
}
.policy-p{font-size:12px;color:var(--silver);line-height:1.8;margin-bottom:10px;font-family:'Inter',sans-serif}
.policy-ul{padding-left:20px;margin-bottom:10px}
.policy-ul li{font-size:12px;color:var(--silver);line-height:1.8;margin-bottom:4px;font-family:'Inter',sans-serif}

/* ══════════════════════════════════════════════════════
   FOOTER
══════════════════════════════════════════════════════ */
footer{
  background:rgba(2,8,16,0.97);border-top:1px solid var(--border);
  padding:48px 24px 24px;
}
.footer-grid{
  display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));
  gap:32px;max-width:1200px;margin:0 auto 32px;
}
.footer-col-title{
  font-family:'Orbitron',monospace;font-size:10px;font-weight:700;
  text-transform:uppercase;letter-spacing:0.15em;color:var(--white);margin-bottom:14px;
}
.footer-link{
  display:block;font-size:11px;color:var(--text-dim);text-decoration:none;
  margin-bottom:7px;transition:color .2s;font-family:'Inter',sans-serif;
  cursor:pointer;background:none;border:none;text-align:left;width:100%;
}
.footer-link:hover{color:var(--blue-neon)}
.footer-bottom{
  max-width:1200px;margin:0 auto;
  border-top:1px solid var(--border);padding-top:20px;
  display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;
  gap:10px;font-size:9px;color:var(--text-muted);
  font-family:'Share Tech Mono',monospace;letter-spacing:0.08em;
}

/* ══════════════════════════════════════════════════════
   SOCIAL
══════════════════════════════════════════════════════ */
.social-btn{
  width:32px;height:32px;border-radius:5px;
  background:rgba(10,22,40,0.9);border:1px solid var(--border);
  display:inline-flex;align-items:center;justify-content:center;
  color:var(--text-dim);font-size:12px;text-decoration:none;
  transition:all .2s;cursor:pointer;
}
.social-btn:hover{border-color:var(--border-bright);color:var(--blue-neon);background:rgba(26,111,255,0.1)}

/* ══════════════════════════════════════════════════════
   TICKER
══════════════════════════════════════════════════════ */
.ticker-wrap{
  background:rgba(10,22,40,0.8);border-top:1px solid var(--border);
  border-bottom:1px solid var(--border);padding:8px 0;overflow:hidden;
}
.ticker-track{
  display:flex;white-space:nowrap;
  animation:ticker 30s linear infinite;
  font-family:'Share Tech Mono',monospace;font-size:10px;color:var(--text-dim);
  letter-spacing:0.08em;
}
.ticker-track:hover{animation-play-state:paused}
.ticker-item{margin-right:60px}
.ticker-item span{color:var(--blue-neon);margin-right:8px}
@keyframes ticker{0%{transform:translateX(0)}100%{transform:translateX(-50%)}}

/* ══════════════════════════════════════════════════════
   SEPARADORES
══════════════════════════════════════════════════════ */
.divider{
  height:1px;background:linear-gradient(90deg,transparent,var(--border-bright),transparent);
  margin:40px 0;
}

/* ══════════════════════════════════════════════════════
   RESPONSIVE
══════════════════════════════════════════════════════ */
@media(max-width:768px){
  .nav-links{display:none}
  .hero-stats{grid-template-columns:repeat(2,1fr)}
  .terminal-wrap{margin:0 -8px}
  .chatbot-panel{width:calc(100vw - 32px);right:16px}
}
</style>
</head>
<body>

<!-- PROGRESS BAR -->
<div id="progressBar"></div>
<!-- BG CANVAS -->
<canvas id="bgCanvas"></canvas>

<!-- ════════════════════════════════════════════════
  TOPBAR
════════════════════════════════════════════════ -->
<div class="topbar">
  <div style="display:flex;align-items:center;gap:16px">
    <span><span class="topbar-pulse"></span>FIREWALL: ACTIVE</span>
    <span style="color:rgba(26,111,255,0.25)">|</span>
    <span class="hidden-sm"><i class="fa-solid fa-network-wired" style="margin-right:5px"></i>PERIMETER: MONITORING</span>
  </div>
  <div id="topStatus" style="font-weight:700;letter-spacing:0.12em">DEPLOY: 0%</div>
</div>

<!-- ════════════════════════════════════════════════
  NAV
════════════════════════════════════════════════ -->
<nav>
  <div style="display:flex;flex-direction:column">
    <a class="logo-oscidec" onclick="navTo('home')" style="cursor:pointer">OSCIDEC</a>
    <span class="logo-tagline">Operaciones · Seguridad · Ciberinteligencia · Desarrollo · Código</span>
  </div>
  <ul class="nav-links">
    <li><a onclick="navTo('home')" class="nav-link active" data-page="home">Inicio</a></li>
    <li><a onclick="navTo('servicios')" class="nav-link" data-page="servicios">Servicios</a></li>
    <li><a onclick="navTo('scanner')" class="nav-link" data-page="scanner">VT Scanner</a></li>
    <li><a onclick="navTo('blog')" class="nav-link" data-page="blog">Blog</a></li>
    <li><a onclick="navTo('amenazas')" class="nav-link" data-page="amenazas">Amenazas</a></li>
    <li><a onclick="navTo('contacto')" class="nav-link" data-page="contacto">Contacto</a></li>
    <li><a onclick="navTo('politica')" class="nav-link" data-page="politica">Política</a></li>
  </ul>
  <button class="nav-cta" onclick="navTo('contacto')"><i class="fa-solid fa-terminal" style="margin-right:6px"></i>Cotizar</button>
</nav>

<!-- ════════════════════════════════════════════════
  TICKER
════════════════════════════════════════════════ -->
<div class="ticker-wrap">
  <div class="ticker-track">
    <span class="ticker-item"><span>●</span>OSCIDEC v3.1 — SISTEMA OPERATIVO</span>
    <span class="ticker-item"><span>⚡</span>OWASP TOP 10 2025 — ACTUALIZADO</span>
    <span class="ticker-item"><span>🛡</span>PENTESTING WEB — DISPONIBLE</span>
    <span class="ticker-item"><span>●</span>VT SCANNER — 70+ MOTORES ACTIVOS</span>
    <span class="ticker-item"><span>⚡</span>WHATSAPP BOT — ONLINE</span>
    <span class="ticker-item"><span>🔒</span>HARDENING LINUX — KIT CORTESÍA</span>
    <span class="ticker-item"><span>●</span>HOSTING VPS — DESDE $3/MES</span>
    <span class="ticker-item"><span>⚡</span>PANAMA OESTE — PTY_WEST_01</span>
    <!-- duplicado para loop -->
    <span class="ticker-item"><span>●</span>OSCIDEC v3.1 — SISTEMA OPERATIVO</span>
    <span class="ticker-item"><span>⚡</span>OWASP TOP 10 2025 — ACTUALIZADO</span>
    <span class="ticker-item"><span>🛡</span>PENTESTING WEB — DISPONIBLE</span>
    <span class="ticker-item"><span>●</span>VT SCANNER — 70+ MOTORES ACTIVOS</span>
    <span class="ticker-item"><span>⚡</span>WHATSAPP BOT — ONLINE</span>
    <span class="ticker-item"><span>🔒</span>HARDENING LINUX — KIT CORTESÍA</span>
    <span class="ticker-item"><span>●</span>HOSTING VPS — DESDE $3/MES</span>
    <span class="ticker-item"><span>⚡</span>PANAMA OESTE — PTY_WEST_01</span>
  </div>
</div>

<!-- ════════════════════════════════════════════════
  PAGE: HOME
════════════════════════════════════════════════ -->
<div id="page-home" class="page active">
  <!-- HERO -->
  <section class="hero">
    <div class="hero-badge">
      <span class="topbar-pulse"></span>
      SECURE OPERATIONS CENTER — INICIADO
    </div>
    <h1 class="hero-title">OSCIDEC</h1>
    <span class="hero-subtitle-brand">Operaciones · Seguridad · Ciberinteligencia · Desarrollo · Código</span>
    <p class="hero-desc">
      Arquitecturas web estables, auditorías de ciberseguridad ofensiva y automatizaciones avanzadas para empresas panameñas y latinoamericanas. Cada despliegue incluye un <strong style="color:var(--blue-neon)">Cyber-Kit de Hardening Linux</strong> de cortesía.
    </p>
    <div class="hero-btns">
      <button class="btn-primary" onclick="navTo('contacto')"><i class="fa-solid fa-bolt" style="margin-right:8px"></i>Iniciar Proyecto</button>
      <button class="btn-outline" onclick="navTo('servicios')"><i class="fa-solid fa-shield-halved" style="margin-right:8px"></i>Ver Servicios</button>
    </div>
    <div class="hero-stats">
      <div class="hero-stat"><span class="hero-stat-val" id="s1">0</span><span class="hero-stat-lbl">Proyectos</span></div>
      <div class="hero-stat"><span class="hero-stat-val" id="s2">0</span><span class="hero-stat-lbl">Clientes</span></div>
      <div class="hero-stat"><span class="hero-stat-val" id="s3">0%</span><span class="hero-stat-lbl">Uptime</span></div>
      <div class="hero-stat"><span class="hero-stat-val" id="s4">0</span><span class="hero-stat-lbl">CVEs Mitigados</span></div>
    </div>
  </section>

  <!-- TERMINAL SECTION -->
  <section class="section-pad" style="background:rgba(10,22,40,0.3)">
    <div class="container">
      <div class="section-header" style="text-align:center;margin-bottom:32px">
        <span class="section-eyebrow">Terminal Interactiva</span>
        <h2 class="section-title">Centro de <span>Comando</span></h2>
      </div>
      <div class="terminal-wrap">
        <div class="terminal-bar">
          <div class="term-dots">
            <span style="background:rgba(239,68,68,0.5);border:1px solid rgba(239,68,68,0.6)"></span>
            <span style="background:rgba(234,179,8,0.5);border:1px solid rgba(234,179,8,0.6)"></span>
            <span style="background:rgba(26,111,255,0.5);border:1px solid rgba(77,159,255,0.6)"></span>
            <span style="margin-left:10px;font-family:'Share Tech Mono',monospace;font-size:10px;color:var(--text-dim)"><i class="fa-solid fa-terminal" style="color:var(--blue-neon);margin-right:5px"></i>oscidec@terminal:~#</span>
          </div>
          <div style="font-size:9px;color:var(--text-muted);font-family:'Share Tech Mono',monospace;letter-spacing:0.1em;display:flex;align-items:center;gap:6px">
            <span style="width:5px;height:5px;border-radius:50%;background:var(--blue-neon);animation:topPulse 2s infinite;display:inline-block"></span>
            OSCIDEC SHELL v3.1
          </div>
        </div>
        <div class="term-body" id="termBody">
          <div class="term-line term-comment"># Bienvenido al Centro de Operaciones OSCIDEC</div>
          <div class="term-line term-comment"># Escribe <span style="color:var(--white)">'help'</span> para ver todos los comandos disponibles</div>
          <div class="term-line" style="margin-top:6px;color:var(--text-muted)">──────────────────────────────────────────────────────────</div>
          <div id="termOut"></div>
          <div class="term-prompt-row" style="margin-top:8px">
            <span class="term-prompt-label">oscidec@shell:~$</span>
            <input type="text" id="termInput" autocomplete="off" spellcheck="false" placeholder="Escribe un comando...">
          </div>
        </div>
      </div>
      <div style="text-align:center;margin-top:12px;font-size:9px;color:var(--text-muted);font-family:'Share Tech Mono',monospace">
        COMANDOS: help · nmap · nikto · curl · whois · subfinder · iam · benchmark · slowhttptest · owasp · status · clear
      </div>
    </div>
  </section>

  <!-- TECNOLOGÍAS -->
  <section class="section-pad">
    <div class="container">
      <div class="section-header">
        <span class="section-eyebrow">Stack Tecnológico</span>
        <h2 class="section-title">Infraestructura <span>Blindada</span></h2>
      </div>
      <div class="grid-4">
        <div class="card" style="border-color:rgba(26,111,255,0.3)">
          <span class="card-icon" style="color:var(--blue-neon)"><i class="fa-solid fa-server"></i></span>
          <div class="card-title">VPS Dedicado</div>
          <div class="card-desc">Servidores CyberPanel + Docker + Nginx en entornos NVMe optimizados</div>
        </div>
        <div class="card">
          <span class="card-icon" style="color:#34d399"><i class="fa-solid fa-shield-halved"></i></span>
          <div class="card-title">OWASP Hardening</div>
          <div class="card-desc">Auditorías siguiendo el OWASP Top 10 2025 con herramientas ofensivas reales</div>
        </div>
        <div class="card">
          <span class="card-icon" style="color:#fbbf24"><i class="fa-brands fa-whatsapp"></i></span>
          <div class="card-title">WhatsApp Bots</div>
          <div class="card-desc">Automatización empresarial con Baileys + Meta Cloud API en Node.js</div>
        </div>
        <div class="card">
          <span class="card-icon" style="color:#a78bfa"><i class="fa-solid fa-robot"></i></span>
          <div class="card-title">Trading Bots</div>
          <div class="card-desc">Freqtrade autónomo conectado a Bybit / Binance con estrategias configuradas</div>
        </div>
      </div>
    </div>
  </section>
</div>

<!-- ════════════════════════════════════════════════
  PAGE: SERVICIOS
════════════════════════════════════════════════ -->
<div id="page-servicios" class="page">
  <section class="section-pad">
    <div class="container">
      <div class="section-header">
        <span class="section-eyebrow">Soluciones Core</span>
        <h2 class="section-title">Estructuras de <span>Código y Seguridad</span></h2>
      </div>
      <div class="grid-3">
        <div class="card" onmouseover="this.style.borderColor='rgba(26,111,255,0.5)'" onmouseout="this.style.borderColor='rgba(26,111,255,0.15)'">
          <span class="card-icon" style="color:var(--blue-neon)"><i class="fa-solid fa-user-secret"></i></span>
          <div class="card-title">Pentesting Web</div>
          <div class="card-desc">Auditorías profundas de aplicaciones web. Identificación y explotación controlada de fallos críticos: SQLi, XSS, SSRF, inyecciones, broken access control y más vectores OWASP Top 10 2025.</div>
        </div>
        <div class="card" onmouseover="this.style.borderColor='rgba(0,200,255,0.4)'" onmouseout="this.style.borderColor='rgba(26,111,255,0.15)'">
          <span class="card-icon" style="color:var(--blue-neon)"><i class="fa-solid fa-bolt"></i></span>
          <div class="card-title">Landing Pages & Web</div>
          <div class="card-desc">Páginas de aterrizaje y sitios corporativos con codificación limpia, defensas estructurales integradas y optimización para conversiones altas desde el primer día.</div>
        </div>
        <div class="card" onmouseover="this.style.borderColor='rgba(96,165,250,0.4)'" onmouseout="this.style.borderColor='rgba(26,111,255,0.15)'">
          <span class="card-icon" style="color:#60a5fa"><i class="fa-brands fa-whatsapp"></i></span>
          <div class="card-title">Bots de WhatsApp</div>
          <div class="card-desc">Automatización de mensajería empresarial con flujos interactivos, respuestas automáticas y pasarelas API sobre Baileys o Meta Cloud API en Node.js.</div>
        </div>
        <div class="card" onmouseover="this.style.borderColor='rgba(167,139,250,0.4)'" onmouseout="this.style.borderColor='rgba(26,111,255,0.15)'">
          <span class="card-icon" style="color:#a78bfa"><i class="fa-solid fa-mobile-screen"></i></span>
          <div class="card-title">Recargas Digitales</div>
          <div class="card-desc">Módulos transaccionales automatizados para venta y control seguro de recargas electrónicas con sistemas de validación y prevención de fraude.</div>
        </div>
        <div class="card" onmouseover="this.style.borderColor='rgba(251,191,36,0.4)'" onmouseout="this.style.borderColor='rgba(26,111,255,0.15)'">
          <span class="card-icon" style="color:#fbbf24"><i class="fa-solid fa-server"></i></span>
          <div class="card-title">Hosting & VPS</div>
          <div class="card-desc">Despliegue y configuración de servidores VPS con CyberPanel, aislamiento estricto de recursos, alta disponibilidad y monitoreo perimetral activo 24/7.</div>
        </div>
        <div class="card" onmouseover="this.style.borderColor='rgba(248,113,113,0.4)'" onmouseout="this.style.borderColor='rgba(26,111,255,0.15)'">
          <span class="card-icon" style="color:#f87171"><i class="fa-solid fa-shield-heart"></i></span>
          <div class="card-title">Monitoreo Perimetral</div>
          <div class="card-desc">Análisis continuo de logs, defensa activa y mantenimiento preventivo para que tus servicios permanezcan en línea y protegidos contra intrusos.</div>
        </div>
      </div>

      <div class="divider"></div>

      <!-- AFILIADOS VPS -->
      <div class="section-header" style="margin-top:0">
        <span class="section-eyebrow">Infraestructura Recomendada</span>
        <h2 class="section-title">Proveedores <span>VPS</span></h2>
      </div>
      <div class="grid-4">
        <a href="https://www.digitalocean.com/?refcode=ea28bb62158a&utm_campaign=Referral_Invite&utm_medium=Referral_Program&utm_source=badge" target="_blank" style="text-decoration:none">
          <div class="card" style="text-align:center" onmouseover="this.style.borderColor='rgba(0,105,255,0.5)'" onmouseout="this.style.borderColor='rgba(26,111,255,0.15)'">
            <span class="card-icon" style="font-size:2rem">🌊</span>
            <div class="card-title">Digital Ocean</div>
            <div class="card-desc">VPS desde $5/mes<br>Droplets SSD · IPv6 · Backups</div>
            <div style="margin-top:12px;font-size:9px;background:rgba(0,105,255,0.15);border:1px solid rgba(0,105,255,0.3);color:#60a5fa;padding:3px 10px;border-radius:99px;display:inline-block;font-family:'Share Tech Mono',monospace">AFILIADO</div>
          </div>
        </a>
        <a href="https://bill.alexhost.com/?affid=1733" target="_blank" style="text-decoration:none">
          <div class="card" style="text-align:center" onmouseover="this.style.borderColor='rgba(8,145,178,0.5)'" onmouseout="this.style.borderColor='rgba(26,111,255,0.15)'">
            <span class="card-icon" style="font-size:2rem">⚡</span>
            <div class="card-title">AlexHost</div>
            <div class="card-desc">VPS desde $3/mes<br>NVMe SSD · Soporte 24/7</div>
            <div style="margin-top:12px;font-size:9px;background:rgba(8,145,178,0.15);border:1px solid rgba(8,145,178,0.3);color:#22d3ee;padding:3px 10px;border-radius:99px;display:inline-block;font-family:'Share Tech Mono',monospace">AFILIADO</div>
          </div>
        </a>
        <a href="https://www.vultr.com" target="_blank" style="text-decoration:none">
          <div class="card" style="text-align:center" onmouseover="this.style.borderColor='rgba(231,76,60,0.4)'" onmouseout="this.style.borderColor='rgba(26,111,255,0.15)'">
            <span class="card-icon" style="font-size:2rem">🔥</span>
            <div class="card-title">Vultr</div>
            <div class="card-desc">VPS desde $2.50/mes<br>32 regiones · Pago por hora</div>
          </div>
        </a>
        <a href="https://www.linode.com" target="_blank" style="text-decoration:none">
          <div class="card" style="text-align:center" onmouseover="this.style.borderColor='rgba(102,126,234,0.4)'" onmouseout="this.style.borderColor='rgba(26,111,255,0.15)'">
            <span class="card-icon" style="font-size:2rem">🛡️</span>
            <div class="card-title">Linode / Akamai</div>
            <div class="card-desc">VPS desde $5/mes<br>DDoS protection · Confiable</div>
          </div>
        </a>
      </div>
    </div>
  </section>
</div>

<!-- ════════════════════════════════════════════════
  PAGE: VT SCANNER
════════════════════════════════════════════════ -->
<div id="page-scanner" class="page">
  <section class="section-pad">
    <div class="container" style="max-width:860px">
      <div class="section-header">
        <span class="section-eyebrow">VirusTotal Intelligence</span>
        <h2 class="section-title">Análisis de <span>URLs e IPs</span></h2>
      </div>
      <div class="scanner-box">
        <div style="display:flex;align-items:center;gap:12px;border-bottom:1px solid var(--border);padding-bottom:16px;margin-bottom:24px">
          <div style="width:44px;height:44px;border-radius:8px;background:rgba(167,139,250,0.1);border:1px solid rgba(167,139,250,0.2);display:flex;align-items:center;justify-content:center;color:#a78bfa;flex-shrink:0;font-size:1.2rem"><i class="fa-solid fa-shield-virus"></i></div>
          <div>
            <div style="font-size:12px;font-weight:700;text-transform:uppercase;letter-spacing:0.1em;color:var(--white);font-family:'Share Tech Mono',monospace">Motor de Escaneo Colaborativo</div>
            <div style="font-size:10px;color:var(--text-dim)">Powered by VirusTotal · +70 antivirus engines · Caché local 48h</div>
          </div>
        </div>
        <label class="form-label"><i class="fa-solid fa-globe" style="margin-right:5px"></i>URL o IP a analizar</label>
        <div style="display:flex;gap:10px;flex-wrap:wrap;margin-bottom:8px">
          <input type="text" id="vtTarget" class="scanner-input" placeholder="Ej: https://google.com  o  8.8.8.8">
          <button id="vtScanBtn" class="scan-btn"><i class="fa-solid fa-bug"></i>Escanear</button>
        </div>
        <p style="font-size:10px;color:var(--text-muted);font-family:'Share Tech Mono',monospace;margin-bottom:20px">
          <i class="fa-solid fa-circle-info" style="margin-right:4px"></i>Cuota: 4/min · Submit+polling automático para URLs nuevas
        </p>
        <div id="vtLoading" style="display:none;text-align:center;padding:28px">
          <i class="fa-solid fa-circle-notch fa-spin" style="font-size:2rem;color:#a78bfa"></i>
          <p id="vtLoadMsg" style="font-size:11px;color:var(--text-dim);margin-top:12px;font-family:'Share Tech Mono',monospace">Consultando VirusTotal...</p>
        </div>
        <div id="vtResult" style="display:none"></div>
      </div>
    </div>
  </section>
</div>

<!-- ════════════════════════════════════════════════
  PAGE: BLOG
════════════════════════════════════════════════ -->
<div id="page-blog" class="page">
  <section class="section-pad">
    <div class="container">
      <div class="section-header">
        <span class="section-eyebrow">Inteligencia e Investigación</span>
        <h2 class="section-title">./Blog <span>OSCIDEC</span></h2>
      </div>
      <div class="grid-3" id="blogGrid">
        <!-- Generado por JS -->
      </div>
    </div>
  </section>
</div>
<!-- ════════════════════════════════════════════════
  PAGE: AMENAZAS
════════════════════════════════════════════════ -->
<div id="page-amenazas" class="page">
  <section class="section-pad">
    <div class="container">
      <div class="section-header">
        <span class="section-eyebrow">Mapa Global</span>
        <h2 class="section-title">Amenazas en <span>Tiempo Real</span></h2>
      </div>
      <div style="background:#020810;border:1px solid var(--border);padding:8px;border-radius:12px;box-shadow:0 0 40px rgba(239,68,68,0.05);position:relative;height:520px">
        <div style="position:absolute;top:16px;left:16px;background:rgba(2,8,16,0.9);border:1px solid rgba(239,68,68,0.3);padding:6px 14px;border-radius:4px;font-size:9px;color:#f87171;z-index:10;display:flex;align-items:center;gap:6px;font-family:'Share Tech Mono',monospace;font-weight:700;letter-spacing:0.08em">
          <span style="width:7px;height:7px;border-radius:50%;background:#ef4444;animation:topPulse 1.5s infinite;display:inline-block"></span>
          LIVE STREAM: GLOBAL ATTACKS
        </div>
        <iframe src="https://threatmap.bitdefender.com/" style="width:100%;height:100%;border:none;border-radius:8px" allowfullscreen></iframe>
      </div>
    </div>
  </section>
</div>

<!-- ════════════════════════════════════════════════
  PAGE: CONTACTO
════════════════════════════════════════════════ -->
<div id="page-contacto" class="page">
  <section class="section-pad">
    <div class="container" style="max-width:860px">
      <div class="section-header">
        <span class="section-eyebrow">Terminal de Entrada</span>
        <h2 class="section-title">Planificación de <span>Proyecto</span></h2>
      </div>
      <div style="background:rgba(6,9,19,0.9);border:1px solid rgba(26,111,255,0.2);border-radius:12px;padding:36px;box-shadow:0 0 40px rgba(26,111,255,0.05)">
        <div style="display:flex;align-items:center;gap:12px;border-bottom:1px solid var(--border);padding-bottom:16px;margin-bottom:24px">
          <div style="width:44px;height:44px;border-radius:8px;background:rgba(26,111,255,0.1);border:1px solid rgba(26,111,255,0.2);display:flex;align-items:center;justify-content:center;color:var(--blue-neon);flex-shrink:0;font-size:1.1rem"><i class="fa-solid fa-layer-group"></i></div>
          <div>
            <div style="font-size:12px;font-weight:700;text-transform:uppercase;letter-spacing:0.1em;color:var(--white);font-family:'Share Tech Mono',monospace">Configurador de Infraestructura OSCIDEC</div>
            <div style="font-size:10px;color:var(--text-dim)">Incluye Cyber-Kit de Hardening Linux de cortesía</div>
          </div>
        </div>
        <form id="contactForm">
          <div class="form-grid">
            <div class="form-group">
              <label class="form-label"><i class="fa-solid fa-user" style="margin-right:5px"></i>Nombre / Empresa</label>
              <input type="text" class="form-input" placeholder="Carlos Mendoza" required>
            </div>
            <div class="form-group">
              <label class="form-label"><i class="fa-solid fa-envelope" style="margin-right:5px"></i>Correo Electrónico</label>
              <input type="email" class="form-input" placeholder="carlos@empresa.com" required>
            </div>
            <div class="form-group">
              <label class="form-label"><i class="fa-brands fa-whatsapp" style="margin-right:5px"></i>WhatsApp</label>
              <input type="tel" class="form-input" placeholder="+507 6000-0000" required>
            </div>
            <div class="form-group">
              <label class="form-label"><i class="fa-solid fa-gears" style="margin-right:5px"></i>Servicio Requerido</label>
              <select class="form-select form-input" required>
                <option value="" disabled selected>— Seleccionar —</option>
                <option>Landing Pages / Web de Alta Conversión</option>
                <option>Automatización / Bots de WhatsApp</option>
                <option>Hosting VPS: Docker + CMS OpenSource</option>
                <option>Configuración CyberPanel / Paneles OS</option>
                <option>Auditoría de Seguridad / Pentesting Web</option>
                <option>Monitoreo Perimetral 24/7</option>
              </select>
            </div>
          </div>
          <div class="form-group" style="margin-top:4px">
            <label class="form-label"><i class="fa-solid fa-message" style="margin-right:5px"></i>Descripción del Proyecto</label>
            <textarea class="form-input form-textarea" placeholder="Cuéntanos sobre tu proyecto, objetivos y presupuesto estimado..."></textarea>
          </div>
          <button type="submit" style="width:100%;background:linear-gradient(135deg,var(--blue-glow),#0040cc);color:white;border:none;padding:14px;border-radius:6px;font-size:11px;font-weight:700;text-transform:uppercase;letter-spacing:0.12em;cursor:pointer;font-family:'Share Tech Mono',monospace;display:flex;align-items:center;justify-content:center;gap:8px;transition:all .2s;box-shadow:0 0 24px rgba(26,111,255,0.3);margin-top:8px" onmouseover="this.style.background='linear-gradient(135deg,var(--blue-neon),var(--blue-glow))'" onmouseout="this.style.background='linear-gradient(135deg,var(--blue-glow),#0040cc)'">
            <i class="fa-solid fa-bolt"></i>Enviar Especificaciones Técnicas
          </button>
        </form>
        <div style="margin-top:18px;text-align:center;font-size:9px;color:var(--text-muted);font-family:'Share Tech Mono',monospace;display:flex;align-items:center;justify-content:center;gap:6px">
          <i class="fa-solid fa-lock" style="color:var(--blue-neon);font-size:8px"></i>Datos cifrados · Anti-spam activado · Política de privacidad OSCIDEC
        </div>
      </div>
    </div>
  </section>
</div>

<!-- ════════════════════════════════════════════════
  PAGE: POLÍTICA ANTI-SPAM
════════════════════════════════════════════════ -->
<div id="page-politica" class="page">
  <section class="section-pad">
    <div class="container">
      <div class="section-header">
        <span class="section-eyebrow">Marco Legal</span>
        <h2 class="section-title">Política <span>Anti-Spam</span> y Privacidad</h2>
      </div>
      <div class="policy-content">
        <div style="text-align:center;margin-bottom:32px;padding:20px;background:rgba(26,111,255,0.05);border:1px solid var(--border);border-radius:8px">
          <div class="logo-oscidec" style="font-size:1.8rem;display:block;margin-bottom:6px">OSCIDEC</div>
          <p style="font-size:11px;color:var(--text-dim);font-family:'Share Tech Mono',monospace;letter-spacing:0.1em">
            OPERACIONES · SEGURIDAD · CIBERINTELIGENCIA · DESARROLLO · CÓDIGO
          </p>
          <p style="font-size:10px;color:var(--text-muted);margin-top:8px;font-family:'Inter',sans-serif">
            Todos los derechos reservados © 2026 OSCIDEC · Panamá Oeste, República de Panamá
          </p>
        </div>

        <div class="policy-h2"><i class="fa-solid fa-circle-info" style="margin-right:8px"></i>¿Qué significa OSCIDEC?</div>
        <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px;margin-bottom:16px">
          <div style="background:rgba(26,111,255,0.08);border:1px solid var(--border);border-radius:6px;padding:14px;text-align:center">
            <div style="font-family:'Orbitron',monospace;font-size:1.3rem;font-weight:900;color:var(--blue-neon)">O</div>
            <div style="font-size:10px;color:var(--silver);margin-top:4px;font-family:'Share Tech Mono',monospace">Operaciones</div>
          </div>
          <div style="background:rgba(26,111,255,0.08);border:1px solid var(--border);border-radius:6px;padding:14px;text-align:center">
            <div style="font-family:'Orbitron',monospace;font-size:1.3rem;font-weight:900;color:var(--blue-neon)">S</div>
            <div style="font-size:10px;color:var(--silver);margin-top:4px;font-family:'Share Tech Mono',monospace">Seguridad</div>
          </div>
          <div style="background:rgba(26,111,255,0.08);border:1px solid var(--border);border-radius:6px;padding:14px;text-align:center">
            <div style="font-family:'Orbitron',monospace;font-size:1.3rem;font-weight:900;color:var(--blue-neon)">C</div>
            <div style="font-size:10px;color:var(--silver);margin-top:4px;font-family:'Share Tech Mono',monospace">Ciberinteligencia</div>
          </div>
          <div style="background:rgba(26,111,255,0.08);border:1px solid var(--border);border-radius:6px;padding:14px;text-align:center">
            <div style="font-family:'Orbitron',monospace;font-size:1.3rem;font-weight:900;color:var(--blue-neon)">I</div>
            <div style="font-size:10px;color:var(--silver);margin-top:4px;font-family:'Share Tech Mono',monospace">Integración</div>
          </div>
          <div style="background:rgba(26,111,255,0.08);border:1px solid var(--border);border-radius:6px;padding:14px;text-align:center">
            <div style="font-family:'Orbitron',monospace;font-size:1.3rem;font-weight:900;color:var(--blue-neon)">D</div>
            <div style="font-size:10px;color:var(--silver);margin-top:4px;font-family:'Share Tech Mono',monospace">Desarrollo</div>
          </div>
          <div style="background:rgba(26,111,255,0.08);border:1px solid var(--border);border-radius:6px;padding:14px;text-align:center">
            <div style="font-family:'Orbitron',monospace;font-size:1.3rem;font-weight:900;color:var(--blue-neon)">E</div>
            <div style="font-size:10px;color:var(--silver);margin-top:4px;font-family:'Share Tech Mono',monospace">Excelencia en Código</div>
          </div>
        </div>
        <p class="policy-p">OSCIDEC es una empresa de tecnología ofensiva y defensiva con sede en Panamá Oeste, República de Panamá. Nos especializamos en operaciones de ciberseguridad, inteligencia digital, desarrollo de software seguro y despliegue de infraestructura blindada para empresas latinoamericanas.</p>

        <div class="policy-h2"><i class="fa-solid fa-ban" style="margin-right:8px"></i>Política Anti-Spam</div>
        <p class="policy-p">OSCIDEC tiene una política de cero tolerancia al spam. Nos comprometemos a proteger la privacidad de nuestros usuarios y a cumplir con las normas internacionales de comunicación electrónica responsable.</p>
        <ul class="policy-ul">
          <li>No enviamos correos electrónicos no solicitados (spam) bajo ninguna circunstancia.</li>
          <li>Todo mensaje comercial enviado desde OSCIDEC contiene un enlace de cancelación de suscripción visible y funcional.</li>
          <li>Los datos de contacto recopilados a través de formularios solo se utilizan para responder a solicitudes legítimas del usuario.</li>
          <li>No vendemos, alquilamos ni compartimos listas de correo electrónico con terceros.</li>
          <li>Cumplimos con la Ley CAN-SPAM (Estados Unidos), el RGPD (Europa) y las normativas vigentes de protección de datos de la República de Panamá.</li>
          <li>Los formularios de contacto incluyen medidas anti-bot (CAPTCHA invisible y validación server-side) para prevenir abusos.</li>
        </ul>

        <div class="policy-h2"><i class="fa-solid fa-shield-halved" style="margin-right:8px"></i>Política de Privacidad</div>
        <p class="policy-p">La información personal que usted comparte con OSCIDEC — incluyendo nombre, correo electrónico y número de teléfono — es tratada con la máxima confidencialidad y únicamente con los siguientes fines:</p>
        <ul class="policy-ul">
          <li>Responder a consultas y cotizaciones enviadas a través de nuestros formularios.</li>
          <li>Enviar comunicaciones relacionadas con servicios contratados o solicitados explícitamente.</li>
          <li>Mantener registros de soporte técnico y auditorías de seguridad activas.</li>
        </ul>
        <p class="policy-p">Sus datos son almacenados en servidores seguros ubicados en la nube con cifrado AES-256 en reposo y TLS 1.3 en tránsito. No retenemos información sensible más allá del período necesario para prestar el servicio.</p>

        <div class="policy-h2"><i class="fa-solid fa-cookie" style="margin-right:8px"></i>Uso de Cookies</div>
        <p class="policy-p">Este sitio puede utilizar cookies técnicas estrictamente necesarias para el funcionamiento correcto de la plataforma (sesión, preferencias de idioma). No utilizamos cookies de rastreo publicitario de terceros ni compartimos datos de navegación con redes publicitarias.</p>

        <div class="policy-h2"><i class="fa-solid fa-gavel" style="margin-right:8px"></i>Derechos del Usuario</div>
        <p class="policy-p">Usted tiene el derecho de solicitar en cualquier momento:</p>
        <ul class="policy-ul">
          <li>Acceso a los datos personales que OSCIDEC conserva sobre usted.</li>
          <li>Rectificación de datos incorrectos o desactualizados.</li>
          <li>Eliminación definitiva de sus datos de nuestros sistemas (derecho al olvido).</li>
          <li>Cancelación de cualquier comunicación comercial.</li>
        </ul>
        <p class="policy-p">Para ejercer estos derechos, contáctenos a: <strong style="color:var(--blue-neon)">rafaelgonzalezm507@gmail.com</strong></p>

        <div class="policy-h2"><i class="fa-solid fa-scale-balanced" style="margin-right:8px"></i>Jurisdicción y Ley Aplicable</div>
        <p class="policy-p">Esta política se rige por las leyes de la República de Panamá. Cualquier disputa derivada del uso de este sitio web o de los servicios de OSCIDEC será resuelta en los tribunales competentes de Panamá Oeste.</p>

        <div style="margin-top:32px;padding:20px;background:rgba(26,111,255,0.06);border:1px solid var(--border);border-radius:8px;text-align:center">
          <p style="font-size:11px;color:var(--text-dim);font-family:'Share Tech Mono',monospace;letter-spacing:0.08em;line-height:1.8">
            © 2026 <strong style="color:var(--white)">OSCIDEC</strong> — Todos los derechos reservados.<br>
            Operaciones · Seguridad · Ciberinteligencia · Integración · Desarrollo · Excelencia en Código<br>
            Panamá Oeste, República de Panamá · <span style="color:var(--blue-neon)">rafaelgonzalezm507@gmail.com</span> · +507 6760-0882
          </p>
        </div>
      </div>
    </div>
  </section>
</div>

<!-- ════════════════════════════════════════════════
  FOOTER (siempre visible)
════════════════════════════════════════════════ -->
<footer>
  <div class="footer-grid">
    <div>
      <div class="logo-oscidec" style="font-size:1.3rem;margin-bottom:6px;display:block">OSCIDEC</div>
      <div style="font-size:9px;color:var(--text-muted);font-family:'Share Tech Mono',monospace;margin-bottom:14px;letter-spacing:0.08em">Operaciones · Seguridad · Ciberinteligencia<br>Integración · Desarrollo · Excelencia en Código</div>
      <p style="font-size:11px;color:var(--text-dim);line-height:1.7;font-family:'Inter',sans-serif;margin-bottom:16px">Soluciones de ciberseguridad ofensiva y desarrollo web seguro para Panamá y Latinoamérica.</p>
      <div style="display:flex;gap:8px;flex-wrap:wrap">
        <a href="https://wa.me/50767600882" target="_blank" class="social-btn" title="WhatsApp"><i class="fa-brands fa-whatsapp"></i></a>
        <a href="https://www.instagram.com/creationesrafael" target="_blank" class="social-btn" title="Instagram"><i class="fa-brands fa-instagram"></i></a>
        <a href="https://www.facebook.com/share/1D1T5HQpX5/" target="_blank" class="social-btn" title="Facebook"><i class="fa-brands fa-facebook-f"></i></a>
        <a href="https://x.com/RafaelGonzlez16" target="_blank" class="social-btn" title="X/Twitter"><i class="fa-brands fa-x-twitter"></i></a>
        <a href="https://t.me/+vBi-yj57QGllOTRh" target="_blank" class="social-btn" title="Telegram"><i class="fa-brands fa-telegram"></i></a>
        <a href="https://discord.gg/uqB4p72VF" target="_blank" class="social-btn" title="Discord"><i class="fa-brands fa-discord"></i></a>
        <a href="https://www.youtube.com/@rafaelgonzalez658" target="_blank" class="social-btn" title="YouTube"><i class="fa-brands fa-youtube"></i></a>
      </div>
    </div>
    <div>
      <div class="footer-col-title">Navegación</div>
      <button class="footer-link" onclick="navTo('home')">./Inicio</button>
      <button class="footer-link" onclick="navTo('servicios')">./Servicios</button>
      <button class="footer-link" onclick="navTo('scanner')">./VT Scanner</button>
      <button class="footer-link" onclick="navTo('blog')">./Blog</button>
      <button class="footer-link" onclick="navTo('amenazas')">./Mapa Amenazas</button>
      <button class="footer-link" onclick="navTo('contacto')">./Contacto</button>
    </div>
    <div>
      <div class="footer-col-title">Legal</div>
      <button class="footer-link" onclick="navTo('politica')">./Política Anti-Spam</button>
      <button class="footer-link" onclick="navTo('politica')">./Privacidad</button>
      <button class="footer-link" onclick="navTo('politica')">./Términos de Uso</button>
      <button class="footer-link" onclick="navTo('politica')">./Cookies</button>
    </div>
    <div>
      <div class="footer-col-title">Contacto</div>
      <div style="font-size:11px;color:var(--text-dim);font-family:'Inter',sans-serif;line-height:2">
        <div><i class="fa-solid fa-envelope" style="color:var(--blue-neon);margin-right:8px;font-size:10px"></i>rafaelgonzalezm507@gmail.com</div>
        <div><i class="fa-solid fa-phone" style="color:var(--blue-neon);margin-right:8px;font-size:10px"></i>+507 6760-0882</div>
        <div><i class="fa-solid fa-location-dot" style="color:var(--blue-neon);margin-right:8px;font-size:10px"></i>Panamá Oeste, Panamá</div>
        <div><i class="fa-solid fa-clock" style="color:var(--blue-neon);margin-right:8px;font-size:10px"></i>Lun–Sáb 8:00–20:00 EST</div>
      </div>
    </div>
  </div>
  <div class="footer-bottom">
    <div>© 2026 OSCIDEC — Todos los derechos reservados.</div>
    <div style="display:flex;gap:20px">
      <span style="color:rgba(26,111,255,0.4)">SISTEMA: OPERATIVO</span>
      <span>NODE: PTY_WEST_01</span>
    </div>
  </div>
</footer>

<!-- ════════════════════════════════════════════════
  CHATBOT FAB + PANEL
════════════════════════════════════════════════ -->
<button class="chatbot-fab" id="chatFab" title="Chatear con OSCIDEC">
  <i class="fa-brands fa-whatsapp"></i>
  <div class="fab-badge">1</div>
</button>

<div class="chatbot-panel" id="chatPanel">
  <div class="chat-header">
    <div class="chat-avatar"><i class="fa-solid fa-robot"></i></div>
    <div class="chat-header-info">
      <h4>OSCIDEC Assistant</h4>
      <span>● En línea · Responde en minutos</span>
    </div>
    <button class="chat-close-btn" id="chatClose"><i class="fa-solid fa-xmark"></i></button>
  </div>
  <div class="chat-messages" id="chatMsgs">
    <div class="chat-bubble bot">
      👋 ¡Hola! Soy el asistente de <strong>OSCIDEC</strong>. ¿En qué puedo ayudarte hoy?
    </div>
    <div class="chat-bubble bot">
      Puedo orientarte sobre nuestros servicios o conectarte directamente con Rafael en WhatsApp para una cotización personalizada.
    </div>
  </div>
  <div class="chat-quick-btns">
    <button class="chat-quick-btn" onclick="chatQuick('pentesting')">🔒 Pentesting</button>
    <button class="chat-quick-btn" onclick="chatQuick('web')">🌐 Web/Landing</button>
    <button class="chat-quick-btn" onclick="chatQuick('vps')">🖥 VPS/Hosting</button>
    <button class="chat-quick-btn" onclick="chatQuick('whatsapp')">💬 Bot WhatsApp</button>
    <button class="chat-quick-btn" onclick="chatQuick('precio')">💲 Precios</button>
    <button class="chat-quick-btn" onclick="chatWA()">📲 Ir a WhatsApp</button>
  </div>
  <div class="chat-input-row">
    <input type="text" class="chat-input" id="chatInput" placeholder="Escribe tu mensaje...">
    <button class="chat-send" id="chatSend"><i class="fa-solid fa-paper-plane"></i></button>
  </div>
</div>

<!-- ════════════════════════════════════════════════
  BLOG MODAL
════════════════════════════════════════════════ -->
<div class="modal-overlay" id="blogModal">
  <div class="modal-box">
    <button class="modal-close" onclick="closeBlogModal()"><i class="fa-solid fa-xmark"></i></button>
    <div id="blogModalContent"></div>
  </div>
</div>

<!-- ════════════════════════════════════════════════
  SCRIPTS
════════════════════════════════════════════════ -->
<script>
// ═══════════════════════════════════════
// CANVAS BG — NETWORK NODES
// ═══════════════════════════════════════
(function(){
  const c=document.getElementById('bgCanvas'),ctx=c.getContext('2d');
  let W,H,nodes,pkts;
  function resize(){W=c.width=innerWidth;H=c.height=innerHeight;init()}
  function init(){
    const n=Math.floor(W*H/20000);
    nodes=Array.from({length:n},()=>({x:Math.random()*W,y:Math.random()*H,vx:(Math.random()-.5)*.3,vy:(Math.random()-.5)*.3,r:Math.random()*1.5+.5,p:Math.random()*Math.PI*2,hub:Math.random()<.12}));
    pkts=Array.from({length:6},()=>mkPkt());
  }
  function mkPkt(){
    if(!nodes||nodes.length<2)return null;
    const f=nodes[Math.floor(Math.random()*nodes.length)],t=nodes[Math.floor(Math.random()*nodes.length)];
    return{f,t,prog:Math.random(),spd:.004+Math.random()*.005};
  }
  let fr=0;
  function draw(){
    fr++;ctx.clearRect(0,0,W,H);
    // grid
    ctx.strokeStyle='rgba(26,111,255,0.025)';ctx.lineWidth=.5;
    for(let x=0;x<W;x+=80){ctx.beginPath();ctx.moveTo(x,0);ctx.lineTo(x,H);ctx.stroke()}
    for(let y=0;y<H;y+=80){ctx.beginPath();ctx.moveTo(0,y);ctx.lineTo(W,y);ctx.stroke()}
    // connections
    for(let i=0;i<nodes.length;i++)for(let j=i+1;j<nodes.length;j++){
      const dx=nodes[i].x-nodes[j].x,dy=nodes[i].y-nodes[j].y,d=Math.sqrt(dx*dx+dy*dy);
      const mx=(nodes[i].hub||nodes[j].hub)?220:130;
      if(d<mx){ctx.strokeStyle=`rgba(26,111,255,${(1-d/mx)*.15})`;ctx.lineWidth=.5;ctx.beginPath();ctx.moveTo(nodes[i].x,nodes[i].y);ctx.lineTo(nodes[j].x,nodes[j].y);ctx.stroke()}
    }
    // packets
    pkts.forEach((p,idx)=>{
      if(!p)return;p.prog+=p.spd;
      if(p.prog>=1){pkts[idx]=mkPkt();return}
      const x=p.f.x+(p.t.x-p.f.x)*p.prog,y=p.f.y+(p.t.y-p.f.y)*p.prog;
      const tx=p.f.x+(p.t.x-p.f.x)*Math.max(0,p.prog-.08),ty=p.f.y+(p.t.y-p.f.y)*Math.max(0,p.prog-.08);
      const g=ctx.createLinearGradient(tx,ty,x,y);g.addColorStop(0,'rgba(26,111,255,0)');g.addColorStop(1,'rgba(77,159,255,0.6)');
      ctx.strokeStyle=g;ctx.lineWidth=1.2;ctx.beginPath();ctx.moveTo(tx,ty);ctx.lineTo(x,y);ctx.stroke();
      ctx.beginPath();ctx.arc(x,y,2.5,0,Math.PI*2);ctx.fillStyle='#4d9fff';ctx.shadowColor='#1a6fff';ctx.shadowBlur=8;ctx.fill();ctx.shadowBlur=0;
    });
    // nodes
    nodes.forEach(n=>{
      n.x+=n.vx;n.y+=n.vy;if(n.x<0||n.x>W)n.vx*=-1;if(n.y<0||n.y>H)n.vy*=-1;n.p+=.02;
      const a=n.hub?.7+Math.sin(n.p)*.3:.35+Math.sin(n.p)*.15;
      if(n.hub){const ag=ctx.createRadialGradient(n.x,n.y,0,n.x,n.y,16);ag.addColorStop(0,'rgba(26,111,255,0.1)');ag.addColorStop(1,'rgba(26,111,255,0)');ctx.beginPath();ctx.arc(n.x,n.y,16,0,Math.PI*2);ctx.fillStyle=ag;ctx.fill()}
      ctx.beginPath();ctx.arc(n.x,n.y,n.hub?n.r*2.5:n.r,0,Math.PI*2);ctx.fillStyle=n.hub?`rgba(77,159,255,${a})`:`rgba(26,111,255,${a})`;if(n.hub){ctx.shadowColor='#1a6fff';ctx.shadowBlur=10}ctx.fill();ctx.shadowBlur=0;
    });
    // scan line
    if(fr%500<250){const sy=(fr%500/250)*H;const sg=ctx.createLinearGradient(0,sy-60,0,sy+2);sg.addColorStop(0,'rgba(26,111,255,0)');sg.addColorStop(1,'rgba(26,111,255,0.02)');ctx.fillStyle=sg;ctx.fillRect(0,sy-60,W,62)}
    requestAnimationFrame(draw);
  }
  window.addEventListener('resize',resize);resize();draw();
})();

// ═══════════════════════════════════════
// SCROLL + PROGRESS
// ═══════════════════════════════════════
window.addEventListener('scroll',()=>{
  const st=scrollY,mx=document.documentElement.scrollHeight-innerHeight;
  const pct=mx>0?Math.round(st/mx*100):0;
  document.getElementById('progressBar').style.width=pct+'%';
  document.getElementById('topStatus').textContent='DEPLOY: '+pct+'%';
});

// ═══════════════════════════════════════
// SPA NAVIGATION
// ═══════════════════════════════════════
function navTo(page){
  document.querySelectorAll('.page').forEach(p=>p.classList.remove('active'));
  document.querySelectorAll('.nav-link').forEach(a=>a.classList.remove('active'));
  const target=document.getElementById('page-'+page);
  if(target)target.classList.add('active');
  const link=document.querySelector(`[data-page="${page}"]`);
  if(link)link.classList.add('active');
  window.scrollTo({top:0,behavior:'smooth'});
}

// ═══════════════════════════════════════
// STATS COUNTER
// ═══════════════════════════════════════
function animateCount(id,target,suffix=''){
  const el=document.getElementById(id);
  if(!el)return;
  let cur=0,inc=target/60;
  const t=()=>{cur+=inc;if(cur<target){el.textContent=Math.floor(cur)+suffix;setTimeout(t,16)}else el.textContent=target+suffix};
  t();
}
setTimeout(()=>{animateCount('s1',48);animateCount('s2',32);animateCount('s3',99,'%');animateCount('s4',140)},400);

// ═══════════════════════════════════════
// TERMINAL COMMANDS
// ═══════════════════════════════════════
const termBody=document.getElementById('termBody');
const termOut=document.getElementById('termOut');
const termInput=document.getElementById('termInput');

const COMMANDS={
  help:`<span style="color:var(--blue-neon)">Comandos disponibles en OSCIDEC Shell v3.1</span>
  <span style="color:var(--white)">nmap</span>         — Simulación de reconocimiento de puertos TCP/UDP
  <span style="color:var(--white)">nikto</span>        — Escáner de vulnerabilidades web (simulado)
  <span style="color:var(--white)">curl</span>         — Petición HTTP a objetivo simulado
  <span style="color:var(--white)">whois</span>        — Consulta WHOIS de dominio
  <span style="color:var(--white)">subfinder</span>    — Enumeración de subdominios
  <span style="color:var(--white)">iam</span>          — Auditoría de control de accesos (IAM)
  <span style="color:var(--white)">benchmark</span>    — Test de rendimiento de servidor
  <span style="color:var(--white)">slowhttptest</span> — Test de ataque Slowloris (DoS simulado)
  <span style="color:var(--white)">owasp</span>        — OWASP Top 10 2025 — resumen rápido
  <span style="color:var(--white)">status</span>       — Estado del sistema OSCIDEC
  <span style="color:var(--white)">about</span>        — Información sobre OSCIDEC
  <span style="color:var(--white)">clear</span>        — Limpiar terminal`,

  nmap(){
    const steps=[
      {t:'[INFO] Iniciando Nmap 7.94 en red perimetral local...',c:'term-info'},
      {t:'[SCAN] Escaneando puertos TCP 1-1024 en 192.168.1.0/24...',c:'term-out'},
      {t:'=> Port 22/tcp   [OPEN]   SSH (OpenSSH 9.3)',c:'term-success'},
      {t:'=> Port 80/tcp   [OPEN]   HTTP  → Nginx 1.25.2',c:'term-success'},
      {t:'=> Port 443/tcp  [OPEN]   HTTPS → TLS 1.3 · Cert válido',c:'term-success'},
      {t:'=> Port 3306/tcp [CLOSED] MySQL → Acceso denegado externamente ✓',c:'term-warn'},
      {t:'=> Port 5000/tcp [OPEN]   Flask/Python → Ruta local 127.0.0.1',c:'term-warn'},
      {t:'[DONE] Scan completado: 0 vulnerabilidades críticas detectadas.',c:'term-success'},
      {t:'[TIP]  Recomendación: cerrar puerto 5000 en firewall UFW externo.',c:'term-info'},
    ];
    return steps;
  },

  nikto(){
    return[
      {t:'[INFO] Nikto v2.1.6 — Escáner de vulnerabilidades web',c:'term-info'},
      {t:'[SCAN] Target: https://oscidec.com | Puerto: 443',c:'term-out'},
      {t:'=> [OK] X-Frame-Options: SAMEORIGIN',c:'term-success'},
      {t:'=> [OK] X-Content-Type-Options: nosniff',c:'term-success'},
      {t:'=> [OK] Content-Security-Policy: present',c:'term-success'},
      {t:'=> [WARN] Server header expuesto: nginx/1.25.2',c:'term-warn'},
      {t:'=> [WARN] Directorio /.git/ no accesible pero existe',c:'term-warn'},
      {t:'=> [OK] No se detectaron inyecciones SQL en formularios',c:'term-success'},
      {t:'=> [OK] HTTPS correctamente configurado (HSTS activo)',c:'term-success'},
      {t:'[DONE] 9 pruebas ejecutadas. 2 advertencias de bajo riesgo.',c:'term-info'},
    ];
  },

  curl(){
    return[
      {t:'[INFO] curl -I https://oscidec.com',c:'term-info'},
      {t:'HTTP/2 200',c:'term-success'},
      {t:'server: nginx',c:'term-out'},
      {t:'content-type: text/html; charset=utf-8',c:'term-out'},
      {t:'strict-transport-security: max-age=31536000; includeSubDomains',c:'term-out'},
      {t:'x-frame-options: SAMEORIGIN',c:'term-out'},
      {t:'x-content-type-options: nosniff',c:'term-out'},
      {t:'cache-control: no-store, must-revalidate',c:'term-out'},
      {t:'[OK] Cabeceras de seguridad presentes y configuradas correctamente.',c:'term-success'},
    ];
  },

  whois(){
    return[
      {t:'[INFO] WHOIS lookup: oscidec.com',c:'term-info'},
      {t:'Domain Name: OSCIDEC.COM',c:'term-out'},
      {t:'Registry Domain ID: 2847631200_DOMAIN_COM-VRSN',c:'term-out'},
      {t:'Registrar: Namecheap, Inc.',c:'term-out'},
      {t:'Updated Date: 2025-06-01T00:00:00Z',c:'term-out'},
      {t:'Creation Date: 2024-10-15T00:00:00Z',c:'term-out'},
      {t:'Registry Expiry Date: 2027-10-15T00:00:00Z',c:'term-out'},
      {t:'Registrant Country: PA',c:'term-out'},
      {t:'Name Server: ns1.cloudflare.com',c:'term-out'},
      {t:'Name Server: ns2.cloudflare.com',c:'term-out'},
      {t:'[OK] Dominio activo. DNS en Cloudflare con protección DDoS.',c:'term-success'},
    ];
  },

  subfinder(){
    return[
      {t:'[INFO] Subfinder v2.6 — Enumeración de subdominios: oscidec.com',c:'term-info'},
      {t:'[ENUM] Fuentes: CertDB, Shodan, VirusTotal, HackerTarget...',c:'term-out'},
      {t:'=> www.oscidec.com',c:'term-success'},
      {t:'=> api.oscidec.com',c:'term-success'},
      {t:'=> mail.oscidec.com',c:'term-success'},
      {t:'=> dev.oscidec.com',c:'term-warn'},
      {t:'=> panel.oscidec.com',c:'term-warn'},
      {t:'[WARN] dev.oscidec.com y panel.oscidec.com deben estar protegidos con autenticación.',c:'term-warn'},
      {t:'[DONE] 5 subdominios encontrados. 2 requieren revisión.',c:'term-info'},
    ];
  },

  iam(){
    return[
      {t:'[INFO] Auditoría IAM — Identity and Access Management',c:'term-info'},
      {t:'[CHECK] Verificando políticas de control de acceso...',c:'term-out'},
      {t:'=> Rol: admin    → Permisos: FULL_ACCESS   → [REVISAR] Principio de mínimo privilegio',c:'term-warn'},
      {t:'=> Rol: dev      → Permisos: READ/WRITE    → [OK] Alcance limitado',c:'term-success'},
      {t:'=> Rol: monitor  → Permisos: READ_ONLY     → [OK] Correcto',c:'term-success'},
      {t:'=> Rol: api_user → Permisos: API_SCOPED    → [OK] Token con expiración',c:'term-success'},
      {t:'[WARN] Cuenta admin sin MFA habilitado. Activar autenticación 2FA inmediatamente.',c:'term-warn'},
      {t:'[DONE] Auditoría IAM completada. 2 acciones correctivas recomendadas.',c:'term-info'},
    ];
  },

  benchmark(){
    return[
      {t:'[INFO] Benchmark de rendimiento del servidor VPS...',c:'term-info'},
      {t:'[CPU]  Test: 4 cores · Puntuación: 4,820 ops/sec',c:'term-out'},
      {t:'[RAM]  Disponible: 3.8GB / 8GB · Latencia: 0.4ms',c:'term-out'},
      {t:'[DISK] Velocidad lectura NVMe: 2,800 MB/s · Escritura: 1,900 MB/s',c:'term-out'},
      {t:'[NET]  Ancho de banda: 1 Gbps · Latencia RTT: 18ms',c:'term-out'},
      {t:'[WEB]  Nginx: 12,400 req/s · Tiempo de respuesta: 8ms promedio',c:'term-success'},
      {t:'[DONE] Servidor en excelente estado. Rendimiento por encima del percentil 90.',c:'term-success'},
    ];
  },

  slowhttptest(){
    return[
      {t:'[INFO] SlowHTTPTest v1.8.2 — Test de resistencia a Slowloris DoS',c:'term-info'},
      {t:'[WARN] Modo: SIMULACIÓN DEFENSIVA (solo lectura)',c:'term-warn'},
      {t:'[TEST] Enviando conexiones lentas al servidor objetivo...',c:'term-out'},
      {t:'=> 50 conexiones establecidas (velocidad: 1 byte/s)',c:'term-out'},
      {t:'=> Servidor responde: HTTP/2 503 Service Unavailable [TIMEOUT 30s]',c:'term-warn'},
      {t:'=> Nginx: limit_conn activo → Rechazando exceso de conexiones',c:'term-success'},
      {t:'=> UFW: Rate limiting activo → IP bloqueada tras 10 intentos/min',c:'term-success'},
      {t:'[OK] Servidor resistió el ataque Slowloris gracias a configuración hardened.',c:'term-success'},
      {t:'[TIP] Considerar Fail2Ban + Cloudflare para protección adicional.',c:'term-info'},
    ];
  },

  owasp:`<span style="color:var(--blue-neon)">OWASP Top 10 2025 — Resumen Rápido</span>
  <span style="color:#f87171">A01</span> Control de Acceso Defectuoso (Broken Access Control)
  <span style="color:#f87171">A02</span> Configuración de Seguridad Incorrecta
  <span style="color:#fbbf24">A03</span> Fallos en Cadena de Suministro de Software (NUEVO)
  <span style="color:#fbbf24">A04</span> Fallos Criptográficos
  <span style="color:#fbbf24">A05</span> Inyección (SQL, NoSQL, OS, XPath)
  <span style="color:var(--blue-bright)">A06</span> Diseño Inseguro
  <span style="color:var(--blue-bright)">A07</span> Fallos de Autenticación
  <span style="color:var(--blue-bright)">A08</span> Fallos en Integridad de Software y Datos
  <span style="color:#34d399">A09</span> Fallos en Registros y Alertas de Seguridad
  <span style="color:#34d399">A10</span> Manejo Incorrecto de Condiciones Excepcionales (NUEVO)
  <span style="color:var(--text-dim)">Ref: owasp.org/Top10 | PDF: OSCIDEC Blog</span>`,

  status:`<span style="color:var(--blue-neon)">Estado del Sistema OSCIDEC v3.1</span>
  [Host]     VPS Principal    → <span class="term-success">ONLINE</span> (Contabo · EU)
  [Web]      Nginx 1.25.2     → <span class="term-success">ACTIVO</span>
  [Firewall] UFW + iptables   → <span class="term-success">STABLE</span>
  [Sandbox]  Docker Engine    → <span class="term-success">ONLINE</span>
  [Bot WA]   Baileys v6       → <span class="term-success">CONECTADO</span>
  [DB]       SQLite Caché     → <span class="term-success">OPERATIVO</span>
  [SSL]      Let's Encrypt    → <span class="term-success">VÁLIDO (exp: 2026-09)</span>
  [Monitor]  Uptime: 99.8%   → <span class="term-success">NOMINAL</span>`,

  about:`<span style="color:var(--blue-neon)">OSCIDEC — Operaciones · Seguridad · Ciberinteligencia · Integración · Desarrollo · Excelencia en Código</span>
  Empresa panameña de ciberseguridad ofensiva y desarrollo seguro.
  Sede: Panamá Oeste, República de Panamá.
  Contacto: rafaelgonzalezm507@gmail.com | +507 6760-0882
  WhatsApp: wa.me/50767600882`,
};

function runCmd(raw){
  const cmd=raw.trim().toLowerCase();
  if(!cmd)return;
  printLine(`<span class="term-cmd">oscidec@shell:~$ ${escH(raw)}</span>`);
  if(cmd==='clear'){termOut.innerHTML='';return}
  const def=COMMANDS[cmd];
  if(typeof def==='string'){printLine('<span class="term-out">'+def+'</span>');return}
  if(typeof def==='function'){
    termInput.disabled=true;
    const steps=def();
    steps.forEach((s,i)=>setTimeout(()=>{printLine(`<span class="${s.c}">${s.t}</span>`);if(i===steps.length-1)termInput.disabled=false},(i+1)*420));
    return;
  }
  printLine(`<span class="term-error">bash: comando no encontrado: ${escH(cmd)}. Escribe <span onclick="runCmd('help')" style="color:white;cursor:pointer;text-decoration:underline">help</span> para ver los disponibles.</span>`);
}

function printLine(html){
  const d=document.createElement('div');d.className='term-line';d.innerHTML=html;
  termOut.appendChild(d);
  termBody.scrollTo({top:termBody.scrollHeight,behavior:'smooth'});
}
function escH(s){return s.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;')}

termInput.addEventListener('keydown',e=>{
  if(e.key==='Enter'){runCmd(termInput.value);termInput.value=''}
});

// ═══════════════════════════════════════
// CHATBOT
// ═══════════════════════════════════════
const chatFab=document.getElementById('chatFab');
const chatPanel=document.getElementById('chatPanel');
const chatClose=document.getElementById('chatClose');
const chatMsgs=document.getElementById('chatMsgs');
const chatInput=document.getElementById('chatInput');
const chatSend=document.getElementById('chatSend');

chatFab.addEventListener('click',()=>{
  chatPanel.classList.toggle('open');
  chatFab.querySelector('.fab-badge').style.display='none';
});
chatClose.addEventListener('click',()=>chatPanel.classList.remove('open'));

const BOT_ANSWERS={
  pentesting:'🔒 El servicio de Pentesting Web incluye auditoría completa bajo el estándar OWASP Top 10 2025, informes ejecutivos y técnicos, y sesión de remediación. Contáctame en WhatsApp para cotización personalizada.',
  web:'🌐 Desarrollamos landing pages de alta conversión y sitios corporativos con código limpio, defensas integradas y optimización SEO. Desde $150. ¿Te envío ejemplos por WhatsApp?',
  vps:'🖥️ Configuramos VPS con CyberPanel, Docker y Nginx desde $80 (instalación única). Incluye Hardening Kit Linux de cortesía. Hosting desde $5/mes con DigitalOcean (mi afiliado).',
  whatsapp:'💬 Automatizo flujos de WhatsApp empresarial con Baileys y Meta Cloud API. Respuestas automáticas, catálogos, agendas, pagos. Desde $120. ¿Qué necesitas automatizar?',
  precio:'💲 Precios de referencia:\n• Pentesting: desde $200\n• Landing Page: desde $150\n• Bot WhatsApp: desde $120\n• Config VPS: desde $80\n• Monitoreo mensual: desde $50\nEscríbeme para cotización exacta.'
};

function chatQuick(key){
  addMsg(key.charAt(0).toUpperCase()+key.slice(1),'user');
  setTimeout(()=>addMsg(BOT_ANSWERS[key]||'Redirigiendo a WhatsApp...','bot'),500);
  setTimeout(()=>addMsg('¿Quieres que Rafael te contacte directamente? <button class="chat-quick-btn" onclick="chatWA()" style="margin-top:6px">📲 Abrir WhatsApp</button>','bot'),1500);
}

function chatWA(){
  const msg=encodeURIComponent('Hola OSCIDEC, vi tu sitio web y me interesa obtener información sobre sus servicios.');
  window.open('https://wa.me/50767600882?text='+msg,'_blank');
}

function addMsg(text,role){
  const b=document.createElement('div');b.className='chat-bubble '+role;b.innerHTML=text.replace(/\n/g,'<br>');
  chatMsgs.appendChild(b);chatMsgs.scrollTo({top:chatMsgs.scrollHeight,behavior:'smooth'});
}

chatSend.addEventListener('click',sendChatMsg);
chatInput.addEventListener('keydown',e=>{if(e.key==='Enter')sendChatMsg()});

function sendChatMsg(){
  const v=chatInput.value.trim();if(!v)return;
  addMsg(v,'user');chatInput.value='';
  setTimeout(()=>{
    const kw=v.toLowerCase();
    if(kw.includes('pent')||kw.includes('hack')||kw.includes('segur'))chatQuick('pentesting');
    else if(kw.includes('web')||kw.includes('page')||kw.includes('landing'))chatQuick('web');
    else if(kw.includes('vps')||kw.includes('server')||kw.includes('host'))chatQuick('vps');
    else if(kw.includes('whatsapp')||kw.includes('bot'))chatQuick('whatsapp');
    else if(kw.includes('prec')||kw.includes('cost')||kw.includes('cot'))chatQuick('precio');
    else{
      addMsg('¿No tengo esa respuesta directamente, pero Rafael puede ayudarte! 🚀','bot');
      setTimeout(()=>addMsg('<button class="chat-quick-btn" onclick="chatWA()" style="margin-top:4px">📲 Contactar por WhatsApp</button>','bot'),400);
    }
  },600);
}

// ═══════════════════════════════════════
// VT SCANNER
// ═══════════════════════════════════════
const vtScan=document.getElementById('vtScanBtn');
const vtTgt=document.getElementById('vtTarget');
const vtLoad=document.getElementById('vtLoading');
const vtLoadMsg=document.getElementById('vtLoadMsg');
const vtRes=document.getElementById('vtResult');

function esc(s){const d=document.createElement('div');d.textContent=s;return d.innerHTML}

vtScan&&vtScan.addEventListener('click',async()=>{
  const t=vtTgt.value.trim();
  if(!t){showVTResult({error:'Ingresa una URL o IP válida.'});return}
  vtLoad.style.display='block';vtRes.style.display='none';vtScan.disabled=true;
  vtScan.innerHTML='<i class="fa-solid fa-circle-notch fa-spin"></i> Escaneando...';
  const msgs=['Consultando VirusTotal...','Verificando caché local...','Analizando con +70 engines...','Submit+polling en curso...'];
  let mi=0;const mi2=setInterval(()=>{vtLoadMsg.textContent=msgs[++mi%msgs.length]},3000);
  try{
    const r=await fetch('/analizar?target='+encodeURIComponent(t));
    if(!r.ok){const e=await r.json().catch(()=>({}));throw new Error(e.error||'HTTP '+r.status)}
    const data=await r.json();showVTResult(data);
  }catch(e){showVTResult({error:e.message||'No se pudo conectar con el servidor Flask.'})}
  finally{clearInterval(mi2);vtLoad.style.display='none';vtScan.disabled=false;vtScan.innerHTML='<i class="fa-solid fa-bug"></i> Escanear'}
});
vtTgt&&vtTgt.addEventListener('keypress',e=>{if(e.key==='Enter')vtScan.click()});

function showVTResult(d){
  vtRes.style.display='block';
  if(d.error){vtRes.innerHTML=`<div style="background:rgba(239,68,68,0.08);border:1px solid rgba(239,68,68,0.35);border-radius:8px;padding:16px;text-align:center;font-family:var(--share)"><p style="color:#f87171;font-size:12px">❌ ${esc(d.error)}</p></div>`;return}
  if(d.status==='submitted'){vtRes.innerHTML=`<div style="background:rgba(59,130,246,0.08);border:1px solid rgba(59,130,246,0.35);border-radius:8px;padding:16px;text-align:center"><p style="color:#60a5fa;font-size:12px;font-weight:700">⏳ ${esc(d.message)}</p><p style="color:#93c5fd;font-size:11px;margin-top:8px">${esc(d.note||'')}</p></div>`;return}
  const m=d.malicious||0,sus=d.suspicious||0,h=d.harmless||0,u=d.undetected||0;
  const danger=m>0,warn=sus>0&&!danger;
  const label=danger?'🚨 PELIGROSO':warn?'⚠️ SOSPECHOSO':'✅ SEGURO';
  const sc=danger?'#ef4444':warn?'#eab308':'#10b981';
  const sb=danger?'rgba(239,68,68,0.1)':warn?'rgba(234,179,8,0.1)':'rgba(16,185,129,0.06)';
  const sbr=danger?'rgba(239,68,68,0.35)':warn?'rgba(234,179,8,0.35)':'rgba(16,185,129,0.2)';
  const cache=d.from_cache?'<span style="background:#0f172a;border:1px solid #1e293b;color:#475569;font-size:9px;padding:2px 8px;border-radius:99px;font-family:monospace">📦 CACHÉ 48h</span>':'<span style="background:#0f172a;border:1px solid #1e293b;color:#475569;font-size:9px;padding:2px 8px;border-radius:99px;font-family:monospace">🌐 API LIVE</span>';
  vtRes.innerHTML=`<div style="display:flex;flex-direction:column;gap:10px">
    <div style="background:rgba(0,0,0,0.4);border-radius:8px;padding:12px;display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:8px">
      <div><div style="font-size:9px;color:#475569;text-transform:uppercase;letter-spacing:0.1em;margin-bottom:4px">🎯 Objetivo</div><div style="color:#22d3ee;font-family:monospace;font-size:12px;word-break:break-all">${esc(d.target)}</div></div>${cache}
    </div>
    <div style="display:grid;grid-template-columns:repeat(4,1fr);gap:8px">
      <div style="text-align:center;padding:12px 8px;background:rgba(239,68,68,0.08);border:1px solid rgba(239,68,68,0.2);border-radius:8px"><div style="font-size:1.5rem;font-weight:700;color:#ef4444;font-family:monospace">${m}</div><div style="font-size:9px;color:#f87171;text-transform:uppercase;margin-top:3px">Maliciosos</div></div>
      <div style="text-align:center;padding:12px 8px;background:rgba(234,179,8,0.08);border:1px solid rgba(234,179,8,0.2);border-radius:8px"><div style="font-size:1.5rem;font-weight:700;color:#eab308;font-family:monospace">${sus}</div><div style="font-size:9px;color:#facc15;text-transform:uppercase;margin-top:3px">Sospechosos</div></div>
      <div style="text-align:center;padding:12px 8px;background:rgba(16,185,129,0.06);border:1px solid rgba(16,185,129,0.15);border-radius:8px"><div style="font-size:1.5rem;font-weight:700;color:#10b981;font-family:monospace">${h}</div><div style="font-size:9px;color:#34d399;text-transform:uppercase;margin-top:3px">Seguros</div></div>
      <div style="text-align:center;padding:12px 8px;background:rgba(100,116,139,0.08);border:1px solid rgba(100,116,139,0.15);border-radius:8px"><div style="font-size:1.5rem;font-weight:700;color:#64748b;font-family:monospace">${u}</div><div style="font-size:9px;color:#94a3b8;text-transform:uppercase;margin-top:3px">No detect.</div></div>
    </div>
    <div style="display:flex;justify-content:space-between;align-items:center;padding:14px 16px;background:${sb};border:1px solid ${sbr};border-radius:8px"><span style="font-size:10px;color:#cbd5e1;font-weight:700;text-transform:uppercase;letter-spacing:0.08em">Veredicto:</span><span style="font-size:1rem;font-weight:700;color:${sc}">${label}</span></div>
    <div style="text-align:center;font-size:10px;color:#334155;font-family:sans-serif">Análisis por VirusTotal · +70 motores antivirus</div>
  </div>`;
}

// ═══════════════════════════════════════
// BLOG DATA & RENDER
// ═══════════════════════════════════════
const BLOG_POSTS=[
  {
    id:1,tag:'ANALISIS_VULN',tagClass:'red',date:'2026-06-10',autor:'RECON_NODE_01',
    title:'OWASP Top 10 2025: Lo que Cambió y Cómo Protegerte',
    excerpt:'El nuevo OWASP 2025 introduce "Software Supply Chain Failures" en el top 3 y "Mishandling of Exceptional Conditions" como entrada nueva. Te explicamos qué significa para tu empresa panameña.',
    content:`<h2 style="font-family:'Orbitron',monospace;color:var(--blue-neon);font-size:1.1rem;margin-bottom:16px">OWASP Top 10 2025: Lo que Cambió</h2>
    <p style="color:var(--silver);font-size:13px;line-height:1.8;margin-bottom:12px">Con la publicación del OWASP Top 10 2025, las organizaciones enfrentan dos nuevas categorías de riesgo que reflejan la evolución del panorama de amenazas moderno.</p>
    <p style="color:var(--silver);font-size:13px;line-height:1.8;margin-bottom:12px"><strong style="color:var(--white)">Software Supply Chain Failures (A03)</strong> debuta como la tercera amenaza más crítica. Ataques como SolarWinds y el hack de Bybit por $1.5 billones demuestran que comprometer una dependencia puede infectar miles de organizaciones simultáneamente.</p>
    <p style="color:var(--silver);font-size:13px;line-height:1.8;margin-bottom:12px"><strong style="color:var(--white)">Mishandling of Exceptional Conditions (A10)</strong> es completamente nueva. Cubre los 24 CWEs relacionados con errores no manejados correctamente, transacciones financieras que no hacen rollback y sistemas que "fallan abiertos" en lugar de "fallan cerrados".</p>
    <p style="color:var(--blue-neon);font-size:12px;font-family:'Share Tech Mono',monospace;margin-top:20px">// Para auditar tu aplicación contacta a OSCIDEC: wa.me/50767600882</p>`
  },
  {
    id:2,tag:'CLOUD_SECURITY',tagClass:'blue',date:'2026-06-08',autor:'NET_ARCH_02',
    title:'Seguridad en VPS: CyberPanel + Docker + Nginx Hardening',
    excerpt:'Guía práctica para blindar tu servidor VPS Ubuntu con CyberPanel, contenedores Docker aislados y Nginx como reverse proxy. El mismo stack que usamos en OSCIDEC.',
    content:`<h2 style="font-family:'Orbitron',monospace;color:var(--blue-neon);font-size:1.1rem;margin-bottom:16px">Hardening de VPS Ubuntu</h2>
    <p style="color:var(--silver);font-size:13px;line-height:1.8;margin-bottom:12px">Un servidor VPS mal configurado es una puerta abierta. En OSCIDEC aplicamos una metodología de hardening en capas que cubre:</p>
    <ul style="color:var(--silver);font-size:13px;line-height:2;padding-left:20px;margin-bottom:12px">
      <li>UFW + iptables: reglas estrictas, solo puertos necesarios abiertos</li>
      <li>SSH en puerto no estándar + autenticación solo por llave privada</li>
      <li>Fail2Ban para bloquear ataques de fuerza bruta automáticamente</li>
      <li>Docker con usuarios no-root y redes aisladas por contenedor</li>
      <li>Nginx con headers de seguridad: HSTS, CSP, X-Frame-Options</li>
      <li>Let's Encrypt SSL con renovación automática (certbot)</li>
      <li>CyberPanel actualizado con parches de seguridad al día</li>
    </ul>
    <p style="color:var(--silver);font-size:13px;line-height:1.8">Cada cliente de OSCIDEC recibe el <strong style="color:var(--blue-neon)">Cyber-Kit de Hardening Linux</strong> como cortesía en cualquier servicio contratado.</p>`
  },
  {
    id:3,tag:'HARDENING',tagClass:'green',date:'2026-06-05',autor:'SEC_DEV_03',
    title:'Rate Limiting y Firmas API: Protege tus Pasarelas Transaccionales',
    excerpt:'Los sistemas de recargas y bots de WhatsApp son blancos frecuentes de ataques DoS. Implementar rate limiting, HMAC y validación de origen puede mitigar el 95% de ataques automatizados.',
    content:`<h2 style="font-family:'Orbitron',monospace;color:var(--blue-neon);font-size:1.1rem;margin-bottom:16px">Protección de APIs Transaccionales</h2>
    <p style="color:var(--silver);font-size:13px;line-height:1.8;margin-bottom:12px">Las APIs que manejan dinero o datos sensibles son los objetivos más atractivos para atacantes. Estas son las capas de defensa que recomendamos:</p>
    <ul style="color:var(--silver);font-size:13px;line-height:2;padding-left:20px;margin-bottom:12px">
      <li><strong style="color:var(--white)">Rate Limiting:</strong> Nginx limit_req_zone — máximo 10 peticiones/minuto por IP</li>
      <li><strong style="color:var(--white)">Firmas HMAC-SHA256:</strong> Cada petición debe incluir timestamp + hash del payload</li>
      <li><strong style="color:var(--white)">Validación de origen:</strong> Lista blanca de IPs autorizadas para endpoints críticos</li>
      <li><strong style="color:var(--white)">JWT con expiración corta:</strong> Tokens válidos máximo 15 minutos</li>
      <li><strong style="color:var(--white)">Logs estructurados:</strong> Detectar patrones anómalos con alertas automáticas</li>
    </ul>
    <p style="color:var(--silver);font-size:13px;line-height:1.8">Implementar estas medidas redujo en un 94% los intentos de abuso en sistemas de recarga que auditamos en 2025.</p>`
  },
  {
    id:4,tag:'THREAT_INTEL',tagClass:'amber',date:'2026-06-01',autor:'INTEL_NODE_04',
    title:'SQL Injection en 2026: Sigue siendo el Vector #1 en Pymes',
    excerpt:'A pesar de tener más de 25 años de historia, las inyecciones SQL siguen siendo la causa principal de brechas de datos en pequeñas y medianas empresas latinoamericanas. Así es cómo los atacantes te explotan y cómo lo mitigamos.',
    content:`<h2 style="font-family:'Orbitron',monospace;color:var(--blue-neon);font-size:1.1rem;margin-bottom:16px">SQL Injection: El Enemigo Inmortal</h2>
    <p style="color:var(--silver);font-size:13px;line-height:1.8;margin-bottom:12px">Desde 1998, las inyecciones SQL han comprometido millones de bases de datos. En 2025, OWASP las mantiene en el Top 5 (A05) porque siguen siendo devastadoramente efectivas.</p>
    <p style="color:var(--silver);font-size:13px;line-height:1.8;margin-bottom:12px"><strong style="color:var(--white)">¿Por qué siguen ocurriendo?</strong> Frameworks mal utilizados, ORMs mal configurados y validación de entrada inexistente en formularios web son las causas principales que encontramos en auditorías de pymes panameñas.</p>
    <p style="color:var(--silver);font-size:13px;line-height:1.8;margin-bottom:12px"><strong style="color:var(--white)">Defensa en profundidad:</strong></p>
    <ul style="color:var(--silver);font-size:13px;line-height:2;padding-left:20px">
      <li>Consultas parametrizadas (Prepared Statements) — siempre</li>
      <li>ORM correctamente configurado con mínimo privilegio de DB</li>
      <li>WAF (Web Application Firewall) como primera línea</li>
      <li>Validación y sanitización de todas las entradas del usuario</li>
      <li>Pentest trimestral para detectar nuevas superficies de ataque</li>
    </ul>`
  },
  {
    id:5,tag:'PANAMATECH',tagClass:'blue',date:'2026-05-28',autor:'LOCAL_NODE_05',
    title:'Ecosistema Tech en Panamá: Oportunidades para Ciberseguridad en 2026',
    excerpt:'El auge del e-commerce, fintechs y el turismo digital en Panamá está creando una demanda sin precedentes de servicios de ciberseguridad locales. OSCIDEC analiza el panorama.',
    content:`<h2 style="font-family:'Orbitron',monospace;color:var(--blue-neon);font-size:1.1rem;margin-bottom:16px">El Mercado Tech en Panamá 2026</h2>
    <p style="color:var(--silver);font-size:13px;line-height:1.8;margin-bottom:12px">Panamá se está consolidando como el hub tecnológico de Centroamérica. El crecimiento del comercio electrónico, las startups fintech y los servicios digitales gubernamentales ha creado una brecha enorme entre la demanda de ciberseguridad y la oferta local disponible.</p>
    <p style="color:var(--silver);font-size:13px;line-height:1.8;margin-bottom:12px"><strong style="color:var(--white)">Principales necesidades identificadas:</strong></p>
    <ul style="color:var(--silver);font-size:13px;line-height:2;padding-left:20px;margin-bottom:12px">
      <li>Auditorías de seguridad web para e-commerce local</li>
      <li>Implementación de bots de atención al cliente (WhatsApp Business)</li>
      <li>Hosting seguro y económico para pymes</li>
      <li>Cumplimiento con regulaciones de datos (Ley 81 de 2019)</li>
      <li>Monitoreo continuo de infraestructura para prevención de incidentes</li>
    </ul>
    <p style="color:var(--silver);font-size:13px;line-height:1.8">OSCIDEC nace para cubrir esta brecha con servicios especializados, asequibles y con soporte en español para el mercado panameño y latinoamericano.</p>`
  },
  {
    id:6,tag:'TOOLS',tagClass:'green',date:'2026-05-20',autor:'DEV_NODE_06',
    title:'Freqtrade en VPS: Trading Bot Autónomo con Bybit y Binance',
    excerpt:'Configurar un bot de trading autónomo en un VPS Contabo usando Freqtrade conectado a Bybit o Binance. Costos, riesgos y estrategias que funcionan en mercados volátiles.',
    content:`<h2 style="font-family:'Orbitron',monospace;color:var(--blue-neon);font-size:1.1rem;margin-bottom:16px">Freqtrade: Trading Automático 24/7</h2>
    <p style="color:var(--silver);font-size:13px;line-height:1.8;margin-bottom:12px">Freqtrade es un bot de trading open-source en Python que permite ejecutar estrategias automatizadas en Bybit, Binance y más de 20 exchanges. Corriendo en un VPS desde $3/mes, opera las 24 horas sin intervención manual.</p>
    <p style="color:var(--silver);font-size:13px;line-height:1.8;margin-bottom:12px"><strong style="color:var(--white)">Stack recomendado por OSCIDEC:</strong></p>
    <ul style="color:var(--silver);font-size:13px;line-height:2;padding-left:20px;margin-bottom:12px">
      <li>VPS: Contabo/AlexHost · Ubuntu 22.04 · 4GB RAM mínimo</li>
      <li>Docker: contenedor aislado para el bot</li>
      <li>Freqtrade + Telegram bot para alertas en tiempo real</li>
      <li>Bybit Testnet primero (sin riesgo de capital)</li>
      <li>Estrategia: BB + RSI con backtesting de 6 meses antes de producción</li>
    </ul>
    <p style="color:var(--amber);font-size:12px;font-family:'Share Tech Mono',monospace">⚠️ ADVERTENCIA: El trading automatizado involucra riesgo de pérdida de capital. Nunca inviertas más de lo que puedas permitirte perder.</p>`
  },
];

function renderBlog(){
  const grid=document.getElementById('blogGrid');
  if(!grid)return;
  grid.innerHTML=BLOG_POSTS.map(p=>`
    <div class="blog-card">
      <div class="blog-card-header">
        <span class="blog-tag ${p.tagClass}">[ ${p.tag} ]</span>
        <div class="blog-title">${p.title}</div>
        <div class="blog-excerpt">${p.excerpt}</div>
      </div>
      <div class="blog-meta">
        <span>📅 ${p.date} · ✍️ ${p.autor}</span>
        <button class="blog-read-btn" onclick="openBlog(${p.id})">LEER MÁS →</button>
      </div>
    </div>
  `).join('');
}
renderBlog();

function openBlog(id){
  const p=BLOG_POSTS.find(x=>x.id===id);if(!p)return;
  document.getElementById('blogModalContent').innerHTML=`
    <span style="font-size:8px;color:var(--blue-neon);font-family:'Share Tech Mono',monospace;letter-spacing:0.1em;display:block;margin-bottom:8px">[ ${p.tag} ] · ${p.date} · ${p.autor}</span>
    ${p.content}
    <div style="margin-top:24px;padding-top:16px;border-top:1px solid var(--border);text-align:center">
      <button onclick="chatWA()" style="background:linear-gradient(135deg,#25d366,#128c7e);color:white;border:none;padding:10px 24px;border-radius:6px;font-size:11px;font-weight:700;cursor:pointer;font-family:'Share Tech Mono',monospace">
        📲 Consultar con OSCIDEC
      </button>
    </div>
  `;
  document.getElementById('blogModal').classList.add('open');
}
function closeBlogModal(){document.getElementById('blogModal').classList.remove('open')}
document.getElementById('blogModal').addEventListener('click',e=>{if(e.target.id==='blogModal')closeBlogModal()});
document.addEventListener('keydown',e=>{if(e.key==='Escape')closeBlogModal()});

// ═══════════════════════════════════════
// CONTACT FORM
// ═══════════════════════════════════════
document.getElementById('contactForm')&&document.getElementById('contactForm').addEventListener('submit',e=>{
  e.preventDefault();
  alert('✅ Especificaciones recibidas. El equipo de OSCIDEC se comunicará contigo en menos de 24 horas.\n\nPara respuesta inmediata: wa.me/50767600882');
  e.target.reset();
});
</script>
</body>
</html>
