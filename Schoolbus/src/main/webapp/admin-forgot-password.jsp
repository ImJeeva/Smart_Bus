<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<title>Forgot Password - SmartBus Admin</title>
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%23ffc107'/><text y='46' x='6' font-size='42'>🚌</text></svg>">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'Poppins',sans-serif;background:#0a0a1a;color:#fff;min-height:100vh;display:flex;align-items:center;justify-content:center;overflow:hidden;}

/* Background */
.bg-orb{position:fixed;border-radius:50%;filter:blur(90px);opacity:0.1;animation:orbFloat 8s ease-in-out infinite;}
.bg-orb.o1{width:500px;height:500px;background:#ffc107;top:-150px;right:-150px;}
.bg-orb.o2{width:350px;height:350px;background:#ff6b00;bottom:-100px;left:-100px;animation-delay:4s;}
@keyframes orbFloat{0%,100%{transform:translate(0,0);}50%{transform:translate(15px,-15px);}}

/* Steps indicator */
.steps-bar{position:fixed;top:0;left:0;right:0;padding:18px 32px;display:flex;align-items:center;justify-content:center;gap:0;z-index:10;background:rgba(0,0,0,0.3);backdrop-filter:blur(10px);}
.step-item{display:flex;align-items:center;gap:10px;}
.step-circle{width:34px;height:34px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:13px;font-weight:800;border:2px solid rgba(255,255,255,0.1);color:rgba(255,255,255,0.3);transition:all 0.4s;}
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

/* Icon */
.icon-wrap{text-align:center;margin-bottom:28px;}
.icon-box{width:72px;height:72px;background:linear-gradient(135deg,#ffc107,#ff6b00);border-radius:22px;display:inline-flex;align-items:center;justify-content:center;font-size:34px;box-shadow:0 12px 32px rgba(255,193,7,0.4);animation:iconBounce 2s ease-in-out infinite;}
@keyframes iconBounce{0%,100%{transform:translateY(0);}50%{transform:translateY(-6px);}}
.card-title{font-size:22px;font-weight:800;color:#fff;margin-top:14px;}
.card-sub{font-size:13px;color:rgba(255,255,255,0.4);margin-top:6px;line-height:1.6;}

/* Alerts */
.alert{border-radius:13px;padding:13px 16px;font-size:13px;margin-bottom:20px;display:flex;align-items:flex-start;gap:10px;animation:slideIn 0.3s ease;}
@keyframes slideIn{from{opacity:0;transform:translateY(-8px);}to{opacity:1;transform:translateY(0);}}
.alert-error{background:rgba(239,68,68,0.1);border:1px solid rgba(239,68,68,0.3);color:#fca5a5;}
.alert-success{background:rgba(34,197,94,0.1);border:1px solid rgba(34,197,94,0.3);color:#4ade80;}

/* Form */
.form-group{margin-bottom:20px;}
.form-group label{display:block;font-size:11px;font-weight:700;color:rgba(255,255,255,0.45);text-transform:uppercase;letter-spacing:1.5px;margin-bottom:9px;}
.input-wrap{position:relative;}
.input-wrap input{width:100%;padding:14px 16px 14px 46px;background:rgba(255,255,255,0.05);border:1.5px solid rgba(255,255,255,0.08);border-radius:13px;color:#fff;font-size:14px;font-family:'Poppins',sans-serif;outline:none;transition:all 0.3s;}
.input-wrap input::placeholder{color:rgba(255,255,255,0.2);}
.input-wrap input:focus{border-color:rgba(255,193,7,0.5);background:rgba(255,193,7,0.05);box-shadow:0 0 0 4px rgba(255,193,7,0.08);}
.input-icon{position:absolute;left:15px;top:50%;transform:translateY(-50%);font-size:17px;}

/* Buttons */
.btn-primary{width:100%;padding:14px;background:linear-gradient(135deg,#ffc107,#ff6b00);border:none;border-radius:13px;color:#1a0a00;font-size:14px;font-weight:800;font-family:'Poppins',sans-serif;cursor:pointer;transition:all 0.3s;box-shadow:0 8px 24px rgba(255,193,7,0.35);position:relative;overflow:hidden;letter-spacing:0.5px;}
.btn-primary::before{content:'';position:absolute;top:0;left:-100%;width:100%;height:100%;background:linear-gradient(90deg,transparent,rgba(255,255,255,0.15),transparent);transition:left 0.4s;}
.btn-primary:hover::before{left:100%;}
.btn-primary:hover{transform:translateY(-3px);box-shadow:0 12px 30px rgba(255,193,7,0.5);}
.btn-primary:disabled{opacity:0.6;cursor:not-allowed;transform:none;}

/* OTP sent success state */
.otp-sent-box{background:rgba(34,197,94,0.07);border:1px solid rgba(34,197,94,0.2);border-radius:14px;padding:18px 20px;margin-bottom:20px;text-align:center;}
.otp-sent-icon{font-size:36px;margin-bottom:8px;}
.otp-sent-title{font-size:15px;font-weight:700;color:#4ade80;margin-bottom:4px;}
.otp-sent-sub{font-size:12px;color:rgba(255,255,255,0.4);line-height:1.6;}

.verify-btn{display:block;width:100%;padding:14px;background:linear-gradient(135deg,#22c55e,#16a34a);border:none;border-radius:13px;color:#fff;font-size:14px;font-weight:800;font-family:'Poppins',sans-serif;cursor:pointer;text-decoration:none;text-align:center;transition:all 0.3s;box-shadow:0 8px 24px rgba(34,197,94,0.35);margin-top:14px;}
.verify-btn:hover{transform:translateY(-3px);box-shadow:0 12px 30px rgba(34,197,94,0.5);}

/* Back link */
.back-link{display:flex;align-items:center;justify-content:center;gap:6px;margin-top:22px;color:rgba(255,255,255,0.3);font-size:13px;text-decoration:none;transition:color 0.2s;}
.back-link:hover{color:rgba(255,193,7,0.8);}
</style>
</head>
<body>

<div class="bg-orb o1"></div>
<div class="bg-orb o2"></div>

<!-- Steps bar -->
<div class="steps-bar">
  <div class="step-item">
    <div class="step-circle active">1</div>
    <span class="step-label active">Email</span>
  </div>
  <div class="step-line"></div>
  <div class="step-item">
    <div class="step-circle">2</div>
    <span class="step-label">OTP</span>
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
      <div class="icon-box">🔑</div>
      <div class="card-title">Forgot Password?</div>
      <div class="card-sub">Enter your admin email and we'll send you a 6-digit OTP to reset your password.</div>
    </div>

    <c:if test="${not empty error}">
      <div class="alert alert-error">⚠️ ${error}</div>
    </c:if>

    <c:choose>
      <c:when test="${otpSent}">
        <!-- OTP Sent success state -->
        <div class="otp-sent-box">
          <div class="otp-sent-icon">📧</div>
          <div class="otp-sent-title">OTP Sent Successfully!</div>
          <div class="otp-sent-sub">${success}<br/>Check your inbox and enter the 6-digit OTP on the next step.</div>
        </div>
        <a href="${pageContext.request.contextPath}/admin/verify-otp" class="verify-btn">🔐 Enter OTP →</a>
      </c:when>
      <c:otherwise>
        <!-- Email form -->
        <form action="${pageContext.request.contextPath}/admin/forgot-password" method="post">
          <div class="form-group">
            <label>📧 Admin Email Address</label>
            <div class="input-wrap">
              <span class="input-icon">✉️</span>
              <input type="email" name="email" placeholder="Enter admin email" required autofocus/>
            </div>
          </div>
          <button type="submit" class="btn-primary">📤 Send OTP to Email</button>
        </form>
      </c:otherwise>
    </c:choose>

    <a href="${pageContext.request.contextPath}/admin/login" class="back-link">← Back to Login</a>
  </div>
</div>

</body>
</html>
