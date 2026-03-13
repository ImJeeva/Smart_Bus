<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
<title>Attendance History - SmartBus</title>
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%23ffc107'/><text y='46' x='6' font-size='42'>🚌</text></svg>">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'Poppins',sans-serif;background:#0a0a1a;color:#fff;display:flex;min-height:100vh;}

/* ===== SIDEBAR ===== */
.sidebar{width:260px;min-height:100vh;background:linear-gradient(180deg,#0a0a1a 0%,#0d1b3e 60%,#0a0a1a 100%);border-right:1px solid rgba(66,153,225,0.15);display:flex;flex-direction:column;position:fixed;top:0;left:0;height:100vh;z-index:100;overflow:hidden;}
.sb-brand{padding:28px 24px 24px;border-bottom:1px solid rgba(66,153,225,0.15);}
.sb-logo{width:52px;height:52px;background:linear-gradient(135deg,#4299e1,#2b6cb0);border-radius:16px;display:flex;align-items:center;justify-content:center;font-size:26px;margin-bottom:12px;box-shadow:0 8px 24px rgba(66,153,225,0.4);animation:logoBounce 2s ease-in-out infinite;}
@keyframes logoBounce{0%,100%{transform:translateY(0);}50%{transform:translateY(-5px);}}
.sb-title{font-size:22px;font-weight:900;letter-spacing:2px;background:linear-gradient(135deg,#63b3ed,#fff);-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;}
.sb-sub{font-size:10px;color:rgba(255,255,255,0.3);letter-spacing:3px;text-transform:uppercase;margin-top:2px;}

.sb-parent{display:flex;align-items:center;gap:12px;padding:12px 20px;margin:16px;background:rgba(66,153,225,0.08);border:1px solid rgba(66,153,225,0.15);border-radius:12px;}
.sb-parent-avatar{width:40px;height:40px;background:linear-gradient(135deg,#4299e1,#2b6cb0);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:20px;flex-shrink:0;}
.sb-parent-name{font-size:13px;font-weight:600;color:#fff;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;}
.sb-parent-role{font-size:10px;color:rgba(255,255,255,0.35);text-transform:uppercase;letter-spacing:1px;}

.sb-menu{flex:1;padding:20px 0;overflow-y:auto;}
.sb-section{padding:8px 24px 4px;font-size:9px;font-weight:700;letter-spacing:2px;text-transform:uppercase;color:rgba(66,153,225,0.4);}
.sb-item{display:flex;align-items:center;gap:14px;padding:13px 24px;color:rgba(255,255,255,0.5);text-decoration:none;font-size:13px;font-weight:500;transition:all 0.3s;border-left:3px solid transparent;position:relative;overflow:hidden;}
.sb-item::before{content:'';position:absolute;top:0;left:0;right:0;bottom:0;background:linear-gradient(90deg,rgba(66,153,225,0.1),transparent);opacity:0;transition:opacity 0.3s;}
.sb-item:hover::before,.sb-item.active::before{opacity:1;}
.sb-item:hover,.sb-item.active{color:#63b3ed;border-left-color:#4299e1;}
.sb-item.active{color:#fff;background:rgba(66,153,225,0.12);}
.sb-ico{font-size:20px;width:26px;text-align:center;flex-shrink:0;}
.sb-item span.label{flex:1;}

.sb-footer{padding:20px 24px;border-top:1px solid rgba(66,153,225,0.15);}
.sb-logout{display:flex;align-items:center;gap:8px;width:100%;color:rgba(255,100,100,0.7);text-decoration:none;font-size:13px;font-weight:500;padding:10px 14px;border-radius:10px;border:1px solid rgba(255,100,100,0.2);transition:all 0.3s;justify-content:center;}
.sb-logout:hover{color:#ff6b6b;border-color:rgba(255,100,100,0.5);background:rgba(255,100,100,0.08);}

/* ===== MAIN ===== */
.main{margin-left:260px;flex:1;display:flex;flex-direction:column;min-height:100vh;background:linear-gradient(180deg,#0a0a1a 0%,#0d1b3e 60%,#0a0a1a 100%);position:relative;}
.main::before{content:'';position:fixed;width:500px;height:500px;background:radial-gradient(circle,rgba(66,153,225,0.05) 0%,transparent 70%);top:-100px;right:-100px;border-radius:50%;animation:bgPulse 6s ease-in-out infinite;z-index:0;}
.main::after{content:'';position:fixed;width:400px;height:400px;background:radial-gradient(circle,rgba(66,153,225,0.03) 0%,transparent 70%);bottom:-80px;left:-80px;border-radius:50%;animation:bgPulse 6s ease-in-out infinite reverse;z-index:0;}
@keyframes bgPulse{0%,100%{transform:scale(1);}50%{transform:scale(1.2);}}

.topbar{position:relative;z-index:10;background:rgba(255,255,255,0.03);backdrop-filter:blur(20px);border-bottom:1px solid rgba(66,153,225,0.1);padding:20px 36px;display:flex;align-items:center;justify-content:space-between;}
.topbar-left h1{font-size:24px;font-weight:800;color:#fff;}
.topbar-left p{font-size:13px;color:rgba(255,255,255,0.4);margin-top:2px;}
.btn-back{display:inline-flex;align-items:center;gap:8px;padding:10px 20px;background:rgba(255,255,255,0.05);border:1px solid rgba(255,255,255,0.1);border-radius:10px;color:rgba(255,255,255,0.6);font-size:13px;font-weight:500;text-decoration:none;transition:all 0.3s;}
.btn-back:hover{border-color:rgba(66,153,225,0.4);color:#63b3ed;background:rgba(66,153,225,0.05);}

.page-body{padding:28px 36px;flex:1;position:relative;z-index:5;}

/* Student info card */
.student-card{background:rgba(255,255,255,0.03);border:1px solid rgba(66,153,225,0.2);border-left:4px solid #4299e1;border-radius:16px;padding:24px;margin-bottom:28px;display:grid;grid-template-columns:repeat(4,1fr);gap:20px;animation:fadeIn 0.4s ease;}
@keyframes fadeIn{from{opacity:0;transform:translateY(-10px);}to{opacity:1;transform:translateY(0);}}
.info-item{background:rgba(255,255,255,0.03);border:1px solid rgba(255,255,255,0.06);border-radius:12px;padding:14px 16px;}
.info-label{font-size:10px;font-weight:700;color:rgba(255,255,255,0.25);text-transform:uppercase;letter-spacing:1.5px;margin-bottom:8px;}
.info-val{font-size:14px;font-weight:700;color:#fff;}
.info-val.empty{color:rgba(255,255,255,0.2);font-style:italic;}

/* Table card */
.card{background:rgba(255,255,255,0.03);border:1px solid rgba(255,255,255,0.07);border-radius:20px;overflow:hidden;}
.card-head{padding:18px 24px;border-bottom:1px solid rgba(255,255,255,0.06);display:flex;align-items:center;justify-content:space-between;}
.card-head h3{font-size:15px;font-weight:700;color:#fff;}
.count-badge{background:linear-gradient(135deg,#4299e1,#2b6cb0);color:#fff;padding:4px 14px;border-radius:20px;font-size:11px;font-weight:800;}

table{width:100%;border-collapse:collapse;}
thead th{padding:11px 16px;background:rgba(0,0,0,0.25);color:rgba(255,255,255,0.3);font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:1.2px;text-align:left;}
tbody td{padding:0;border-bottom:1px solid rgba(255,255,255,0.04);}
tbody tr:last-child td{border-bottom:none;}
tbody tr{transition:all 0.2s;animation:rowIn 0.3s ease forwards;}
@keyframes rowIn{from{opacity:0;transform:translateX(-8px);}to{opacity:1;transform:translateX(0);}}
tbody tr:hover{background:rgba(66,153,225,0.04);}
.td-p{padding:13px 16px;}

.row-num{font-size:11px;color:rgba(255,255,255,0.2);}
.date-cell{font-size:12px;color:rgba(255,255,255,0.5);}
.time-cell{font-size:12px;color:rgba(255,255,255,0.4);font-family:monospace;}
.bus-cell{font-size:12px;font-weight:700;color:#63b3ed;}

.badge-board{background:rgba(72,187,120,0.12);border:1px solid rgba(72,187,120,0.25);color:#68d391;padding:4px 12px;border-radius:20px;font-size:11px;font-weight:700;}
.badge-drop{background:rgba(66,153,225,0.12);border:1px solid rgba(66,153,225,0.25);color:#63b3ed;padding:4px 12px;border-radius:20px;font-size:11px;font-weight:700;}
.badge-yes{background:rgba(72,187,120,0.1);border:1px solid rgba(72,187,120,0.2);color:#68d391;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600;}
.badge-no{background:rgba(245,101,101,0.1);border:1px solid rgba(245,101,101,0.2);color:#fc8181;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600;}

.empty-state{text-align:center;padding:60px 32px;}
.empty-icon{font-size:56px;display:block;margin-bottom:14px;animation:emptyBounce 2s ease-in-out infinite;}
@keyframes emptyBounce{0%,100%{transform:translateY(0);}50%{transform:translateY(-8px);}}
.empty-title{font-size:17px;font-weight:700;color:rgba(255,255,255,0.4);margin-bottom:6px;}
.empty-sub{font-size:12px;color:rgba(255,255,255,0.2);}

::-webkit-scrollbar{width:4px;}
::-webkit-scrollbar-track{background:transparent;}
::-webkit-scrollbar-thumb{background:rgba(66,153,225,0.3);border-radius:4px;}
</style>
</head>
<body>

<!-- ===== SIDEBAR ===== -->
<div class="sidebar">
<div class="sb-brand">
<div class="sb-logo">👨‍👩‍👧</div>
<div class="sb-title">SMARTBUS</div>
<div class="sb-sub">Parent Portal</div>
</div>

<div class="sb-parent">
<div class="sb-parent-avatar">👤</div>
<div>
<div class="sb-parent-name">${parent.name}</div>
<div class="sb-parent-role">Parent</div>
</div>
</div>

<div class="sb-menu">
<div class="sb-section">Main</div>
<a href="${pageContext.request.contextPath}/parent/dashboard" class="sb-item">
<span class="sb-ico">🏠</span><span class="label">Dashboard</span>
</a>
<a href="${pageContext.request.contextPath}/parent/attendance" class="sb-item active">
<span class="sb-ico">📋</span><span class="label">Attendance History</span>
</a>
<div class="sb-section">Information</div>
<a href="${pageContext.request.contextPath}/parent/school-info" class="sb-item">
<span class="sb-ico">🏫</span><span class="label">School Info</span>
</a>
<a href="${pageContext.request.contextPath}/parent/contact" class="sb-item">
<span class="sb-ico">📞</span><span class="label">Contact School</span>
</a>
<div class="sb-section">Account</div>
<a href="${pageContext.request.contextPath}/parent/profile" class="sb-item">
<span class="sb-ico">⚙️</span><span class="label">Profile Settings</span>
</a>
</div>

<div class="sb-footer">
<a href="${pageContext.request.contextPath}/parent/logout" class="sb-logout">🚪 Logout</a>
</div>
</div>

<!-- ===== MAIN ===== -->
<div class="main">

<div class="topbar">
<div class="topbar-left">
<h1>📋 ${student.name} — Attendance History</h1>
<p>Complete boarding and drop-off records</p>
</div>
<a href="${pageContext.request.contextPath}/parent/dashboard" class="btn-back">← Back to Dashboard</a>
</div>

<div class="page-body">

<!-- Student info card -->
<div class="student-card">
<div class="info-item">
<div class="info-label">👤 Student</div>
<div class="info-val">${student.name}</div>
</div>
<div class="info-item">
<div class="info-label">📚 Class</div>
<div class="info-val">${student.className} - ${student.section}</div>
</div>
<div class="info-item">
<div class="info-label">🚌 Bus</div>
<div class="info-val">
<c:choose>
<c:when test="${not empty student.bus}">${student.bus.busNumber}</c:when>
<c:otherwise><span class="empty">Not assigned</span></c:otherwise>
</c:choose>
</div>
</div>
<div class="info-item">
<div class="info-label">👨‍✈️ Driver</div>
<div class="info-val">
<c:choose>
<c:when test="${not empty student.bus}">${student.bus.driverName}</c:when>
<c:otherwise><span class="empty">—</span></c:otherwise>
</c:choose>
</div>
</div>
</div>

<!-- Table -->
<div class="card">
<div class="card-head">
<h3>Scan Records</h3>
<span class="count-badge">${attendanceList.size()} records</span>
</div>
<table>
<thead>
<tr>
<th>#</th>
<th>Date</th>
<th>Time</th>
<th>Event</th>
<th>Bus</th>
<th>Email Sent</th>
</tr>
</thead>
<tbody>
<c:forEach var="att" items="${attendanceList}" varStatus="s">
<tr style="animation-delay:${s.index * 0.03}s">
<td><div class="td-p"><span class="row-num">${s.count}</span></div></td>
<td><div class="td-p"><span class="date-cell">📅 <fmt:formatDate value="${att.scanTime}" pattern="dd-MM-yyyy"/></span></div></td>
<td><div class="td-p"><span class="time-cell">🕐 <fmt:formatDate value="${att.scanTime}" pattern="hh:mm a"/></span></div></td>
<td><div class="td-p">
<c:choose>
<c:when test="${att.eventType=='BOARDING'}"><span class="badge-board">🟢 BOARDING</span></c:when>
<c:otherwise><span class="badge-drop">🔵 DROPOFF</span></c:otherwise>
</c:choose>
</div></td>
<td><div class="td-p"><span class="bus-cell">🚌 ${att.bus.busNumber}</span></div></td>
<td><div class="td-p">
<c:choose>
<c:when test="${att.alertSent}"><span class="badge-yes">✅ Sent</span></c:when>
<c:otherwise><span class="badge-no">❌ No</span></c:otherwise>
</c:choose>
</div></td>
</tr>
</c:forEach>

<c:if test="${empty attendanceList}">
<tr><td colspan="6">
<div class="empty-state">
<span class="empty-icon">📋</span>
<div class="empty-title">No attendance records found</div>
<div class="empty-sub">Records will appear here after driver scans QR code</div>
</div>
</td></tr>
</c:if>
</tbody>
</table>
</div>

</div>
</div>

</body>
</html>