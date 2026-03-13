<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>SmartBus | Safe School Transportation</title>
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%23ffc107'/><text y='46' x='6' font-size='42'>🚌</text></svg>">
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700;800&family=DM+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
:root{--gold:#ffc107;--gold2:#ff6b00;--gold3:#ffd54f;--dark:#1a0e00;--gray:#6b7562;}
html{scroll-behavior:smooth;}
body{font-family:'DM Sans',sans-serif;background:#fff;color:var(--dark);overflow-x:hidden;}

/* NAVBAR */
.navbar{position:fixed;top:0;left:0;right:0;z-index:1000;padding:18px 80px;display:flex;align-items:center;justify-content:space-between;transition:all 0.3s;}
.navbar.scrolled{background:rgba(255,255,255,0.97);backdrop-filter:blur(20px);box-shadow:0 2px 20px rgba(0,0,0,0.08);padding:13px 80px;}
.nav-brand{display:flex;align-items:center;gap:10px;text-decoration:none;}
.nav-logo{width:38px;height:38px;background:linear-gradient(135deg,var(--gold),var(--gold2));border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:20px;}
.nav-brand h1{font-family:'Playfair Display',serif;font-size:22px;color:#fff;transition:color 0.3s;}
.navbar.scrolled .nav-brand h1{color:var(--dark);}
.nav-brand h1 span{color:var(--gold3);}
.navbar.scrolled .nav-brand h1 span{color:var(--gold2);}
.nav-links{display:flex;gap:32px;}
.nav-links a{color:rgba(255,255,255,0.85);text-decoration:none;font-size:14px;font-weight:500;transition:color 0.2s;}
.navbar.scrolled .nav-links a{color:var(--gray);}
.nav-links a:hover{color:var(--gold3);}
.navbar.scrolled .nav-links a:hover{color:var(--gold2);}
.nav-cta{display:flex;gap:10px;align-items:center;}
.btn-nv-admin{padding:8px 16px;background:rgba(59,130,246,0.15);border:1.5px solid rgba(96,165,250,0.4);color:#93c5fd;border-radius:8px;text-decoration:none;font-size:12px;font-weight:700;transition:all 0.2s;}
.navbar.scrolled .btn-nv-admin{background:#eff6ff;border-color:#bfdbfe;color:#1d4ed8;}
.btn-nv-login{padding:9px 22px;background:linear-gradient(135deg,var(--gold),var(--gold2));color:#1a0a00;border-radius:8px;text-decoration:none;font-size:13px;font-weight:700;box-shadow:0 4px 12px rgba(255,193,7,0.4);transition:all 0.2s;}
.btn-nv-login:hover{transform:translateY(-1px);box-shadow:0 6px 18px rgba(255,193,7,0.55);}

/* HERO */
.hero{min-height:100vh;background:linear-gradient(135deg,#1a0800 0%,#3d1a00 35%,#7a3800 70%,#4a2200 100%);position:relative;display:flex;align-items:center;overflow:hidden;}
.hero-circle{position:absolute;border-radius:50%;}
.hero-circle.c1{width:600px;height:600px;top:-200px;right:-150px;background:rgba(255,193,7,0.05);}
.hero-circle.c2{width:400px;height:400px;bottom:-100px;left:-100px;background:rgba(255,107,0,0.05);}
.hero-circle.c3{width:250px;height:250px;top:200px;right:300px;background:rgba(255,213,79,0.04);}
.hero-grid{width:100%;max-width:1200px;margin:0 auto;padding:120px 80px 80px;display:grid;grid-template-columns:1fr 1fr;gap:80px;align-items:center;}
.hero-tag{display:inline-flex;align-items:center;gap:8px;background:rgba(255,193,7,0.15);border:1px solid rgba(255,193,7,0.35);border-radius:50px;padding:8px 18px;margin-bottom:28px;}
.htag-dot{width:6px;height:6px;background:var(--gold);border-radius:50%;animation:blink 2s infinite;}
@keyframes blink{0%,100%{opacity:1;}50%{opacity:0.3;}}
.hero-tag span{font-size:12px;font-weight:700;color:var(--gold3);letter-spacing:1px;text-transform:uppercase;}
.hero-title{font-family:'Playfair Display',serif;font-size:54px;line-height:1.15;color:#fff;margin-bottom:24px;}
.hero-title span{color:var(--gold);}
.hero-subtitle{font-size:17px;color:rgba(255,255,255,0.7);line-height:1.8;margin-bottom:40px;max-width:480px;}
.hero-btns{display:flex;gap:14px;flex-wrap:wrap;}
.btn-h-primary{padding:15px 36px;background:linear-gradient(135deg,var(--gold),var(--gold2));color:#1a0800;border-radius:50px;text-decoration:none;font-size:15px;font-weight:700;transition:all 0.3s;box-shadow:0 8px 28px rgba(255,193,7,0.4);}
.btn-h-primary:hover{transform:translateY(-3px);box-shadow:0 14px 36px rgba(255,193,7,0.55);}
.btn-h-secondary{padding:15px 36px;background:rgba(255,255,255,0.1);color:#fff;border:1.5px solid rgba(255,255,255,0.3);border-radius:50px;text-decoration:none;font-size:15px;font-weight:600;transition:all 0.3s;}
.btn-h-secondary:hover{background:rgba(255,255,255,0.2);}
.hero-stats{display:flex;gap:32px;margin-top:48px;}
.hstat .num{font-family:'Playfair Display',serif;font-size:32px;font-weight:800;color:#fff;}
.hstat .lbl{font-size:12px;color:rgba(255,255,255,0.5);margin-top:2px;}
.hstat-div{width:1px;background:rgba(255,255,255,0.15);}

/* Hero card */
.hero-visual{position:relative;}
.hcard{background:rgba(255,255,255,0.1);backdrop-filter:blur(20px);border:1px solid rgba(255,255,255,0.2);border-radius:24px;padding:28px;animation:floatCard 4s ease-in-out infinite;}
@keyframes floatCard{0%,100%{transform:translateY(0);}50%{transform:translateY(-12px);}}
.hc-top{display:flex;align-items:center;gap:14px;margin-bottom:20px;}
.hc-av{width:50px;height:50px;background:linear-gradient(135deg,var(--gold),var(--gold2));border-radius:14px;display:flex;align-items:center;justify-content:center;font-size:24px;}
.hc-name{color:#fff;font-size:15px;font-weight:700;}
.hc-sub{color:rgba(255,255,255,0.55);font-size:12px;margin-top:2px;}
.live-box{background:rgba(0,0,0,0.2);border-radius:14px;padding:14px 18px;margin-bottom:16px;}
.live-lbl{font-size:11px;color:rgba(255,255,255,0.5);text-transform:uppercase;letter-spacing:1px;}
.live-num{font-family:'Playfair Display',serif;font-size:22px;font-weight:800;color:var(--gold);}
.live-route{font-size:12px;color:rgba(255,255,255,0.65);margin-top:3px;}
.live-dot-row{display:flex;align-items:center;gap:7px;margin-top:5px;}
.ldot{width:8px;height:8px;background:#22c55e;border-radius:50%;animation:ldp 1.5s infinite;}
@keyframes ldp{0%,100%{box-shadow:0 0 0 0 rgba(34,197,94,0.7);}50%{box-shadow:0 0 0 6px rgba(34,197,94,0);}}
.ldot-lbl{font-size:11px;color:#4ade80;font-weight:600;}
.stu-grid{display:grid;grid-template-columns:1fr 1fr;gap:8px;}
.stu-item{background:rgba(255,255,255,0.08);border-radius:10px;padding:10px;display:flex;align-items:center;gap:8px;}
.stu-av{width:28px;height:28px;border-radius:8px;background:rgba(255,193,7,0.2);display:flex;align-items:center;justify-content:center;font-size:13px;}
.stu-name{font-size:11px;color:rgba(255,255,255,0.8);font-weight:600;}
.stu-b{font-size:9px;font-weight:700;margin-top:2px;}
.stu-b.on{color:#4ade80;} .stu-b.off{color:#63b3ed;}
.fbadge{position:absolute;background:#fff;border-radius:14px;padding:12px 16px;box-shadow:0 10px 30px rgba(0,0,0,0.15);display:flex;align-items:center;gap:10px;}
.fbadge.tl{top:-20px;left:-40px;animation:fb2 5s ease-in-out infinite;}
.fbadge.br{bottom:-20px;right:-30px;animation:fb2 5s ease-in-out infinite 2s;}
@keyframes fb2{0%,100%{transform:translateY(0);}50%{transform:translateY(-8px);}}
.fb-ico{width:36px;height:36px;border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:18px;}
.fb-ico.y{background:#fff8e1;}
.fb-ico.g{background:#e8fdf0;}
.fb-title{font-size:12px;font-weight:700;color:var(--dark);}
.fb-sub{font-size:10px;color:var(--gray);}

/* SHARED SECTIONS */
section{padding:100px 80px;}
.sec-wrap{max-width:1200px;margin:0 auto;}
.stag{display:inline-flex;align-items:center;gap:8px;background:#fff8e1;border-radius:50px;padding:7px 16px;margin-bottom:16px;}
.stag span{font-size:11px;font-weight:700;color:var(--gold2);letter-spacing:1.2px;text-transform:uppercase;}
.sec-title{font-family:'Playfair Display',serif;font-size:42px;color:var(--dark);line-height:1.25;margin-bottom:16px;}
.sec-title span{color:var(--gold2);}
.sec-sub{font-size:16px;color:var(--gray);line-height:1.8;max-width:560px;}

/* ABOUT */
.about-sec{background:#fffdf7;}
.about-grid{display:grid;grid-template-columns:1fr 1fr;gap:72px;align-items:center;}
.about-box{background:linear-gradient(135deg,#1a0800,#3d1a00);border-radius:24px;padding:32px;border:1px solid rgba(255,193,7,0.15);position:relative;overflow:hidden;}
.about-box::before{content:'';position:absolute;top:-60px;right:-60px;width:200px;height:200px;background:rgba(255,193,7,0.07);border-radius:50%;}
.astat-grid{display:grid;grid-template-columns:1fr 1fr;gap:14px;}
.astat{background:rgba(255,255,255,0.05);border:1px solid rgba(255,193,7,0.15);border-radius:15px;padding:20px;text-align:center;}
.astat-ico{font-size:30px;margin-bottom:8px;display:block;}
.astat-num{font-family:'Playfair Display',serif;font-size:28px;font-weight:800;color:var(--gold);}
.astat-lbl{font-size:11px;color:rgba(255,255,255,0.45);margin-top:3px;}
.apoints{margin-top:28px;display:flex;flex-direction:column;gap:16px;}
.ap{display:flex;align-items:flex-start;gap:14px;padding:16px 18px;background:#fff;border-radius:14px;border:1px solid #f0e8d0;box-shadow:0 2px 8px rgba(0,0,0,0.04);transition:all 0.3s;}
.ap:hover{transform:translateY(-2px);box-shadow:0 8px 24px rgba(255,193,7,0.1);border-color:rgba(255,193,7,0.3);}
.ap-ico{width:42px;height:42px;border-radius:12px;display:flex;align-items:center;justify-content:center;font-size:20px;flex-shrink:0;}
.ap-ico.y{background:#fff8e1;}
.ap-ico.g{background:#f0fdf4;}
.ap-ico.b{background:#eff6ff;}
.ap-t{font-size:14px;font-weight:700;color:var(--dark);margin-bottom:3px;}
.ap-d{font-size:13px;color:var(--gray);line-height:1.6;}

/* FEATURES */
.feat-sec{background:#fff;}
.feat-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:24px;margin-top:60px;}
.fc{background:#fffdf7;border-radius:20px;padding:32px;border:1px solid #f0e8d0;transition:all 0.3s;position:relative;overflow:hidden;}
.fc::after{content:'';position:absolute;bottom:0;left:0;right:0;height:3px;background:linear-gradient(90deg,var(--gold),var(--gold2));transform:scaleX(0);transition:transform 0.3s;}
.fc:hover{transform:translateY(-6px);box-shadow:0 20px 50px rgba(255,193,7,0.1);}
.fc:hover::after{transform:scaleX(1);}
.fc-ico{width:60px;height:60px;border-radius:18px;display:flex;align-items:center;justify-content:center;font-size:28px;margin-bottom:22px;}
.fc-ico.y{background:#fff8e1;}
.fc-ico.g{background:#f0fdf4;}
.fc-ico.b{background:#eff6ff;}
.fc-ico.o{background:#fff7ed;}
.fc-ico.p{background:#faf5ff;}
.fc-ico.r{background:#fef2f2;}
.fc-t{font-size:18px;font-weight:700;color:var(--dark);margin-bottom:10px;}
.fc-d{font-size:14px;color:var(--gray);line-height:1.7;}
.fc-badge{display:inline-block;margin-top:16px;font-size:11px;font-weight:700;color:var(--gold2);background:#fff8e1;padding:4px 10px;border-radius:6px;}

/* HOW IT WORKS */
.how-sec{background:linear-gradient(135deg,#1a0800,#3d1a00);}
.how-sec .sec-title{color:#fff;}
.how-sec .sec-title span{color:var(--gold);}
.how-sec .sec-sub{color:rgba(255,255,255,0.6);}
.how-sec .stag{background:rgba(255,193,7,0.15);border:1px solid rgba(255,193,7,0.3);}
.how-sec .stag span{color:var(--gold3);}
.steps{display:grid;grid-template-columns:repeat(4,1fr);gap:0;margin-top:60px;position:relative;}
.steps::after{content:'';position:absolute;top:38px;left:15%;right:15%;height:2px;background:linear-gradient(90deg,rgba(255,193,7,0.3),rgba(255,193,7,0.7),rgba(255,193,7,0.3));z-index:0;}
.step{text-align:center;position:relative;z-index:1;}
.step-circle{width:76px;height:76px;background:linear-gradient(135deg,var(--gold),var(--gold2));border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:28px;margin:0 auto 20px;box-shadow:0 8px 24px rgba(255,193,7,0.4);}
.step-n{position:absolute;top:-8px;right:calc(50% - 46px);width:22px;height:22px;background:#fff;color:var(--gold2);border-radius:50%;font-size:11px;font-weight:800;display:flex;align-items:center;justify-content:center;}
.step-t{font-size:15px;font-weight:700;color:#fff;margin-bottom:8px;}
.step-d{font-size:13px;color:rgba(255,255,255,0.55);line-height:1.6;max-width:160px;margin:0 auto;}

/* SAFETY */
.safety-sec{background:#fffdf7;}
.safety-header{display:flex;align-items:flex-end;justify-content:space-between;margin-bottom:48px;}
.safety-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:22px;}
.sc{border-radius:20px;padding:28px 24px;text-align:center;transition:all 0.3s;border:2px solid transparent;}
.sc:hover{transform:translateY(-4px);box-shadow:0 16px 40px rgba(0,0,0,0.07);}
.sc.s1{background:linear-gradient(135deg,#fff8e1,#fff0b3);border-color:#ffe082;}
.sc.s2{background:linear-gradient(135deg,#f0fdf4,#dcfce7);border-color:#a7f3d0;}
.sc.s3{background:linear-gradient(135deg,#eff6ff,#dbeafe);border-color:#bfdbfe;}
.sc.s4{background:linear-gradient(135deg,#fef3c7,#fde68a);border-color:#fcd34d;}
.sc.s5{background:linear-gradient(135deg,#faf5ff,#ede9fe);border-color:#ddd6fe;}
.sc.s6{background:linear-gradient(135deg,#f0fdfa,#ccfbf1);border-color:#99f6e4;}
.sc-ico{font-size:44px;margin-bottom:14px;display:block;}
.sc-t{font-size:16px;font-weight:800;color:var(--dark);margin-bottom:8px;}
.sc-d{font-size:13px;color:var(--gray);line-height:1.65;}

/* STATS BANNER */
.stats-banner{background:linear-gradient(135deg,var(--gold),var(--gold2));padding:70px 80px;}
.stats-inner{display:grid;grid-template-columns:repeat(4,1fr);gap:40px;text-align:center;max-width:1200px;margin:0 auto;}
.st-ico{font-size:28px;margin-bottom:10px;display:block;}
.st-num{font-family:'Playfair Display',serif;font-size:48px;font-weight:800;color:#fff;display:block;}
.st-lbl{font-size:14px;color:rgba(255,255,255,0.75);margin-top:6px;}

/* TESTIMONIALS */
.testi-sec{background:#fff;overflow:hidden;padding-bottom:100px;}
.testi-head{text-align:center;margin-bottom:60px;}
.slider-wrap{overflow:hidden;position:relative;}
.slider-wrap::before,.slider-wrap::after{content:'';position:absolute;top:0;bottom:0;width:100px;z-index:10;}
.slider-wrap::before{left:0;background:linear-gradient(90deg,#fff,transparent);}
.slider-wrap::after{right:0;background:linear-gradient(270deg,#fff,transparent);}
.slider-track{display:flex;gap:24px;animation:slScroll 34s linear infinite;width:max-content;}
.slider-track:hover{animation-play-state:paused;}
@keyframes slScroll{0%{transform:translateX(0);}100%{transform:translateX(-50%);}}
.tc{background:#fffdf7;border:1px solid #f0e8d0;border-radius:20px;padding:28px;width:360px;flex-shrink:0;transition:all 0.3s;}
.tc:hover{box-shadow:0 12px 32px rgba(255,193,7,0.12);border-color:#ffe082;}
.tc-stars{color:#f39c12;font-size:13px;margin-bottom:14px;}
.tc-txt{font-size:14px;color:var(--gray);line-height:1.8;margin-bottom:20px;font-style:italic;}
.tc-auth{display:flex;align-items:center;gap:12px;}
.tc-av{width:42px;height:42px;border-radius:12px;display:flex;align-items:center;justify-content:center;font-size:18px;font-weight:700;color:#fff;flex-shrink:0;}
.tc-name{font-size:14px;font-weight:700;color:var(--dark);}
.tc-role{font-size:11px;color:var(--gray);}

/* CTA */
.cta-sec{background:#fffdf7;text-align:center;padding:100px 80px;}
.cta-box{background:linear-gradient(135deg,#1a0800,#4a2200);border-radius:28px;padding:70px;max-width:900px;margin:0 auto;position:relative;overflow:hidden;}
.cta-box::before{content:'';position:absolute;top:-100px;right:-100px;width:300px;height:300px;background:rgba(255,193,7,0.08);border-radius:50%;}
.cta-box::after{content:'';position:absolute;bottom:-80px;left:-80px;width:240px;height:240px;background:rgba(255,193,7,0.06);border-radius:50%;}
.cta-box h2{font-family:'Playfair Display',serif;font-size:40px;color:#fff;margin-bottom:16px;position:relative;z-index:2;}
.cta-box h2 span{color:var(--gold);}
.cta-box p{font-size:16px;color:rgba(255,255,255,0.65);margin-bottom:36px;position:relative;z-index:2;}
.cta-btns{display:flex;gap:14px;justify-content:center;flex-wrap:wrap;position:relative;z-index:2;}
.btn-cta-p{padding:16px 42px;background:linear-gradient(135deg,var(--gold),var(--gold2));color:#1a0800;border-radius:50px;text-decoration:none;font-size:15px;font-weight:700;transition:all 0.3s;box-shadow:0 8px 28px rgba(255,193,7,0.4);}
.btn-cta-p:hover{transform:translateY(-3px);box-shadow:0 14px 36px rgba(255,193,7,0.55);}
.btn-cta-s{padding:16px 42px;background:rgba(255,255,255,0.1);color:#fff;border:1.5px solid rgba(255,255,255,0.3);border-radius:50px;text-decoration:none;font-size:15px;font-weight:600;transition:all 0.3s;}
.btn-cta-s:hover{background:rgba(255,255,255,0.2);}

/* FOOTER */
footer{background:#1a0800;padding:60px 80px 30px;}
.ft-grid{display:grid;grid-template-columns:2fr 1fr 1fr 1fr;gap:60px;margin-bottom:48px;}
.ft-brand h3{font-family:'Playfair Display',serif;font-size:22px;color:#fff;margin-bottom:12px;}
.ft-brand h3 span{color:var(--gold);}
.ft-brand p{font-size:13px;color:rgba(255,255,255,0.4);line-height:1.8;max-width:280px;}
.ft-col h4{font-size:13px;font-weight:700;color:rgba(255,255,255,0.45);letter-spacing:1.2px;text-transform:uppercase;margin-bottom:16px;}
.ft-col a{display:block;color:rgba(255,255,255,0.55);font-size:13px;text-decoration:none;margin-bottom:10px;transition:color 0.2s;}
.ft-col a:hover{color:var(--gold);}
.ft-bottom{border-top:1px solid rgba(255,255,255,0.08);padding-top:24px;display:flex;align-items:center;justify-content:space-between;}
.ft-bottom p{font-size:12px;color:rgba(255,255,255,0.28);}
.ft-admin{font-size:12px;color:rgba(255,255,255,0.28);text-decoration:none;display:flex;align-items:center;gap:6px;transition:color 0.2s;}
.ft-admin:hover{color:var(--gold);}

/* scroll animate — visible by default, JS enhances */
.ani{opacity:1;transform:translateY(0);transition:opacity 0.7s ease,transform 0.7s ease;}
.js-loaded .ani{opacity:0;transform:translateY(28px);}
.js-loaded .ani.show{opacity:1;transform:translateY(0);}

@media(max-width:1024px){
  .hero-grid,.about-grid,.feat-grid,.safety-grid{grid-template-columns:1fr;}
  .steps{grid-template-columns:repeat(2,1fr);gap:40px;}
  .steps::after{display:none;}
  .stats-inner{grid-template-columns:1fr 1fr;}
  .ft-grid{grid-template-columns:1fr 1fr;}
  section,.navbar,.stats-banner,.cta-sec,footer{padding-left:28px;padding-right:28px;}
}
</style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar" id="mainNav">
  <a href="${pageContext.request.contextPath}/" class="nav-brand">
    <div class="nav-logo">🚌</div>
    <h1>Smart<span>Bus</span></h1>
  </a>
  <div class="nav-links">
    <a href="#about">About</a>
    <a href="#features">Features</a>
    <a href="#safety">Safety</a>
    <a href="#feedback">Feedback</a>
  </div>
  <div class="nav-cta">
    <a href="${pageContext.request.contextPath}/admin/login" class="btn-nv-admin">🛡️ Admin</a>
    <a href="${pageContext.request.contextPath}/login" class="btn-nv-login">🚀 Sign In</a>
  </div>
</nav>

<!-- HERO -->
<section class="hero">
  <div class="hero-circle c1"></div>
  <div class="hero-circle c2"></div>
  <div class="hero-circle c3"></div>
  <div class="hero-grid">
    <!-- LEFT -->
    <div>
      <div class="hero-tag"><div class="htag-dot"></div><span>Real-Time School Transportation</span></div>
      <h1 class="hero-title">Every Child <span>Safe,</span><br>Every Parent <span>Informed</span></h1>
      <p class="hero-subtitle">SmartBus brings real-time QR attendance tracking, instant parent email alerts, and powerful admin control — making every school journey safe and fully accountable.</p>
      <div class="hero-btns">
        <a href="${pageContext.request.contextPath}/login" class="btn-h-primary">🚀 Sign In to Portal</a>
        <a href="#about" class="btn-h-secondary">▶ Learn More</a>
      </div>
      <div class="hero-stats">
        <div class="hstat"><div class="num">1200+</div><div class="lbl">Students Tracked</div></div>
        <div class="hstat-div"></div>
        <div class="hstat"><div class="num">45</div><div class="lbl">School Buses</div></div>
        <div class="hstat-div"></div>
        <div class="hstat"><div class="num">100%</div><div class="lbl">Real-Time Alerts</div></div>
      </div>
    </div>
    <!-- RIGHT CARD -->
    <div class="hero-visual">
      <div class="fbadge tl">
        <div class="fb-ico y">📍</div>
        <div class="fb-title">Bus En Route</div>
        <div class="fb-sub">BUS-01 · Live Tracking ✓</div>
      </div>
      <div class="hcard">
        <div class="hc-top">
          <div class="hc-av">🚌</div>
          <div><div class="hc-name">Live Attendance Board</div><div class="hc-sub">BUS-01 · Morning Route</div></div>
        </div>
        <div class="live-box">
          <div class="live-lbl">Bus Status</div>
          <div class="live-num">BUS-01</div>
          <div class="live-route">🛣️ School → Anna Nagar → T.Nagar</div>
          <div class="live-dot-row"><div class="ldot"></div><span class="ldot-lbl">Live · En Route</span></div>
        </div>
        <div class="stu-grid">
          <div class="stu-item"><div class="stu-av">🎒</div><div><div class="stu-name">Aarav K.</div><div class="stu-b on">✅ Boarded</div></div></div>
          <div class="stu-item"><div class="stu-av">🎒</div><div><div class="stu-name">Priya S.</div><div class="stu-b on">✅ Boarded</div></div></div>
          <div class="stu-item"><div class="stu-av">🎒</div><div><div class="stu-name">Rithvik R.</div><div class="stu-b off">🔵 Dropped</div></div></div>
          <div class="stu-item"><div class="stu-av">🎒</div><div><div class="stu-name">Diya M.</div><div class="stu-b on">✅ Boarded</div></div></div>
        </div>
      </div>
      <div class="fbadge br">
        <div class="fb-ico g">✉️</div>
        <div class="fb-title">Parent Notified</div>
        <div class="fb-sub">Email sent · 08:42 AM ✓</div>
      </div>
    </div>
  </div>
</section>

<!-- ABOUT SCHOOL -->
<section class="about-sec" id="about">
  <div class="sec-wrap">
    <div class="about-grid">
      <div class="about-box ani">
        <div class="astat-grid">
          <div class="astat"><div class="astat-ico">🎒</div><div class="astat-num">1200+</div><div class="astat-lbl">Students</div></div>
          <div class="astat"><div class="astat-ico">🚌</div><div class="astat-num">45</div><div class="astat-lbl">School Buses</div></div>
          <div class="astat"><div class="astat-ico">👨‍✈️</div><div class="astat-num">45</div><div class="astat-lbl">Drivers</div></div>
          <div class="astat"><div class="astat-ico">👨‍👩‍👧</div><div class="astat-num">950+</div><div class="astat-lbl">Parents</div></div>
        </div>
      </div>
      <div class="ani">
        <div class="stag"><span>About Our School</span></div>
        <h2 class="sec-title">Committed to <span>Safe &amp; Smart</span> Transport</h2>
        <p class="sec-sub">Our school provides the most transparent, real-time transport service. With SmartBus, every parent knows exactly when their child boards and alights — no anxiety, no uncertainty.</p>
        <div class="apoints">
          <div class="ap"><div class="ap-ico y">📷</div><div><div class="ap-t">Unique QR Card for Every Student</div><div class="ap-d">Each student carries their own QR code. One scan by the driver records attendance instantly with full timestamp and bus details.</div></div></div>
          <div class="ap"><div class="ap-ico g">📧</div><div><div class="ap-t">Instant Email Alerts to Parents</div><div class="ap-d">Parents get an automatic email the moment their child boards or is dropped off. Zero delay. Zero anxiety. Complete peace of mind.</div></div></div>
          <div class="ap"><div class="ap-ico b">🛡️</div><div><div class="ap-t">Admin Oversight at All Times</div><div class="ap-d">School admin has complete real-time visibility of every bus, every student, and full attendance history — all from one dashboard.</div></div></div>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- FEATURES -->
<section class="feat-sec" id="features">
  <div class="sec-wrap">
    <div class="ani">
      <div class="stag"><span>Platform Features</span></div>
      <h2 class="sec-title">Everything Built for<br><span>School Transport</span></h2>
      <p class="sec-sub">Six powerful modules keeping students safe, parents informed, drivers productive, and admins in full control.</p>
    </div>
    <div class="feat-grid ani">
      <div class="fc">
        <div class="fc-ico y">📷</div>
        <div class="fc-t">QR Code Scanning</div>
        <div class="fc-d">Each student has a unique QR card. Drivers scan instantly using camera or by uploading a QR image/PDF from mobile. Detects in milliseconds.</div>
        <span class="fc-badge">⚡ Camera + Upload</span>
      </div>
      <div class="fc">
        <div class="fc-ico g">📧</div>
        <div class="fc-t">Instant Parent Alerts</div>
        <div class="fc-d">Automatic email to parents the moment their child boards or is dropped off. No manual messages. No delays. Powered by JavaMail.</div>
        <span class="fc-badge">📩 Auto Email</span>
      </div>
      <div class="fc">
        <div class="fc-ico b">📊</div>
        <div class="fc-t">Admin Dashboard</div>
        <div class="fc-d">Complete system control — students, parents, buses, drivers, attendance logs and school information. Full CRUD with live statistics.</div>
        <span class="fc-badge">🎛️ Full Control</span>
      </div>
      <div class="fc">
        <div class="fc-ico o">🚌</div>
        <div class="fc-t">Driver Portal</div>
        <div class="fc-d">Dedicated login for drivers. See your assigned bus, scan QR codes via camera or image upload, view today's scan log and manage your profile.</div>
        <span class="fc-badge">👨‍✈️ Driver App</span>
      </div>
      <div class="fc">
        <div class="fc-ico p">👨‍👩‍👧</div>
        <div class="fc-t">Parent Portal</div>
        <div class="fc-d">Parents view their children's full attendance history, receive real-time alerts, contact school, and keep their profile updated at any time.</div>
        <span class="fc-badge">👁️ Live View</span>
      </div>
      <div class="fc">
        <div class="fc-ico r">🔒</div>
        <div class="fc-t">Secure &amp; Reliable</div>
        <div class="fc-d">OTP-based admin password reset via email, session-secured role portals, and Hibernate-backed MySQL storage you can always trust.</div>
        <span class="fc-badge">🛡️ OTP Protected</span>
      </div>
    </div>
  </div>
</section>

<!-- HOW IT WORKS -->
<section class="how-sec">
  <div class="sec-wrap">
    <div class="ani" style="text-align:center;">
      <div class="stag"><span>Simple Process</span></div>
      <h2 class="sec-title">Works in <span>4 Easy Steps</span></h2>
      <p class="sec-sub" style="margin:0 auto;">Student boards → Driver scans → System records → Parent notified. All within seconds.</p>
    </div>
    <div class="steps ani">
      <div class="step">
        <div style="position:relative;display:inline-block;">
          <div class="step-circle">🎒</div><div class="step-n">1</div>
        </div>
        <div class="step-t">Student Boards</div>
        <div class="step-d">Shows QR card at bus entry point</div>
      </div>
      <div class="step">
        <div style="position:relative;display:inline-block;">
          <div class="step-circle">📷</div><div class="step-n">2</div>
        </div>
        <div class="step-t">Driver Scans</div>
        <div class="step-d">Camera scan or upload QR image from mobile</div>
      </div>
      <div class="step">
        <div style="position:relative;display:inline-block;">
          <div class="step-circle">⚡</div><div class="step-n">3</div>
        </div>
        <div class="step-t">System Records</div>
        <div class="step-d">Attendance saved instantly with timestamp</div>
      </div>
      <div class="step">
        <div style="position:relative;display:inline-block;">
          <div class="step-circle">📧</div><div class="step-n">4</div>
        </div>
        <div class="step-t">Parent Notified</div>
        <div class="step-d">Automatic email alert sent to parent</div>
      </div>
    </div>
  </div>
</section>

<!-- STUDENT SAFETY -->
<section class="safety-sec" id="safety">
  <div class="sec-wrap">
    <div class="safety-header ani">
      <div>
        <div class="stag"><span>Student Safety</span></div>
        <h2 class="sec-title">Advanced <span>Safety Features</span></h2>
      </div>
      <p style="font-size:15px;color:var(--gray);max-width:320px;line-height:1.7;">Built with child safety as the top priority. Every feature protects students and gives parents complete peace of mind.</p>
    </div>
    <div class="safety-grid ani">
      <div class="sc s1"><span class="sc-ico">📍</span><div class="sc-t">Route Tracking</div><div class="sc-d">Every bus route is recorded in the system. Admin and parents always know which route the bus is operating on at all times.</div></div>
      <div class="sc s2"><span class="sc-ico">🔔</span><div class="sc-t">Instant Notifications</div><div class="sc-d">Parents receive an email the moment their child's QR is scanned — whether boarding or being dropped off. No delay whatsoever.</div></div>
      <div class="sc s3"><span class="sc-ico">🪪</span><div class="sc-t">Unique Student QR</div><div class="sc-d">Each student has a unique, non-duplicable QR code. Only their registered bus driver can process their attendance.</div></div>
      <div class="sc s4"><span class="sc-ico">🚨</span><div class="sc-t">Missed Scan Visibility</div><div class="sc-d">Admin can see which students were not scanned on any given day, enabling quick follow-up and safety checks.</div></div>
      <div class="sc s5"><span class="sc-ico">🔒</span><div class="sc-t">Role-Based Access</div><div class="sc-d">Drivers only see their own bus. Parents only see their own children. Data is completely isolated by role across all portals.</div></div>
      <div class="sc s6"><span class="sc-ico">📊</span><div class="sc-t">Full Attendance History</div><div class="sc-d">Complete boarding and drop-off history for every student, accessible to both parents and admin at any time.</div></div>
    </div>
  </div>
</section>

<!-- STATS BANNER -->
<div class="stats-banner">
  <div class="stats-inner">
    <div><span class="st-ico">🎒</span><span class="st-num">1200+</span><div class="st-lbl">Students Tracked Daily</div></div>
    <div><span class="st-ico">🚌</span><span class="st-num">45</span><div class="st-lbl">Buses Managed</div></div>
    <div><span class="st-ico">📧</span><span class="st-num">6000+</span><div class="st-lbl">Parent Alerts Sent</div></div>
    <div><span class="st-ico">👨‍👩‍👧</span><span class="st-num">950+</span><div class="st-lbl">Parents Connected</div></div>
  </div>
</div>

<!-- FEEDBACK / TESTIMONIALS -->
<section class="testi-sec" id="feedback">
  <div class="sec-wrap">
    <div class="testi-head ani">
      <div class="stag" style="margin:0 auto 16px;"><span>Parent Feedback</span></div>
      <h2 class="sec-title">What <span>Parents Are Saying</span></h2>
      <p class="sec-sub" style="margin:0 auto;">Real feedback from parents, drivers and staff who use SmartBus every single day.</p>
    </div>
  </div>
  <div class="slider-wrap">
    <div class="slider-track">
      <div class="tc"><div class="tc-stars">★★★★★</div><div class="tc-txt">"As a working parent I used to worry every morning. SmartBus changed everything — I get an email the moment my son boards the bus!"</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#92400e,#f59e0b);">S</div><div><div class="tc-name">Sunita Krishnan</div><div class="tc-role">Parent · Grade 5</div></div></div></div>
      <div class="tc"><div class="tc-stars">★★★★★</div><div class="tc-txt">"The Parent Portal is so easy. I check my daughter's full attendance any time. Alerts are instant — no more anxious phone calls to the school."</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#1e3a8a,#2563eb);">R</div><div><div class="tc-name">Rajesh Menon</div><div class="tc-role">Parent · Grade 3</div></div></div></div>
      <div class="tc"><div class="tc-stars">★★★★★</div><div class="tc-txt">"SmartBus is a game-changer for our school. The admin dashboard gives us complete visibility of all 45 buses. Highly recommended!"</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#6b21a8,#a855f7);">P</div><div><div class="tc-name">Priya Chandran</div><div class="tc-role">School Principal</div></div></div></div>
      <div class="tc"><div class="tc-stars">★★★★★</div><div class="tc-txt">"QR scanning is super fast! I scan each student in under 2 seconds. When parents send QR on WhatsApp, I just upload it directly — reads instantly!"</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#7f1d1d,#ef4444);">K</div><div><div class="tc-name">Karthik (BUS-07)</div><div class="tc-role">Driver · 2 Years</div></div></div></div>
      <div class="tc"><div class="tc-stars">★★★★☆</div><div class="tc-txt">"My son has special needs and knowing exactly when he's on the bus gives me tremendous relief every day. Notifications arrive in seconds."</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#14532d,#16a34a);">M</div><div><div class="tc-name">Meera Iyer</div><div class="tc-role">Parent · Grade 2</div></div></div></div>
      <div class="tc"><div class="tc-stars">★★★★★</div><div class="tc-txt">"Managing 1200 students across 45 buses was chaotic before. Now everything is automated — attendance, alerts, history. Admin panel is excellent."</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#0e7490,#22d3ee);">V</div><div><div class="tc-name">Vijay Kumar</div><div class="tc-role">Transport Coordinator</div></div></div></div>
      <div class="tc"><div class="tc-stars">★★★★★</div><div class="tc-txt">"The QR upload feature is brilliant. When my daughter forgets her card, I WhatsApp the QR image to the driver and he uploads it directly!"</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#581c87,#9333ea);">L</div><div><div class="tc-name">Lakshmi Nair</div><div class="tc-role">Parent · Grade 6</div></div></div></div>
      <div class="tc"><div class="tc-stars">★★★★★</div><div class="tc-txt">"As a teacher I love how SmartBus removed all manual attendance paperwork. Drivers scan QR codes, everything auto-saves. Admin sees full logs."</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#78350f,#d97706);">A</div><div><div class="tc-name">Anitha Devi</div><div class="tc-role">Class Teacher</div></div></div></div>
      <!-- Duplicated for infinite scroll -->
      <div class="tc"><div class="tc-stars">★★★★★</div><div class="tc-txt">"As a working parent I used to worry every morning. SmartBus changed everything — I get an email the moment my son boards the bus!"</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#92400e,#f59e0b);">S</div><div><div class="tc-name">Sunita Krishnan</div><div class="tc-role">Parent · Grade 5</div></div></div></div>
      <div class="tc"><div class="tc-stars">★★★★★</div><div class="tc-txt">"The Parent Portal is so easy. I check my daughter's full attendance any time. Alerts are instant — no more anxious phone calls to the school."</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#1e3a8a,#2563eb);">R</div><div><div class="tc-name">Rajesh Menon</div><div class="tc-role">Parent · Grade 3</div></div></div></div>
      <div class="tc"><div class="tc-stars">★★★★★</div><div class="tc-txt">"SmartBus is a game-changer for our school. The admin dashboard gives us complete visibility of all 45 buses. Highly recommended!"</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#6b21a8,#a855f7);">P</div><div><div class="tc-name">Priya Chandran</div><div class="tc-role">School Principal</div></div></div></div>
      <div class="tc"><div class="tc-stars">★★★★★</div><div class="tc-txt">"QR scanning is super fast! I scan each student in under 2 seconds. When parents send QR on WhatsApp, I just upload it directly — reads instantly!"</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#7f1d1d,#ef4444);">K</div><div><div class="tc-name">Karthik (BUS-07)</div><div class="tc-role">Driver · 2 Years</div></div></div></div>
      <div class="tc"><div class="tc-stars">★★★★☆</div><div class="tc-txt">"My son has special needs and knowing exactly when he's on the bus gives me tremendous relief every day. Notifications arrive in seconds."</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#14532d,#16a34a);">M</div><div><div class="tc-name">Meera Iyer</div><div class="tc-role">Parent · Grade 2</div></div></div></div>
      <div class="tc"><div class="tc-stars">★★★★★</div><div class="tc-txt">"Managing 1200 students across 45 buses was chaotic before. Now everything is automated — attendance, alerts, history. Admin panel is excellent."</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#0e7490,#22d3ee);">V</div><div><div class="tc-name">Vijay Kumar</div><div class="tc-role">Transport Coordinator</div></div></div></div>
      <div class="tc"><div class="tc-stars">★★★★★</div><div class="tc-txt">"The QR upload feature is brilliant. When my daughter forgets her card, I WhatsApp the QR image to the driver and he uploads it directly!"</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#581c87,#9333ea);">L</div><div><div class="tc-name">Lakshmi Nair</div><div class="tc-role">Parent · Grade 6</div></div></div></div>
      <div class="tc"><div class="tc-stars">★★★★★</div><div class="tc-txt">"As a teacher I love how SmartBus removed all manual attendance paperwork. Drivers scan QR codes, everything auto-saves. Admin sees full logs."</div><div class="tc-auth"><div class="tc-av" style="background:linear-gradient(135deg,#78350f,#d97706);">A</div><div><div class="tc-name">Anitha Devi</div><div class="tc-role">Class Teacher</div></div></div></div>
    </div>
  </div>
</section>

<!-- CTA -->
<section class="cta-sec">
  <div class="cta-box ani">
    <h2>Ready to Make Every Journey<br><span>Safe &amp; Smart?</span></h2>
    <p>Sign in to your portal — Admin, Driver, or Parent. One unified system for the entire school.</p>
    <div class="cta-btns">
      <a href="${pageContext.request.contextPath}/login" class="btn-cta-p">🚀 Sign In Now</a>
      <a href="${pageContext.request.contextPath}/admin/login" class="btn-cta-s">🛡️ Admin Access</a>
    </div>
  </div>
</section>

<!-- FOOTER -->
<footer>
  <div style="max-width:1200px;margin:0 auto;">
    <div class="ft-grid">
      <div class="ft-brand"><h3>Smart<span>Bus</span></h3><p>A real-time QR-based school bus attendance and parent alert system for safe and transparent school transportation.</p></div>
      <div class="ft-col"><h4>Portals</h4><a href="${pageContext.request.contextPath}/admin/login">Admin Login</a><a href="${pageContext.request.contextPath}/login">Driver Login</a><a href="${pageContext.request.contextPath}/login">Parent Login</a></div>
      <div class="ft-col"><h4>Features</h4><a href="#features">QR Scanning</a><a href="#features">Parent Alerts</a><a href="#safety">Student Safety</a><a href="#features">Bus Management</a></div>
      <div class="ft-col"><h4>School</h4><a href="#about">About Us</a><a href="#feedback">Feedback</a><a href="#safety">Safety Policy</a><a href="${pageContext.request.contextPath}/admin/login">Admin Panel</a></div>
    </div>
    <div class="ft-bottom">
      <p>© 2025 SmartBus · School Transportation Management System</p>
      <a href="${pageContext.request.contextPath}/admin/login" class="ft-admin">🔒 Admin Portal</a>
    </div>
  </div>
</footer>

<script>
// Navbar scroll
window.addEventListener('scroll',function(){
  document.getElementById('mainNav').classList.toggle('scrolled', window.scrollY > 50);
});

// Scroll animate — only hide after JS confirmed working
document.body.classList.add('js-loaded');
var obs = new IntersectionObserver(function(entries){
  entries.forEach(function(e){ if(e.isIntersecting) e.target.classList.add('show'); });
}, { threshold: 0.08 });
document.querySelectorAll('.ani').forEach(function(el){ obs.observe(el); });
</script>
</body>
</html>
