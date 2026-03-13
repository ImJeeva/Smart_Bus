<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<title>Drivers - SmartBus Admin</title>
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
.sb-badge{background:linear-gradient(135deg,#ffc107,#ff9800);color:#1a0a00;padding:2px 8px;border-radius:20px;font-size:10px;font-weight:700;}
.sb-footer{padding:20px 24px;border-top:1px solid rgba(255,193,7,0.1);}
.sb-logout{display:flex;align-items:center;gap:8px;color:rgba(255,100,100,0.7);text-decoration:none;font-size:13px;font-weight:500;padding:8px 12px;border-radius:10px;border:1px solid rgba(255,100,100,0.2);transition:all 0.3s;}
.sb-logout:hover{color:#ff6b6b;border-color:rgba(255,100,100,0.5);background:rgba(255,100,100,0.08);}
.main{margin-left:260px;flex:1;display:flex;flex-direction:column;}
.topbar{background:rgba(255,255,255,0.03);border-bottom:1px solid rgba(255,255,255,0.05);padding:20px 36px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:50;backdrop-filter:blur(10px);}
.topbar-left h1{font-size:24px;font-weight:800;}
.topbar-left p{font-size:13px;color:rgba(255,255,255,0.4);margin-top:2px;}
.btn-add{display:inline-flex;align-items:center;gap:10px;padding:12px 24px;background:linear-gradient(135deg,#ffc107,#ff6b00);border-radius:12px;color:#1a0a00;font-size:14px;font-weight:700;text-decoration:none;transition:all 0.3s;box-shadow:0 6px 20px rgba(255,193,7,0.35);}
.btn-add:hover{transform:translateY(-3px);box-shadow:0 10px 28px rgba(255,193,7,0.5);}
.page-body{padding:28px 36px;flex:1;}
.toolbar{display:flex;align-items:center;gap:16px;margin-bottom:24px;}
.search-box{position:relative;flex:1;max-width:360px;}
.search-box input{width:100%;padding:11px 16px 11px 42px;background:rgba(255,255,255,0.05);border:1px solid rgba(255,255,255,0.08);border-radius:12px;color:#fff;font-size:13px;font-family:'Poppins',sans-serif;outline:none;transition:all 0.3s;}
.search-box input::placeholder{color:rgba(255,255,255,0.2);}
.search-box input:focus{border-color:rgba(255,193,7,0.4);background:rgba(255,193,7,0.05);}
.search-icon{position:absolute;left:14px;top:50%;transform:translateY(-50%);font-size:16px;}
.total-pill{background:rgba(34,197,94,0.1);border:1px solid rgba(34,197,94,0.2);color:#4ade80;padding:8px 18px;border-radius:20px;font-size:12px;font-weight:700;}
.card{background:rgba(255,255,255,0.03);border:1px solid rgba(255,255,255,0.07);border-radius:20px;overflow:hidden;}
.card-head{padding:18px 24px;border-bottom:1px solid rgba(255,255,255,0.06);display:flex;align-items:center;justify-content:space-between;}
.card-head h3{font-size:15px;font-weight:700;}
table{width:100%;border-collapse:collapse;}
thead th{padding:12px 18px;background:rgba(0,0,0,0.25);color:rgba(255,255,255,0.3);font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:1.5px;text-align:left;}
tbody td{padding:0;border-bottom:1px solid rgba(255,255,255,0.04);}
tbody tr:last-child td{border-bottom:none;}
tbody tr:hover{background:rgba(255,193,7,0.03);}
.td-inner{padding:14px 18px;display:flex;align-items:center;}
.driver-cell{display:flex;align-items:center;gap:12px;}
.driver-avatar{width:42px;height:42px;border-radius:12px;background:linear-gradient(135deg,rgba(34,197,94,0.25),rgba(34,197,94,0.1));display:flex;align-items:center;justify-content:center;font-size:22px;flex-shrink:0;}
.driver-name{font-size:14px;font-weight:700;color:#fff;}
.driver-id{font-size:10px;color:rgba(255,255,255,0.3);margin-top:1px;}
.driver-email{font-size:12px;color:rgba(255,255,255,0.5);}
.driver-phone{font-size:11px;color:rgba(255,255,255,0.35);font-family:monospace;}
.bus-badge{display:inline-flex;align-items:center;gap:5px;background:rgba(255,193,7,0.1);border:1px solid rgba(255,193,7,0.2);color:#ffc107;padding:4px 12px;border-radius:20px;font-size:11px;font-weight:700;}
.no-bus{color:rgba(255,255,255,0.2);font-size:12px;font-style:italic;}
.license-badge{font-size:11px;color:rgba(167,139,250,0.8);font-family:monospace;background:rgba(167,139,250,0.08);border:1px solid rgba(167,139,250,0.15);padding:3px 10px;border-radius:8px;}
.actions{display:flex;gap:6px;}
.act-btn{display:inline-flex;align-items:center;gap:5px;padding:6px 12px;border-radius:8px;font-size:11px;font-weight:600;text-decoration:none;transition:all 0.2s;border:1px solid transparent;}
.act-btn.edit{background:rgba(66,153,225,0.1);border-color:rgba(66,153,225,0.2);color:#63b3ed;}
.act-btn.del{background:rgba(245,101,101,0.1);border-color:rgba(245,101,101,0.2);color:#fc8181;}
.act-btn.edit:hover{background:rgba(66,153,225,0.2);transform:translateY(-1px);}
.act-btn.del:hover{background:rgba(245,101,101,0.2);transform:translateY(-1px);}
.empty-state{text-align:center;padding:64px 32px;}
.empty-icon{font-size:64px;display:block;margin-bottom:16px;animation:eb 2s ease-in-out infinite;}
@keyframes eb{0%,100%{transform:translateY(0);}50%{transform:translateY(-10px);}}
.empty-title{font-size:18px;font-weight:700;color:rgba(255,255,255,0.4);margin-bottom:8px;}
.empty-link{display:inline-flex;align-items:center;gap:8px;padding:11px 24px;background:linear-gradient(135deg,#ffc107,#ff6b00);border-radius:10px;color:#1a0a00;font-size:13px;font-weight:700;text-decoration:none;margin-top:16px;}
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
    <a href="${pageContext.request.contextPath}/admin/driver/list"  class="sb-item active"><span class="sb-ico">👨‍✈️</span><span>Drivers</span><span class="sb-badge">${drivers.size()}</span></a>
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
      <h1>👨‍✈️ Driver Management</h1>
      <p>Add, edit and manage all bus drivers</p>
    </div>
    <a href="${pageContext.request.contextPath}/admin/driver/add" class="btn-add">➕ Add New Driver</a>
  </div>

  <div class="page-body">
    <div class="toolbar">
      <div class="search-box">
        <span class="search-icon">🔍</span>
        <input type="text" id="searchInput" placeholder="Search name, email, bus..." onkeyup="filterTable()"/>
      </div>
      <div class="total-pill">👨‍✈️ ${drivers.size()} Drivers Total</div>
    </div>

    <div class="card">
      <div class="card-head"><h3>All Registered Drivers</h3></div>
      <table id="driverTable">
        <thead>
          <tr><th>#</th><th>Driver</th><th>Contact</th><th>License</th><th>Assigned Bus</th><th>Actions</th></tr>
        </thead>
        <tbody>
          <c:forEach var="d" items="${drivers}" varStatus="s">
            <tr>
              <td><div class="td-inner" style="color:rgba(255,255,255,0.25);font-size:12px;">${s.count}</div></td>
              <td><div class="td-inner">
                <div class="driver-cell">
                  <div class="driver-avatar">👨‍✈️</div>
                  <div>
                    <div class="driver-name">${d.name}</div>
                    <div class="driver-id">ID #${d.driverId}</div>
                  </div>
                </div>
              </div></td>
              <td><div class="td-inner">
                <div>
                  <div class="driver-email">✉️ ${d.email}</div>
                  <div class="driver-phone">📞 ${d.phone}</div>
                </div>
              </div></td>
              <td><div class="td-inner">
                <c:choose>
                  <c:when test="${not empty d.licenseNumber}"><span class="license-badge">${d.licenseNumber}</span></c:when>
                  <c:otherwise><span class="no-bus">—</span></c:otherwise>
                </c:choose>
              </div></td>
              <td><div class="td-inner">
                <c:choose>
                  <c:when test="${not empty d.bus}"><span class="bus-badge">🚌 ${d.bus.busNumber}</span></c:when>
                  <c:otherwise><span class="no-bus">Not assigned</span></c:otherwise>
                </c:choose>
              </div></td>
              <td><div class="td-inner">
                <div class="actions">
                  <a href="${pageContext.request.contextPath}/admin/driver/edit/${d.driverId}" class="act-btn edit">✏️ Edit</a>
                  <a href="${pageContext.request.contextPath}/admin/driver/delete/${d.driverId}" class="act-btn del" onclick="return confirm('Delete driver ${d.name}?')">🗑️ Del</a>
                </div>
              </div></td>
            </tr>
          </c:forEach>
          <c:if test="${empty drivers}">
            <tr><td colspan="6">
              <div class="empty-state">
                <span class="empty-icon">👨‍✈️</span>
                <div class="empty-title">No drivers registered yet!</div>
                <a href="${pageContext.request.contextPath}/admin/driver/add" class="empty-link">➕ Add First Driver</a>
              </div>
            </td></tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>
</div>

<script>
function filterTable(){
  var input=document.getElementById('searchInput').value.toLowerCase();
  document.querySelectorAll('#driverTable tbody tr').forEach(function(r){
    r.style.display=r.textContent.toLowerCase().includes(input)?'':'none';
  });
}
</script>
</body>
</html>
