<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<title>Driver Form - SmartBus Admin</title>
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%23ffc107'/><text y='46' x='6' font-size='42'>🚌</text></svg>">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'Poppins',sans-serif;background:#0f0f1a;color:#fff;display:flex;min-height:100vh;}
.sidebar{width:260px;min-height:100vh;background:linear-gradient(180deg,#0a0a1a 0%,#0d1b3e 60%,#0a0a1a 100%);border-right:1px solid rgba(255,193,7,0.1);display:flex;flex-direction:column;position:fixed;top:0;left:0;height:100vh;z-index:100;}
.sb-brand{padding:28px 24px 24px;border-bottom:1px solid rgba(255,193,7,0.1);}
.sb-logo{width:52px;height:52px;background:linear-gradient(135deg,#ffc107,#ff6b00);border-radius:16px;display:flex;align-items:center;justify-content:center;font-size:26px;margin-bottom:12px;box-shadow:0 8px 24px rgba(255,193,7,0.4);animation:logoBounce 2s ease-in-out infinite;}
@keyframes logoBounce{0%,100%{transform:translateY(0);}50%{transform:translateY(-5px);}}
.sb-title{font-size:22px;font-weight:900;letter-spacing:2px;background:linear-gradient(135deg,#ffc107,#fff);-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;}
.sb-sub{font-size:10px;color:rgba(255,255,255,0.3);letter-spacing:3px;text-transform:uppercase;margin-top:2px;}
.sb-menu{flex:1;padding:20px 0;overflow-y:auto;}
.sb-section{padding:8px 24px 4px;font-size:9px;font-weight:700;letter-spacing:2px;text-transform:uppercase;color:rgba(255,193,7,0.4);}
.sb-item{display:flex;align-items:center;gap:14px;padding:13px 24px;color:rgba(255,255,255,0.5);text-decoration:none;font-size:13px;font-weight:500;transition:all 0.3s;border-left:3px solid transparent;position:relative;overflow:hidden;}
.sb-item::before{content:'';position:absolute;inset:0;background:linear-gradient(90deg,rgba(255,193,7,0.1),transparent);opacity:0;transition:opacity 0.3s;}
.sb-item:hover::before,.sb-item.active::before{opacity:1;}
.sb-item:hover,.sb-item.active{color:#ffc107;border-left-color:#ffc107;}
.sb-item.active{color:#fff;background:rgba(255,193,7,0.08);}
.sb-ico{font-size:20px;width:26px;text-align:center;flex-shrink:0;}
.sb-footer{padding:20px 24px;border-top:1px solid rgba(255,193,7,0.1);}
.sb-logout{display:flex;align-items:center;gap:8px;color:rgba(255,100,100,0.7);text-decoration:none;font-size:13px;font-weight:500;padding:8px 12px;border-radius:10px;border:1px solid rgba(255,100,100,0.2);transition:all 0.3s;}
.sb-logout:hover{color:#ff6b6b;border-color:rgba(255,100,100,0.5);background:rgba(255,100,100,0.08);}
.main{margin-left:260px;flex:1;display:flex;flex-direction:column;}
.topbar{background:rgba(255,255,255,0.03);border-bottom:1px solid rgba(255,255,255,0.05);padding:20px 36px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:50;backdrop-filter:blur(10px);}
.topbar-left h1{font-size:24px;font-weight:800;}
.topbar-left p{font-size:13px;color:rgba(255,255,255,0.4);margin-top:2px;}
.btn-back{display:inline-flex;align-items:center;gap:8px;padding:10px 20px;background:rgba(255,255,255,0.05);border:1px solid rgba(255,255,255,0.1);border-radius:10px;color:rgba(255,255,255,0.6);font-size:13px;text-decoration:none;transition:all 0.3s;}
.btn-back:hover{border-color:rgba(255,193,7,0.4);color:#ffc107;}
.page-body{padding:32px 36px;flex:1;}
.form-card{background:rgba(255,255,255,0.03);border:1px solid rgba(255,255,255,0.07);border-radius:20px;padding:32px;max-width:640px;}
.form-section-title{font-size:11px;font-weight:700;color:rgba(255,255,255,0.3);text-transform:uppercase;letter-spacing:2px;margin-bottom:20px;padding-bottom:14px;border-bottom:1px solid rgba(255,255,255,0.06);}
.form-row{display:grid;grid-template-columns:1fr 1fr;gap:16px;}
.form-group{margin-bottom:18px;}
.form-group label{display:block;font-size:11px;font-weight:600;color:rgba(255,255,255,0.4);text-transform:uppercase;letter-spacing:1px;margin-bottom:8px;}
.req{color:#fc8181;}
.input-wrap{position:relative;}
.input-wrap input,.input-wrap select{width:100%;padding:13px 16px 13px 44px;background:rgba(255,255,255,0.05);border:1.5px solid rgba(255,255,255,0.08);border-radius:12px;color:#fff;font-size:14px;font-family:'Poppins',sans-serif;outline:none;transition:all 0.3s;appearance:none;}
.input-wrap input:focus,.input-wrap select:focus{border-color:rgba(255,193,7,0.5);background:rgba(255,193,7,0.04);box-shadow:0 0 0 4px rgba(255,193,7,0.07);}
.input-wrap input::placeholder{color:rgba(255,255,255,0.2);}
.input-wrap select option{background:#0d1b3e;}
.i-icon{position:absolute;left:14px;top:50%;transform:translateY(-50%);font-size:16px;pointer-events:none;}
.form-actions{display:flex;gap:12px;margin-top:8px;padding-top:24px;border-top:1px solid rgba(255,255,255,0.06);}
.btn-submit{display:inline-flex;align-items:center;gap:10px;padding:13px 28px;background:linear-gradient(135deg,#ffc107,#ff6b00);border:none;border-radius:12px;color:#1a0a00;font-size:14px;font-weight:800;font-family:'Poppins',sans-serif;cursor:pointer;transition:all 0.3s;box-shadow:0 6px 20px rgba(255,193,7,0.35);}
.btn-submit:hover{transform:translateY(-3px);box-shadow:0 10px 28px rgba(255,193,7,0.5);}
.btn-cancel{display:inline-flex;align-items:center;gap:8px;padding:13px 20px;background:rgba(255,255,255,0.04);border:1px solid rgba(255,255,255,0.1);border-radius:12px;color:rgba(255,255,255,0.5);font-size:14px;text-decoration:none;transition:all 0.3s;}
.btn-cancel:hover{border-color:rgba(245,101,101,0.4);color:#fc8181;}
.hint{font-size:11px;color:rgba(255,255,255,0.25);margin-top:6px;}
::-webkit-scrollbar{width:4px;}
::-webkit-scrollbar-track{background:transparent;}
::-webkit-scrollbar-thumb{background:rgba(255,193,7,0.3);border-radius:4px;}
</style>
</head>
<body>

<div class="sidebar">
  <div class="sb-brand">
    <div class="sb-logo">🚌</div>
    <div class="sb-title">SMARTBUS</div>
    <div class="sb-sub">Admin Control Panel</div>
  </div>
  <div class="sb-menu">
    <div class="sb-section">Main</div>
    <a href="${pageContext.request.contextPath}/admin/dashboard"    class="sb-item"><span class="sb-ico">📊</span><span>Dashboard</span></a>
    <div class="sb-section">Manage</div>
    <a href="${pageContext.request.contextPath}/admin/student/list" class="sb-item"><span class="sb-ico">🎒</span><span>Students</span></a>
    <a href="${pageContext.request.contextPath}/admin/parent/list"  class="sb-item"><span class="sb-ico">👨‍👩‍👧</span><span>Parents</span></a>
    <a href="${pageContext.request.contextPath}/admin/bus/list"     class="sb-item"><span class="sb-ico">🚌</span><span>Buses</span></a>
    <a href="${pageContext.request.contextPath}/admin/driver/list"  class="sb-item active"><span class="sb-ico">👨‍✈️</span><span>Drivers</span></a>
    <div class="sb-section">Reports</div>
    <a href="${pageContext.request.contextPath}/attendance/list"    class="sb-item"><span class="sb-ico">📋</span><span>Attendance Log</span></a>
    <div class="sb-section">Settings</div>
    <a href="${pageContext.request.contextPath}/admin/school-info"  class="sb-item"><span class="sb-ico">🏫</span><span>School Info</span></a>
  </div>
  <div class="sb-footer">
    <a href="${pageContext.request.contextPath}/admin/logout" class="sb-logout">🚪 Logout</a>
  </div>
</div>

<div class="main">
  <div class="topbar">
    <div class="topbar-left">
      <h1><c:choose><c:when test="${driver.driverId == 0}">➕ Add New Driver</c:when><c:otherwise>✏️ Edit Driver</c:otherwise></c:choose></h1>
      <p>Enter driver login credentials and assign their bus</p>
    </div>
    <a href="${pageContext.request.contextPath}/admin/driver/list" class="btn-back">← Back to Drivers</a>
  </div>

  <div class="page-body">
    <div class="form-card">
      <c:choose>
        <c:when test="${driver.driverId == 0}">
          <form action="${pageContext.request.contextPath}/admin/driver/save" method="post">
        </c:when>
        <c:otherwise>
          <form action="${pageContext.request.contextPath}/admin/driver/update" method="post">
          <input type="hidden" name="driverId" value="${driver.driverId}"/>
        </c:otherwise>
      </c:choose>

      <!-- Personal Info -->
      <div class="form-section-title">👤 Personal Information</div>
      <div class="form-row">
        <div class="form-group">
          <label>Full Name <span class="req">*</span></label>
          <div class="input-wrap">
            <span class="i-icon">👤</span>
            <input type="text" name="name" value="${driver.name}" placeholder="Driver full name" required/>
          </div>
        </div>
        <div class="form-group">
          <label>Phone</label>
          <div class="input-wrap">
            <span class="i-icon">📱</span>
            <input type="text" name="phone" value="${driver.phone}" placeholder="+91XXXXXXXXXX"/>
          </div>
        </div>
      </div>
      <div class="form-group">
        <label>License Number</label>
        <div class="input-wrap">
          <span class="i-icon">🪪</span>
          <input type="text" name="licenseNumber" value="${driver.licenseNumber}" placeholder="e.g. TN01-20230001"/>
        </div>
      </div>

      <!-- Login Credentials -->
      <div class="form-section-title" style="margin-top:8px;">🔐 Login Credentials</div>
      <div class="form-row">
        <div class="form-group">
          <label>Email <span class="req">*</span></label>
          <div class="input-wrap">
            <span class="i-icon">✉️</span>
            <input type="email" name="email" value="${driver.email}" placeholder="driver@smartbus.com" required/>
          </div>
        </div>
        <div class="form-group">
          <label>Password <c:if test="${driver.driverId == 0}"><span class="req">*</span></c:if></label>
          <div class="input-wrap">
            <span class="i-icon">🔑</span>
            <input type="password" name="password" placeholder="${driver.driverId == 0 ? 'Set password' : 'Leave blank to keep current'}"/>
          </div>
          <c:if test="${driver.driverId != 0}"><div class="hint">Leave blank to keep current password</div></c:if>
        </div>
      </div>

      <!-- Bus Assignment -->
      <div class="form-section-title" style="margin-top:8px;">🚌 Bus Assignment</div>
      <div class="form-group">
        <label>Assign Bus</label>
        <div class="input-wrap">
          <span class="i-icon">🚌</span>
          <select name="busId">
            <option value="0">-- No Bus Assigned --</option>
            <c:forEach var="bus" items="${buses}">
              <option value="${bus.busId}" ${driver.bus != null && driver.bus.busId == bus.busId ? 'selected' : ''}>${bus.busNumber} — ${bus.route}</option>
            </c:forEach>
          </select>
        </div>
        <div class="hint">Driver can only see and scan for their assigned bus</div>
      </div>

      <div class="form-actions">
        <button type="submit" class="btn-submit">
          <c:choose><c:when test="${driver.driverId == 0}">🚀 Add Driver</c:when><c:otherwise>✅ Update Driver</c:otherwise></c:choose>
        </button>
        <a href="${pageContext.request.contextPath}/admin/driver/list" class="btn-cancel">✕ Cancel</a>
      </div>

      </form>
    </div>
  </div>
</div>

</body>
</html>
