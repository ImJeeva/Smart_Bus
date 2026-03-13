<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
<title>Driver Dashboard - SmartBus</title>
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%23ffc107'/><text y='46' x='6' font-size='42'>🚌</text></svg>">
<meta http-equiv="refresh" content="60">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'Poppins',sans-serif;background:#0a0f0a;color:#fff;display:flex;min-height:100vh;}

/* SIDEBAR */
.sidebar{width:260px;min-height:100vh;background:linear-gradient(180deg,#050f05 0%,#0a1f0a 60%,#050f05 100%);border-right:1px solid rgba(34,197,94,0.12);display:flex;flex-direction:column;position:fixed;top:0;left:0;height:100vh;z-index:100;}
.sb-brand{padding:28px 24px 20px;border-bottom:1px solid rgba(34,197,94,0.1);}
.sb-logo{width:52px;height:52px;background:linear-gradient(135deg,#22c55e,#16a34a);border-radius:16px;display:flex;align-items:center;justify-content:center;font-size:26px;margin-bottom:12px;box-shadow:0 8px 24px rgba(34,197,94,0.4);animation:logoBounce 2s ease-in-out infinite;}
@keyframes logoBounce{0%,100%{transform:translateY(0);}50%{transform:translateY(-5px);}}
.sb-title{font-size:22px;font-weight:900;letter-spacing:2px;background:linear-gradient(135deg,#22c55e,#fff);-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;}
.sb-sub{font-size:10px;color:rgba(255,255,255,0.3);letter-spacing:3px;text-transform:uppercase;margin-top:2px;}

/* Driver info card in sidebar */
.sb-driver{margin:16px;background:rgba(34,197,94,0.07);border:1px solid rgba(34,197,94,0.15);border-radius:14px;padding:14px 16px;display:flex;align-items:center;gap:12px;}
.sb-driver-avatar{width:42px;height:42px;background:linear-gradient(135deg,#22c55e,#16a34a);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:20px;flex-shrink:0;}
.sb-driver-name{font-size:13px;font-weight:700;color:#fff;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;}
.sb-driver-role{font-size:10px;color:rgba(34,197,94,0.7);text-transform:uppercase;letter-spacing:1px;margin-top:2px;}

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

/* MAIN */
.main{margin-left:260px;flex:1;display:flex;flex-direction:column;}
.topbar{background:rgba(255,255,255,0.02);border-bottom:1px solid rgba(34,197,94,0.08);padding:20px 36px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:50;backdrop-filter:blur(10px);}
.topbar-left h1{font-size:24px;font-weight:800;}
.topbar-left p{font-size:13px;color:rgba(255,255,255,0.4);margin-top:2px;}
.topbar-right{display:flex;align-items:center;gap:12px;}
.live-badge{display:flex;align-items:center;gap:8px;background:rgba(34,197,94,0.1);border:1px solid rgba(34,197,94,0.25);padding:8px 16px;border-radius:20px;font-size:12px;font-weight:600;color:#4ade80;}
.live-dot{width:7px;height:7px;background:#22c55e;border-radius:50%;animation:ldPulse 1.5s infinite;}
@keyframes ldPulse{0%,100%{box-shadow:0 0 0 0 rgba(34,197,94,0.6);}50%{box-shadow:0 0 0 7px rgba(34,197,94,0);}}
.clock-badge{background:rgba(255,255,255,0.04);border:1px solid rgba(255,255,255,0.08);padding:8px 16px;border-radius:20px;font-size:13px;font-weight:700;color:#4ade80;font-family:monospace;}

.page-body{padding:28px 36px;flex:1;}

/* Stat cards */
.stats-row{display:grid;grid-template-columns:repeat(4,1fr);gap:16px;margin-bottom:28px;}
.stat-card{background:rgba(255,255,255,0.03);border:1px solid rgba(255,255,255,0.07);border-radius:18px;padding:20px;display:flex;align-items:center;gap:14px;transition:all 0.3s;}
.stat-card:hover{transform:translateY(-4px);}
.stat-card.green{border-color:rgba(34,197,94,0.2);}
.stat-card.green:hover{box-shadow:0 12px 32px rgba(34,197,94,0.15);}
.stat-card.blue{border-color:rgba(66,153,225,0.2);}
.stat-card.blue:hover{box-shadow:0 12px 32px rgba(66,153,225,0.15);}
.stat-card.yellow{border-color:rgba(255,193,7,0.2);}
.stat-card.yellow:hover{box-shadow:0 12px 32px rgba(255,193,7,0.15);}
.stat-card.purple{border-color:rgba(167,139,250,0.2);}
.stat-card.purple:hover{box-shadow:0 12px 32px rgba(167,139,250,0.15);}
.stat-icon{width:48px;height:48px;border-radius:14px;display:flex;align-items:center;justify-content:center;font-size:24px;flex-shrink:0;}
.stat-card.green .stat-icon{background:rgba(34,197,94,0.12);}
.stat-card.blue  .stat-icon{background:rgba(66,153,225,0.12);}
.stat-card.yellow .stat-icon{background:rgba(255,193,7,0.12);}
.stat-card.purple .stat-icon{background:rgba(167,139,250,0.12);}
.stat-num{font-size:26px;font-weight:900;line-height:1;}
.stat-card.green .stat-num{color:#4ade80;}
.stat-card.blue  .stat-num{color:#63b3ed;}
.stat-card.yellow .stat-num{color:#ffc107;}
.stat-card.purple .stat-num{color:#c4b5fd;}
.stat-lbl{font-size:11px;color:rgba(255,255,255,0.4);margin-top:3px;}

/* Bus info banner */
.bus-banner{background:linear-gradient(135deg,rgba(34,197,94,0.08),rgba(34,197,94,0.03));border:1px solid rgba(34,197,94,0.2);border-radius:18px;padding:20px 24px;margin-bottom:24px;display:flex;align-items:center;gap:20px;}
.bus-banner-icon{font-size:42px;}
.bus-banner-info{flex:1;}
.bus-banner-num{font-size:22px;font-weight:900;color:#4ade80;}
.bus-banner-detail{font-size:13px;color:rgba(255,255,255,0.5);margin-top:4px;}
.scan-now-btn{display:inline-flex;align-items:center;gap:10px;padding:13px 24px;background:linear-gradient(135deg,#22c55e,#16a34a);border-radius:13px;color:#fff;font-size:14px;font-weight:800;text-decoration:none;transition:all 0.3s;box-shadow:0 6px 20px rgba(34,197,94,0.3);}
.scan-now-btn:hover{transform:translateY(-2px);box-shadow:0 10px 28px rgba(34,197,94,0.45);}

/* No bus warning */
.no-bus-warning{background:rgba(245,158,11,0.07);border:1px solid rgba(245,158,11,0.25);border-radius:14px;padding:18px 22px;display:flex;align-items:center;gap:14px;margin-bottom:24px;}
.no-bus-warning p{font-size:13px;color:rgba(255,193,7,0.8);}

/* Content grid */
.content-grid{display:grid;grid-template-columns:1fr 320px;gap:22px;}

/* Card */
.card{background:rgba(255,255,255,0.03);border:1px solid rgba(255,255,255,0.07);border-radius:18px;overflow:hidden;}
.card-head{padding:16px 22px;border-bottom:1px solid rgba(255,255,255,0.06);display:flex;align-items:center;justify-content:space-between;}
.card-head h3{font-size:14px;font-weight:700;}
.card-head a{font-size:12px;color:#4ade80;text-decoration:none;padding:5px 12px;border:1px solid rgba(34,197,94,0.3);border-radius:8px;}

table{width:100%;border-collapse:collapse;}
thead th{padding:10px 16px;background:rgba(0,0,0,0.2);color:rgba(255,255,255,0.3);font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:1px;text-align:left;}
tbody td{padding:12px 16px;font-size:13px;border-bottom:1px solid rgba(255,255,255,0.04);color:rgba(255,255,255,0.75);vertical-align:middle;}
tbody tr:last-child td{border-bottom:none;}
tbody tr:hover{background:rgba(34,197,94,0.03);}

.badge-board{background:rgba(34,197,94,0.12);color:#4ade80;border:1px solid rgba(34,197,94,0.2);padding:3px 10px;border-radius:20px;font-size:11px;font-weight:700;}
.badge-drop{background:rgba(66,153,225,0.12);color:#63b3ed;border:1px solid rgba(66,153,225,0.2);padding:3px 10px;border-radius:20px;font-size:11px;font-weight:700;}
.t-name{font-weight:700;color:#fff;}
.t-sub{font-size:11px;color:rgba(255,255,255,0.3);}
.empty-td{text-align:center;padding:36px;color:rgba(255,255,255,0.2);font-size:13px;}

/* Student list card */
.student-item{display:flex;align-items:center;gap:12px;padding:14px 20px;border-bottom:1px solid rgba(255,255,255,0.04);transition:background 0.2s;}
.student-item:last-child{border-bottom:none;}
.student-item:hover{background:rgba(34,197,94,0.03);}
.stu-avatar{width:38px;height:38px;background:linear-gradient(135deg,rgba(34,197,94,0.2),rgba(34,197,94,0.08));border:1px solid rgba(34,197,94,0.2);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:18px;flex-shrink:0;}
.stu-name{font-size:13px;font-weight:700;color:#fff;}
.stu-class{font-size:11px;color:rgba(255,255,255,0.35);margin-top:1px;}
.stu-qr{font-size:10px;color:rgba(34,197,94,0.5);font-family:monospace;margin-top:2px;}

::-webkit-scrollbar{width:4px;}
::-webkit-scrollbar-track{background:transparent;}
::-webkit-scrollbar-thumb{background:rgba(34,197,94,0.3);border-radius:4px;}
</style>
</head>
<body>

<!-- SIDEBAR -->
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
    <a href="${pageContext.request.contextPath}/driver/dashboard" class="sb-item active">
      <span class="sb-ico">📊</span><span>Dashboard</span>
    </a>
    <div class="sb-section">Actions</div>
    <a href="${pageContext.request.contextPath}/driver/scan" class="sb-item">
      <span class="sb-ico">📷</span><span>Scan QR Code</span>
    </a>
    <div class="sb-section">Account</div>
    <a href="${pageContext.request.contextPath}/driver/profile" class="sb-item">
      <span class="sb-ico">⚙️</span><span>My Profile</span>
    </a>
  </div>

  <div class="sb-footer">
    <a href="${pageContext.request.contextPath}/driver/logout" class="sb-logout">🚪 Logout</a>
  </div>
</div>

<!-- MAIN -->
<div class="main">
  <div class="topbar">
    <div class="topbar-left">
      <h1>👨‍✈️ Driver Dashboard</h1>
      <p>Welcome back, ${driver.name}! Here's your today's overview.</p>
    </div>
    <div class="topbar-right">
      <div class="live-badge"><div class="live-dot"></div>On Duty</div>
      <div class="clock-badge" id="liveClock">--:-- --</div>
    </div>
  </div>

  <div class="page-body">

    <!-- Stat cards -->
    <div class="stats-row">
      <div class="stat-card green">
        <div class="stat-icon">🎒</div>
        <div>
          <div class="stat-num">${students != null ? students.size() : 0}</div>
          <div class="stat-lbl">Total Students</div>
        </div>
      </div>
      <div class="stat-card blue">
        <div class="stat-icon">🟢</div>
        <div>
          <div class="stat-num">
            <c:set var="boardCount" value="0"/>
            <c:forEach var="a" items="${todayAttendance}">
              <c:if test="${a.eventType=='BOARDING'}"><c:set var="boardCount" value="${boardCount+1}"/></c:if>
            </c:forEach>
            ${boardCount}
          </div>
          <div class="stat-lbl">Boarded Today</div>
        </div>
      </div>
      <div class="stat-card yellow">
        <div class="stat-icon">🔵</div>
        <div>
          <div class="stat-num">
            <c:set var="dropCount" value="0"/>
            <c:forEach var="a" items="${todayAttendance}">
              <c:if test="${a.eventType=='DROPOFF'}"><c:set var="dropCount" value="${dropCount+1}"/></c:if>
            </c:forEach>
            ${dropCount}
          </div>
          <div class="stat-lbl">Dropped Off Today</div>
        </div>
      </div>
      <div class="stat-card purple">
        <div class="stat-icon">📋</div>
        <div>
          <div class="stat-num">${todayAttendance != null ? todayAttendance.size() : 0}</div>
          <div class="stat-lbl">Total Scans Today</div>
        </div>
      </div>
    </div>

    <!-- Bus banner / No bus warning -->
    <c:choose>
      <c:when test="${not empty driver.bus}">
        <div class="bus-banner">
          <div class="bus-banner-icon">🚌</div>
          <div class="bus-banner-info">
            <div class="bus-banner-num">${driver.bus.busNumber}</div>
            <div class="bus-banner-detail">🛣️ Route: ${driver.bus.route} &nbsp;|&nbsp; 💺 Capacity: ${driver.bus.capacity} seats</div>
          </div>
          <a href="${pageContext.request.contextPath}/driver/scan" class="scan-now-btn">📷 Start Scanning</a>
        </div>
      </c:when>
      <c:otherwise>
        <div class="no-bus-warning">
          <span style="font-size:28px;">⚠️</span>
          <p>No bus assigned to you yet. Please contact the admin to assign your bus.</p>
        </div>
      </c:otherwise>
    </c:choose>

    <!-- Content grid -->
    <div class="content-grid">

      <!-- Today's Attendance -->
      <div class="card">
        <div class="card-head">
          <h3>📋 Today's Attendance Log</h3>
        </div>
        <table>
          <thead>
            <tr><th>#</th><th>Student</th><th>Event</th><th>Time</th><th>Email</th></tr>
          </thead>
          <tbody>
            <c:forEach var="att" items="${todayAttendance}" varStatus="s">
              <tr>
                <td style="color:rgba(255,255,255,0.25);font-size:12px;">${s.count}</td>
                <td>
                  <div class="t-name">${att.student.name}</div>
                  <div class="t-sub">Class ${att.student.className}</div>
                </td>
                <td>
                  <c:choose>
                    <c:when test="${att.eventType=='BOARDING'}"><span class="badge-board">🟢 BOARDING</span></c:when>
                    <c:otherwise><span class="badge-drop">🔵 DROPOFF</span></c:otherwise>
                  </c:choose>
                </td>
                <td style="font-size:12px;color:rgba(255,255,255,0.5);">
                  <fmt:formatDate value="${att.scanTime}" pattern="hh:mm a"/>
                </td>
                <td style="font-size:12px;">
                  <c:choose>
                    <c:when test="${att.alertSent}"><span style="color:#4ade80;">✅</span></c:when>
                    <c:otherwise><span style="color:#fc8181;">❌</span></c:otherwise>
                  </c:choose>
                </td>
              </tr>
            </c:forEach>
            <c:if test="${empty todayAttendance}">
              <tr><td colspan="5" class="empty-td">📡 No scans today. Start scanning to record attendance!</td></tr>
            </c:if>
          </tbody>
        </table>
      </div>

      <!-- Assigned Students -->
      <div class="card">
        <div class="card-head">
          <h3>🎒 My Students</h3>
          <span style="font-size:12px;color:rgba(255,255,255,0.3);">${students != null ? students.size() : 0} assigned</span>
        </div>
        <c:choose>
          <c:when test="${not empty students}">
            <c:forEach var="stu" items="${students}">
              <div class="student-item">
                <div class="stu-avatar">🎒</div>
                <div>
                  <div class="stu-name">${stu.name}</div>
                  <div class="stu-class">Class ${stu.className} — ${stu.section}</div>
                  <div class="stu-qr">${stu.qrCode}</div>
                </div>
              </div>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <div style="text-align:center;padding:36px;color:rgba(255,255,255,0.2);font-size:13px;">
              No students assigned to your bus yet.
            </div>
          </c:otherwise>
        </c:choose>
      </div>

    </div>
  </div>
</div>

<script>
function updateClock(){
  var now=new Date(), h=now.getHours(), m=now.getMinutes(), s=now.getSeconds();
  var ampm=h>=12?'PM':'AM'; h=h%12; h=h?h:12;
  document.getElementById('liveClock').textContent=
    (h<10?'0':'')+h+':'+(m<10?'0':'')+m+':'+(s<10?'0':'')+s+' '+ampm;
}
updateClock(); setInterval(updateClock,1000);
</script>
</body>
</html>
