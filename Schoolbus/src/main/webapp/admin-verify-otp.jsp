<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<title>Verify OTP - SmartBus Admin</title>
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
.icon-box{width:72px;height:72px;background:linear-gradient(135deg,#ffc107,#ff6b00);border-radius:22px;display:inline-flex;align-items:center;justify-content:center;font-size:34px;box-shadow:0 12px 32px rgba(255,193,7,0.4);animation:iconBounce 2s ease-in-out infinite;}
@keyframes iconBounce{0%,100%{transform:translateY(0);}50%{transform:translateY(-6px);}}
.card-title{font-size:22px;font-weight:800;color:#fff;margin-top:14px;}
.card-sub{font-size:13px;color:rgba(255,255,255,0.4);margin-top:6px;line-height:1.6;}

/* Countdown timer */
.timer-wrap{text-align:center;margin-bottom:24px;}
.timer-circle{width:80px;height:80px;border-radius:50%;background:rgba(255,193,7,0.08);border:3px solid rgba(255,193,7,0.3);display:inline-flex;flex-direction:column;align-items:center;justify-content:center;position:relative;margin-bottom:8px;}
.timer-circle svg{position:absolute;top:-3px;left:-3px;width:86px;height:86px;transform:rotate(-90deg);}
.timer-circle circle{fill:none;stroke:#ffc107;stroke-width:3;stroke-linecap:round;stroke-dasharray:251;stroke-dashoffset:0;transition:stroke-dashoffset 1s linear;}
.timer-num{font-size:20px;font-weight:900;color:#ffc107;line-height:1;position:relative;z-index:1;}
.timer-unit{font-size:9px;color:rgba(255,193,7,0.6);text-transform:uppercase;letter-spacing:1px;position:relative;z-index:1;}
.timer-label{font-size:12px;color:rgba(255,255,255,0.4);}
.timer-expired{font-size:13px;color:#fc8181;font-weight:600;}

/* Alerts */
.alert{border-radius:13px;padding:13px 16px;font-size:13px;margin-bottom:20px;display:flex;align-items:flex-start;gap:10px;animation:slideIn 0.3s ease;}
@keyframes slideIn{from{opacity:0;transform:translateY(-8px);}to{opacity:1;transform:translateY(0);}}
.alert-error{background:rgba(239,68,68,0.1);border:1px solid rgba(239,68,68,0.3);color:#fca5a5;}

/* OTP input boxes */
.otp-group{display:flex;gap:10px;justify-content:center;margin:24px 0;}
.otp-box{width:52px;height:62px;background:rgba(255,255,255,0.05);border:2px solid rgba(255,255,255,0.1);border-radius:14px;text-align:center;font-size:24px;font-weight:800;color:#fff;font-family:'Poppins',sans-serif;outline:none;transition:all 0.3s;caret-color:transparent;}
.otp-box:focus{border-color:#ffc107;background:rgba(255,193,7,0.08);box-shadow:0 0 0 4px rgba(255,193,7,0.1);transform:translateY(-3px);}
.otp-box.filled{border-color:rgba(255,193,7,0.4);background:rgba(255,193,7,0.06);}
.otp-box.error-box{border-color:rgba(239,68,68,0.5);background:rgba(239,68,68,0.05);animation:shake 0.3s ease;}
@keyframes shake{0%,100%{transform:translateX(0);}25%{transform:translateX(-4px);}75%{transform:translateX(4px);}}

/* Hidden real input */
#otpReal{position:absolute;opacity:0;width:0;height:0;}

/* Submit button */
.btn-primary{width:100%;padding:14px;background:linear-gradient(135deg,#ffc107,#ff6b00);border:none;border-radius:13px;color:#1a0a00;font-size:14px;font-weight:800;font-family:'Poppins',sans-serif;cursor:pointer;transition:all 0.3s;box-shadow:0 8px 24px rgba(255,193,7,0.35);letter-spacing:0.5px;}
.btn-primary:hover{transform:translateY(-3px);box-shadow:0 12px 30px rgba(255,193,7,0.5);}
.btn-primary:disabled{opacity:0.4;cursor:not-allowed;transform:none;}

/* Resend */
.resend-row{text-align:center;margin-top:16px;font-size:13px;color:rgba(255,255,255,0.35);}
.resend-link{color:#ffc107;text-decoration:none;font-weight:600;transition:all 0.2s;}
.resend-link:hover{color:#fff;}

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
    <div class="step-circle active">2</div>
    <span class="step-label active">OTP</span>
  </div>
  <div class="step-line"></div>
  <div class="step-item">
    <div class="step-circle">3</div>
    <span class="step-label">Reset</span>
  </div>
</div>

<div class="card-wrap">
  <div class="card">

    <div class="icon-wrap">
      <div class="icon-box">🔐</div>
      <div class="card-title">Enter OTP</div>
      <div class="card-sub">A 6-digit OTP has been sent to your admin email. Enter it below before it expires.</div>
    </div>

    <!-- Countdown timer -->
    <div class="timer-wrap">
      <div class="timer-circle">
        <svg viewBox="0 0 86 86">
          <circle cx="43" cy="43" r="40" id="timerRing"/>
        </svg>
        <div class="timer-num" id="timerNum">05:00</div>
      </div>
      <div class="timer-label" id="timerLabel">OTP expires in</div>
    </div>

    <c:if test="${not empty error}">
      <div class="alert alert-error" id="errorAlert">⚠️ ${error}</div>
    </c:if>

    <!-- OTP Form -->
    <form action="${pageContext.request.contextPath}/admin/verify-otp" method="post" id="otpForm">
      <input type="hidden" name="otp" id="otpReal"/>

      <!-- 6 visual boxes -->
      <div class="otp-group">
        <input class="otp-box" id="b0" maxlength="1" inputmode="numeric" pattern="[0-9]" autocomplete="off"/>
        <input class="otp-box" id="b1" maxlength="1" inputmode="numeric" pattern="[0-9]" autocomplete="off"/>
        <input class="otp-box" id="b2" maxlength="1" inputmode="numeric" pattern="[0-9]" autocomplete="off"/>
        <input class="otp-box" id="b3" maxlength="1" inputmode="numeric" pattern="[0-9]" autocomplete="off"/>
        <input class="otp-box" id="b4" maxlength="1" inputmode="numeric" pattern="[0-9]" autocomplete="off"/>
        <input class="otp-box" id="b5" maxlength="1" inputmode="numeric" pattern="[0-9]" autocomplete="off"/>
      </div>

      <button type="submit" class="btn-primary" id="verifyBtn" disabled>🔓 Verify OTP</button>
    </form>

    <div class="resend-row">
      Didn't receive? <a href="${pageContext.request.contextPath}/admin/forgot-password" class="resend-link">Resend OTP</a>
    </div>

    <a href="${pageContext.request.contextPath}/admin/login" class="back-link">← Back to Login</a>
  </div>
</div>

<script>
// ===== OTP BOX LOGIC =====
var boxes = [document.getElementById('b0'),document.getElementById('b1'),document.getElementById('b2'),
             document.getElementById('b3'),document.getElementById('b4'),document.getElementById('b5')];
var realInput  = document.getElementById('otpReal');
var verifyBtn  = document.getElementById('verifyBtn');

boxes.forEach(function(box, idx) {
  box.addEventListener('input', function() {
    // Only allow digits
    this.value = this.value.replace(/[^0-9]/g, '');
    if (this.value) {
      this.classList.add('filled');
      if (idx < 5) boxes[idx + 1].focus();
    } else {
      this.classList.remove('filled');
    }
    syncOtp();
  });

  box.addEventListener('keydown', function(e) {
    if (e.key === 'Backspace' && !this.value && idx > 0) {
      boxes[idx - 1].focus();
      boxes[idx - 1].value = '';
      boxes[idx - 1].classList.remove('filled');
      syncOtp();
    }
    // Allow paste
    if (e.key === 'v' && (e.ctrlKey || e.metaKey)) return;
  });

  // Handle paste on any box
  box.addEventListener('paste', function(e) {
    e.preventDefault();
    var pasted = (e.clipboardData || window.clipboardData).getData('text').replace(/[^0-9]/g,'').slice(0,6);
    pasted.split('').forEach(function(ch, i) {
      if (boxes[i]) { boxes[i].value = ch; boxes[i].classList.add('filled'); }
    });
    if (boxes[Math.min(pasted.length, 5)]) boxes[Math.min(pasted.length, 5)].focus();
    syncOtp();
  });
});

function syncOtp() {
  var val = boxes.map(function(b){ return b.value; }).join('');
  realInput.value = val;
  verifyBtn.disabled = val.length < 6;
  if (val.length === 6) verifyBtn.style.background = 'linear-gradient(135deg,#22c55e,#16a34a)';
  else verifyBtn.style.background = '';
}

// Auto-focus first box
boxes[0].focus();

// Shake on error
<c:if test="${not empty error}">
  boxes.forEach(function(b){ b.classList.add('error-box'); b.value=''; b.classList.remove('filled'); });
  setTimeout(function(){ boxes.forEach(function(b){ b.classList.remove('error-box'); }); boxes[0].focus(); }, 500);
</c:if>

// ===== COUNTDOWN TIMER (5 minutes = 300 seconds) =====
var totalSecs   = 300;
var remaining   = totalSecs;
var ring        = document.getElementById('timerRing');
var timerNum    = document.getElementById('timerNum');
var timerLabel  = document.getElementById('timerLabel');
var circumference = 2 * Math.PI * 40; // ≈ 251.3

ring.style.strokeDasharray  = circumference;
ring.style.strokeDashoffset = 0;

var countdown = setInterval(function() {
  remaining--;
  var mins = Math.floor(remaining / 60);
  var secs = remaining % 60;
  timerNum.textContent = (mins < 10 ? '0' : '') + mins + ':' + (secs < 10 ? '0' : '') + secs;

  // Update ring
  var offset = circumference * (1 - remaining / totalSecs);
  ring.style.strokeDashoffset = offset;

  // Color change as time runs out
  if (remaining <= 60) {
    ring.style.stroke    = '#fc8181';
    timerNum.style.color = '#fc8181';
  } else if (remaining <= 120) {
    ring.style.stroke    = '#fbbf24';
    timerNum.style.color = '#fbbf24';
  }

  if (remaining <= 0) {
    clearInterval(countdown);
    timerNum.textContent = '00:00';
    timerLabel.innerHTML = '<span class="timer-expired">⏰ OTP Expired! Please resend.</span>';
    verifyBtn.disabled   = true;
    verifyBtn.textContent = '⏰ OTP Expired';
    boxes.forEach(function(b){ b.disabled = true; b.style.opacity = '0.4'; });
  }
}, 1000);
</script>
</body>
</html>
