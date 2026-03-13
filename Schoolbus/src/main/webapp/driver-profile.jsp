<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<title>My Profile - SmartBus Driver</title>
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%23ffc107'/><text y='46' x='6' font-size='42'>🚌</text></svg>">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'Poppins',sans-serif;background:#0a0f0a;color:#fff;display:flex;min-height:100vh;}
.sidebar{width:260px;min-height:100vh;background:linear-gradient(180deg,#050f05 0%,#0a1f0a 60%,#050f05 100%);border-right:1px solid rgba(34,197,94,0.12);display:flex;flex-direction:column;position:fixed;top:0;left:0;height:100vh;z-index:100;}
.sb-brand{padding:28px 24px 20px;border-bottom:1px solid rgba(34,197,94,0.1);}
.sb-logo{width:52px;height:52px;background:linear-gradient(135deg,#22c55e,#16a34a);border-radius:16px;display:flex;align-items:center;justify-content:center;font-size:26px;margin-bottom:12px;box-shadow:0 8px 24px rgba(34,197,94,0.4);animation:logoBounce 2s ease-in-out infinite;}
@keyframes logoBounce{0%,100%{transform:translateY(0);}50%{transform:translateY(-5px);}}
.sb-title{font-size:22px;font-weight:900;letter-spacing:2px;background:linear-gradient(135deg,#22c55e,#fff);-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;}
.sb-sub{font-size:10px;color:rgba(255,255,255,0.3);letter-spacing:3px;text-transform:uppercase;margin-top:2px;}
.sb-driver{margin:16px;background:rgba(34,197,94,0.07);border:1px solid rgba(34,197,94,0.15);border-radius:14px;padding:14px 16px;display:flex;align-items:center;gap:12px;}
.sb-driver-avatar{width:42px;height:42px;background:linear-gradient(135deg,#22c55e,#16a34a);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:20px;flex-shrink:0;}
.sb-driver-name{font-size:13px;font-weight:700;color:#fff;}
.sb-driver-role{font-size:10px;color:rgba(34,197,94,0.7);text-transform:uppercase;letter-spacing:1px;}
.sb-menu{flex:1;padding:16px 0;overflow-y:auto;}
.sb-section{padding:8px 24px 4px;font-size:9px;font-weight:700;letter-spacing:2px;text-transform:uppercase;color:rgba(34,197,94,0.4);}
.sb-item{display:flex;align-items:center;gap:14px;padding:13px 24px;color:rgba(255,255,255,0.5);text-decoration:none;font-size:13px;font-weight:500;transition:all 0.3s;border-left:3px solid transparent;position:relative;overflow:hidden;}
.sb-item::before{content:'';position:absolute;inset:0;background:linear-gradient(90deg,rgba(34,197,94,0.1),transparent);opacity:0;transition:opacity 0.3s;}
.sb-item:hover::before,.sb-item.active::before{opacity:1;}
.sb-item:hover,.sb-item.active{color:#4ade80;border-left-color:#22c55e;}
.sb-item.active{color:#fff;background:rgba(34,197,94,0.1);}
.sb-ico{font-size:20px;width:26px;text-align:center;flex-shrink:0;}
.sb-footer{padding:20px 24px;border-top:1px solid rgba(34,197,94,0.1);}
.sb-logout{display:flex;align-items:center;gap:8px;color:rgba(255,100,100,0.7);text-decoration:none;font-size:13px;font-weight:500;padding:10px 14px;border-radius:10px;border:1px solid rgba(255,100,100,0.2);transition:all 0.3s;justify-content:center;}
.sb-logout:hover{color:#ff6b6b;border-color:rgba(255,100,100,0.5);background:rgba(255,100,100,0.08);}
.main{margin-left:260px;flex:1;display:flex;flex-direction:column;}
.topbar{background:rgba(255,255,255,0.02);border-bottom:1px solid rgba(34,197,94,0.08);padding:20px 36px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:50;}
.topbar-left h1{font-size:24px;font-weight:800;}
.topbar-left p{font-size:13px;color:rgba(255,255,255,0.4);margin-top:2px;}
.page-body{padding:32px 36px;flex:1;max-width:680px;}
.profile-header{display:flex;align-items:center;gap:20px;background:rgba(34,197,94,0.06);border:1px solid rgba(34,197,94,0.15);border-radius:18px;padding:24px;margin-bottom:28px;}
.profile-avatar{width:70px;height:70px;background:linear-gradient(135deg,#22c55e,#16a34a);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:34px;box-shadow:0 8px 24px rgba(34,197,94,0.35);flex-shrink:0;}
.profile-name{font-size:22px;font-weight:800;color:#fff;}
.profile-email{font-size:13px;color:rgba(255,255,255,0.4);margin-top:4px;}
.profile-license{font-size:12px;color:rgba(34,197,94,0.6);margin-top:4px;font-family:monospace;}
.bus-tag{display:inline-flex;align-items:center;gap:6px;background:rgba(34,197,94,0.1);border:1px solid rgba(34,197,94,0.2);padding:5px 14px;border-radius:20px;font-size:12px;color:#4ade80;font-weight:700;margin-top:8px;}
.form-card{background:rgba(255,255,255,0.03);border:1px solid rgba(255,255,255,0.07);border-radius:18px;padding:28px;}
.form-section-title{font-size:11px;font-weight:700;color:rgba(255,255,255,0.3);text-transform:uppercase;letter-spacing:2px;margin-bottom:20px;padding-bottom:12px;border-bottom:1px solid rgba(255,255,255,0.06);}
.form-group{margin-bottom:18px;}
.form-group label{display:block;font-size:11px;font-weight:600;color:rgba(255,255,255,0.4);text-transform:uppercase;letter-spacing:1px;margin-bottom:8px;}
.input-wrap{position:relative;}
.input-wrap input{width:100%;padding:13px 16px 13px 44px;background:rgba(255,255,255,0.05);border:1.5px solid rgba(255,255,255,0.08);border-radius:12px;color:#fff;font-size:14px;font-family:'Poppins',sans-serif;outline:none;transition:all 0.3s;}
.input-wrap input:focus{border-color:rgba(34,197,94,0.5);background:rgba(34,197,94,0.05);box-shadow:0 0 0 4px rgba(34,197,94,0.08);}
.input-wrap input::placeholder{color:rgba(255,255,255,0.2);}
.input-icon{position:absolute;left:14px;top:50%;transform:translateY(-50%);font-size:17px;}
.input-wrap input[disabled]{opacity:0.4;cursor:not-allowed;}
.alert{border-radius:12px;padding:12px 16px;font-size:13px;margin-bottom:20px;display:flex;align-items:center;gap:8px;}
.alert-success{background:rgba(34,197,94,0.1);border:1px solid rgba(34,197,94,0.3);color:#4ade80;}
.alert-error{background:rgba(239,68,68,0.1);border:1px solid rgba(239,68,68,0.3);color:#fca5a5;}
.form-actions{display:flex;gap:12px;margin-top:24px;padding-top:20px;border-top:1px solid rgba(255,255,255,0.06);}
.btn-save{padding:13px 28px;background:linear-gradient(135deg,#22c55e,#16a34a);border:none;border-radius:12px;color:#fff;font-size:14px;font-weight:800;font-family:'Poppins',sans-serif;cursor:pointer;transition:all 0.3s;box-shadow:0 6px 20px rgba(34,197,94,0.3);}
.btn-save:hover{transform:translateY(-2px);box-shadow:0 10px 28px rgba(34,197,94,0.45);}
.btn-cancel{padding:13px 20px;background:rgba(255,255,255,0.04);border:1px solid rgba(255,255,255,0.08);border-radius:12px;color:rgba(255,255,255,0.5);font-size:14px;text-decoration:none;transition:all 0.3s;}
.btn-cancel:hover{border-color:rgba(245,101,101,0.4);color:#fc8181;}
</style>
</head>
<body>

<div class="sidebar">
  <div class="sb-brand">
    <div class="sb-logo">🚌</div>
    <div class="sb-title">SMARTBUS</div>
    <div class="sb-sub">Driver Portal</div>
  </div>
  <div class="sb-driver">
    <div class="sb-driver-avatar">👨‍✈️</div>
    <div>
      <div class="sb-driver-name">${driver.name}</div>
      <div class="sb-driver-role">Driver</div>
    </div>
  </div>
  <div class="sb-menu">
    <div class="sb-section">Main</div>
    <a href="${pageContext.request.contextPath}/driver/dashboard" class="sb-item"><span class="sb-ico">📊</span><span>Dashboard</span></a>
    <div class="sb-section">Actions</div>
    <a href="${pageContext.request.contextPath}/driver/scan" class="sb-item"><span class="sb-ico">📷</span><span>Scan QR Code</span></a>
    <div class="sb-section">Account</div>
    <a href="${pageContext.request.contextPath}/driver/profile" class="sb-item active"><span class="sb-ico">⚙️</span><span>My Profile</span></a>
  </div>
  <div class="sb-footer">
    <a href="${pageContext.request.contextPath}/driver/logout" class="sb-logout">🚪 Logout</a>
  </div>
</div>

<div class="main">
  <div class="topbar">
    <div class="topbar-left">
      <h1>⚙️ My Profile</h1>
      <p>Update your contact details and password</p>
    </div>
  </div>

  <div class="page-body">

    <!-- Profile header -->
    <div class="profile-header">
      <div class="profile-avatar">👨‍✈️</div>
      <div>
        <div class="profile-name">${driver.name}</div>
        <div class="profile-email">✉️ ${driver.email}</div>
        <c:if test="${not empty driver.licenseNumber}">
          <div class="profile-license">🪪 License: ${driver.licenseNumber}</div>
        </c:if>
        <c:if test="${not empty driver.bus}">
          <div class="bus-tag">🚌 Assigned: ${driver.bus.busNumber}</div>
        </c:if>
      </div>
    </div>

    <c:if test="${not empty success}"><div class="alert alert-success">${success}</div></c:if>
    <c:if test="${not empty error}"><div class="alert alert-error">${error}</div></c:if>

    <div class="form-card">
      <form action="${pageContext.request.contextPath}/driver/profile/update" method="post">
        <input type="hidden" name="driverId" value="${driver.driverId}"/>

        <div class="form-section-title">📋 Contact Information</div>
        <div class="form-group">
          <label>Full Name</label>
          <div class="input-wrap">
            <span class="input-icon">👤</span>
            <input type="text" value="${driver.name}" disabled/>
          </div>
        </div>
        <div class="form-group">
          <label>📧 Email</label>
          <div class="input-wrap">
            <span class="input-icon">✉️</span>
            <input type="email" value="${driver.email}" disabled/>
          </div>
        </div>
        <div class="form-group">
          <label>📞 Phone</label>
          <div class="input-wrap">
            <span class="input-icon">📱</span>
            <input type="text" name="phone" value="${driver.phone}" placeholder="+91XXXXXXXXXX"/>
          </div>
        </div>

        <div class="form-section-title" style="margin-top:8px;">🔒 Change Password</div>
        <div class="form-group">
          <label>Current Password</label>
          <div class="input-wrap">
            <span class="input-icon">🔑</span>
            <input type="password" name="currentPassword" placeholder="Enter current password"/>
          </div>
        </div>
        <div class="form-group">
          <label>New Password</label>
          <div class="input-wrap">
            <span class="input-icon">🔒</span>
            <input type="password" name="password" placeholder="Leave blank to keep current"/>
          </div>
        </div>

        <div class="form-actions">
          <button type="submit" class="btn-save">✅ Save Changes</button>
          <a href="${pageContext.request.contextPath}/driver/dashboard" class="btn-cancel">← Back</a>
        </div>
      </form>
    </div>
  </div>
</div>

</body>
</html>
