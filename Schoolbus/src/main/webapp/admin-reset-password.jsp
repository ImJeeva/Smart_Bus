<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<title>Reset Password - SmartBus Admin</title>
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%23ffc107'/><text y='46' x='6' font-size='42'>🚌</text></svg>">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'Poppins',sans-serif;background:#0a0a1a;color:#fff;min-height:100vh;display:flex;align-items:center;justify-content:center;overflow:hidden;}

.bg-orb{position:fixed;border-radius:50%;filter:blur(90px);opacity:0.1;animation:orbFloat 8s ease-in-out infinite;}
.bg-orb.o1{width:500px;height:500px;background:#ffc107;top:-150px;right:-150px;}
.bg-orb.o2{width:350px;height:350px;background:#ff6b00;bottom:-100px;left:-100px;animation-delay:4s;}
@keyframes orbFloat{0%,100%{transform:translate(0,0);}50%{transform:translate(15px,-15px);}}

/* Steps */
.steps-bar{position:fixed;top:0;left:0;right:0;padding:18px 32px;display:flex;align-items:center;justify-content:center;gap:0;z-index:10;background:rgba(0,0,0,0.3);backdrop-filter:blur(10px);}
.step-item{display:flex;align-items:center;gap:10px;}
.step-circle{width:34px;height:34px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:13px;font-weight:800;border:2px solid rgba(255,255,255,0.1);color:rgba(255,255,255,0.3);}
.step-circle.active{background:linear-gradient(135deg,#ffc107,#ff6b00);border-color:#ffc107;color:#1a0a00;box-shadow:0 0 20px rgba(255,193,7,0.5);}
.step-circle.done{background:rgba(72,187,120,0.2);border-color:#48bb78;color:#68d391;}
.step-label{font-size:12px;font-weight:600;color:rgba(255,255,255,0.3);}
.step-label.active{color:#ffc107;}
.step-label.done{color:#68d391;}
.step-line{width:60px;height:2px;background:rgba(255,255,255,0.1);margin:0 8px;}
.step-line.done{background:rgba(72,187,120,0.4);}

/* Card */
.card-wrap{position:relative;z-index:5;width:100%;max-width:440px;padding:20px;margin-top:40px;}
.card{background:rgba(15,15,30,0.85);border:1px solid rgba(255,193,7,0.15);border-radius:26px;padding:42px 38px;backdrop-filter:blur(20px);box-shadow:0 30px 80px rgba(0,0,0,0.6);animation:cardIn 0.5s ease;}
@keyframes cardIn{from{opacity:0;transform:translateY(20px);}to{opacity:1;transform:translateY(0);}}

.icon-wrap{text-align:center;margin-bottom:28px;}
.icon-box{width:72px;height:72px;background:linear-gradient(135deg,#22c55e,#16a34a);border-radius:22px;display:inline-flex;align-items:center;justify-content:center;font-size:34px;box-shadow:0 12px 32px rgba(34,197,94,0.4);animation:iconBounce 2s ease-in-out infinite;}
@keyframes iconBounce{0%,100%{transform:translateY(0);}50%{transform:translateY(-6px);}}
.card-title{font-size:22px;font-weight:800;color:#fff;margin-top:14px;}
.card-sub{font-size:13px;color:rgba(255,255,255,0.4);margin-top:6px;}

.alert{border-radius:13px;padding:13px 16px;font-size:13px;margin-bottom:20px;display:flex;align-items:flex-start;gap:10px;}
.alert-error{background:rgba(239,68,68,0.1);border:1px solid rgba(239,68,68,0.3);color:#fca5a5;}

.form-group{margin-bottom:18px;}
.form-group label{display:block;font-size:11px;font-weight:700;color:rgba(255,255,255,0.45);text-transform:uppercase;letter-spacing:1.5px;margin-bottom:9px;}
.input-wrap{position:relative;}
.input-wrap input{width:100%;padding:14px 46px 14px 46px;background:rgba(255,255,255,0.05);border:1.5px solid rgba(255,255,255,0.08);border-radius:13px;color:#fff;font-size:14px;font-family:'Poppins',sans-serif;outline:none;transition:all 0.3s;}
.input-wrap input::placeholder{color:rgba(255,255,255,0.2);}
.input-wrap input:focus{border-color:rgba(255,193,7,0.5);background:rgba(255,193,7,0.05);box-shadow:0 0 0 4px rgba(255,193,7,0.08);}
.input-wrap input.match{border-color:rgba(34,197,94,0.5);}
.input-wrap input.no-match{border-color:rgba(239,68,68,0.4);}
.input-icon{position:absolute;left:15px;top:50%;transform:translateY(-50%);font-size:17px;}
.eye-toggle{position:absolute;right:14px;top:50%;transform:translateY(-50%);font-size:17px;cursor:pointer;opacity:0.5;transition:opacity 0.2s;}
.eye-toggle:hover{opacity:1;}

/* Password strength */
.strength-wrap{margin-top:8px;}
.strength-bars{display:flex;gap:4px;margin-bottom:5px;}
.s-bar{flex:1;height:4px;border-radius:4px;background:rgba(255,255,255,0.08);transition:background 0.3s;}
.strength-label{font-size:11px;color:rgba(255,255,255,0.35);transition:color 0.3s;}

/* Requirements */
.req-list{margin-top:10px;display:grid;grid-template-columns:1fr 1fr;gap:4px;}
.req-item{display:flex;align-items:center;gap:6px;font-size:11px;color:rgba(255,255,255,0.3);transition:color 0.3s;}
.req-item.met{color:#4ade80;}
.req-dot{width:6px;height:6px;border-radius:50%;background:rgba(255,255,255,0.15);flex-shrink:0;transition:background 0.3s;}
.req-item.met .req-dot{background:#22c55e;}

/* Match indicator */
.match-msg{font-size:11px;margin-top:6px;transition:all 0.3s;}
.match-msg.ok{color:#4ade80;}
.match-msg.no{color:#fc8181;}

.btn-reset{width:100%;padding:14px;background:linear-gradient(135deg,#22c55e,#16a34a);border:none;border-radius:13px;color:#fff;font-size:14px;font-weight:800;font-family:'Poppins',sans-serif;cursor:pointer;transition:all 0.3s;box-shadow:0 8px 24px rgba(34,197,94,0.35);letter-spacing:0.5px;margin-top:6px;}
.btn-reset:hover{transform:translateY(-3px);box-shadow:0 12px 30px rgba(34,197,94,0.5);}
.btn-reset:disabled{opacity:0.4;cursor:not-allowed;transform:none;}

.back-link{display:flex;align-items:center;justify-content:center;gap:6px;margin-top:20px;color:rgba(255,255,255,0.3);font-size:13px;text-decoration:none;transition:color 0.2s;}
.back-link:hover{color:rgba(255,193,7,0.8);}
</style>
</head>
<body>

<div class="bg-orb o1"></div>
<div class="bg-orb o2"></div>

<!-- Steps -->
<div class="steps-bar">
  <div class="step-item">
    <div class="step-circle done">✓</div>
    <span class="step-label done">Email</span>
  </div>
  <div class="step-line done"></div>
  <div class="step-item">
    <div class="step-circle done">✓</div>
    <span class="step-label done">OTP</span>
  </div>
  <div class="step-line done"></div>
  <div class="step-item">
    <div class="step-circle active">3</div>
    <span class="step-label active">Reset</span>
  </div>
</div>

<div class="card-wrap">
  <div class="card">

    <div class="icon-wrap">
      <div class="icon-box">🛡️</div>
      <div class="card-title">Set New Password</div>
      <div class="card-sub">Create a strong new password for your admin account.</div>
    </div>

    <c:if test="${not empty error}">
      <div class="alert alert-error">⚠️ ${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/admin/reset-password" method="post" id="resetForm">

      <!-- New password -->
      <div class="form-group">
        <label>🔒 New Password</label>
        <div class="input-wrap">
          <span class="input-icon">🔑</span>
          <input type="password" name="newPassword" id="newPwd" placeholder="Enter new password" required oninput="checkStrength(this.value); checkMatch();"/>
          <span class="eye-toggle" onclick="toggleEye('newPwd',this)">👁️</span>
        </div>

        <!-- Strength bars -->
        <div class="strength-wrap">
          <div class="strength-bars">
            <div class="s-bar" id="sb1"></div>
            <div class="s-bar" id="sb2"></div>
            <div class="s-bar" id="sb3"></div>
            <div class="s-bar" id="sb4"></div>
          </div>
          <span class="strength-label" id="strengthLabel">Enter a password</span>
        </div>

        <!-- Requirements -->
        <div class="req-list">
          <div class="req-item" id="req-len"><div class="req-dot"></div>Min 6 characters</div>
          <div class="req-item" id="req-upper"><div class="req-dot"></div>Uppercase letter</div>
          <div class="req-item" id="req-num"><div class="req-dot"></div>One number</div>
          <div class="req-item" id="req-special"><div class="req-dot"></div>Special character</div>
        </div>
      </div>

      <!-- Confirm password -->
      <div class="form-group">
        <label>🔒 Confirm Password</label>
        <div class="input-wrap">
          <span class="input-icon">🔑</span>
          <input type="password" name="confirmPassword" id="confirmPwd" placeholder="Re-enter new password" required oninput="checkMatch()"/>
          <span class="eye-toggle" onclick="toggleEye('confirmPwd',this)">👁️</span>
        </div>
        <div class="match-msg" id="matchMsg"></div>
      </div>

      <button type="submit" class="btn-reset" id="resetBtn" disabled>🔐 Reset Password</button>
    </form>

    <a href="${pageContext.request.contextPath}/admin/login" class="back-link">← Back to Login</a>
  </div>
</div>

<script>
var resetBtn = document.getElementById('resetBtn');

function toggleEye(inputId, icon) {
  var inp = document.getElementById(inputId);
  if (inp.type === 'password') { inp.type = 'text'; icon.textContent = '🙈'; }
  else { inp.type = 'password'; icon.textContent = '👁️'; }
}

function checkStrength(val) {
  var bars   = [document.getElementById('sb1'),document.getElementById('sb2'),document.getElementById('sb3'),document.getElementById('sb4')];
  var label  = document.getElementById('strengthLabel');
  var score  = 0;

  var hasLen     = val.length >= 6;
  var hasUpper   = /[A-Z]/.test(val);
  var hasNum     = /[0-9]/.test(val);
  var hasSpecial = /[^A-Za-z0-9]/.test(val);

  toggleReq('req-len',     hasLen);
  toggleReq('req-upper',   hasUpper);
  toggleReq('req-num',     hasNum);
  toggleReq('req-special', hasSpecial);

  if (hasLen)     score++;
  if (hasUpper)   score++;
  if (hasNum)     score++;
  if (hasSpecial) score++;

  var colors = ['','#fc8181','#fbbf24','#4ade80','#22c55e'];
  var labels = ['','Weak','Fair','Good','Strong 💪'];
  bars.forEach(function(b, i) {
    b.style.background = i < score ? colors[score] : 'rgba(255,255,255,0.08)';
  });
  label.textContent  = val.length ? labels[score] : 'Enter a password';
  label.style.color  = colors[score] || 'rgba(255,255,255,0.35)';
  updateSubmitBtn();
}

function toggleReq(id, met) {
  var el = document.getElementById(id);
  if (met) el.classList.add('met'); else el.classList.remove('met');
}

function checkMatch() {
  var p1  = document.getElementById('newPwd').value;
  var p2  = document.getElementById('confirmPwd').value;
  var msg = document.getElementById('matchMsg');
  var c   = document.getElementById('confirmPwd');
  if (!p2) { msg.textContent=''; c.className=''; return; }
  if (p1 === p2) {
    msg.textContent = '✅ Passwords match!';
    msg.className   = 'match-msg ok';
    c.classList.add('match'); c.classList.remove('no-match');
  } else {
    msg.textContent = '❌ Passwords do not match';
    msg.className   = 'match-msg no';
    c.classList.add('no-match'); c.classList.remove('match');
  }
  updateSubmitBtn();
}

function updateSubmitBtn() {
  var p1 = document.getElementById('newPwd').value;
  var p2 = document.getElementById('confirmPwd').value;
  resetBtn.disabled = !(p1.length >= 6 && p1 === p2);
}
</script>
</body>
</html>
