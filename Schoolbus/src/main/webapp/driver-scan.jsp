<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<title>Scan QR - SmartBus Driver</title>
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%23ffc107'/><text y='46' x='6' font-size='42'>🚌</text></svg>">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">
<!-- jsQR — much faster than ZXing, works in real-time at 30fps -->
<script src="https://cdn.jsdelivr.net/npm/jsqr@1.4.0/dist/jsQR.min.js"></script>
<!-- PDF.js for reading QR from PDF files -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/pdf.js/3.11.174/pdf.min.js"></script>
<style>
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'Poppins',sans-serif;background:#0a0f0a;color:#fff;display:flex;min-height:100vh;}

/* SIDEBAR */
.sidebar{width:260px;min-height:100vh;background:linear-gradient(180deg,#050f05,#0a1f0a,#050f05);border-right:1px solid rgba(34,197,94,0.12);display:flex;flex-direction:column;position:fixed;top:0;left:0;height:100vh;z-index:100;}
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

/* MAIN */
.main{margin-left:260px;flex:1;display:flex;flex-direction:column;}
.topbar{background:rgba(255,255,255,0.02);border-bottom:1px solid rgba(34,197,94,0.08);padding:20px 36px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:50;backdrop-filter:blur(10px);}
.topbar-left h1{font-size:24px;font-weight:800;}
.topbar-left p{font-size:13px;color:rgba(255,255,255,0.4);margin-top:2px;}
.live-badge{display:flex;align-items:center;gap:8px;background:rgba(34,197,94,0.1);border:1px solid rgba(34,197,94,0.25);padding:8px 16px;border-radius:20px;font-size:12px;font-weight:600;color:#4ade80;}
.live-dot{width:7px;height:7px;background:#22c55e;border-radius:50%;animation:ldPulse 1.5s infinite;}
@keyframes ldPulse{0%,100%{box-shadow:0 0 0 0 rgba(34,197,94,0.6);}50%{box-shadow:0 0 0 7px rgba(34,197,94,0);}}

.page-body{padding:28px 36px;flex:1;}
.scan-layout{display:grid;grid-template-columns:1fr 1fr;gap:24px;align-items:start;}

/* Step cards */
.step-card{background:rgba(255,255,255,0.03);border:1px solid rgba(255,255,255,0.07);border-radius:20px;padding:24px;margin-bottom:20px;transition:border-color 0.3s;}
.step-card.active-step{border-color:rgba(34,197,94,0.3);background:rgba(34,197,94,0.03);}
.step-header{display:flex;align-items:center;gap:12px;margin-bottom:18px;}
.step-num{width:32px;height:32px;background:linear-gradient(135deg,#22c55e,#16a34a);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:14px;font-weight:800;color:#fff;box-shadow:0 4px 12px rgba(34,197,94,0.4);flex-shrink:0;}
.step-title{font-size:15px;font-weight:700;}
.step-sub{font-size:11px;color:rgba(255,255,255,0.35);margin-top:2px;}

.bus-info-chip{display:flex;align-items:center;gap:12px;background:rgba(34,197,94,0.08);border:1px solid rgba(34,197,94,0.2);border-radius:13px;padding:14px 18px;margin-bottom:16px;}
.bus-chip-icon{font-size:28px;}
.bus-chip-num{font-size:16px;font-weight:800;color:#4ade80;}
.bus-chip-detail{font-size:11px;color:rgba(255,255,255,0.4);margin-top:2px;}
.bus-chip-badge{margin-left:auto;background:rgba(34,197,94,0.15);color:#4ade80;border:1px solid rgba(34,197,94,0.25);padding:4px 12px;border-radius:20px;font-size:11px;font-weight:700;}

.form-group{margin-bottom:16px;}
.form-group label{display:flex;align-items:center;gap:6px;color:rgba(255,255,255,0.5);font-size:11px;font-weight:600;letter-spacing:1px;text-transform:uppercase;margin-bottom:8px;}
.form-group select{width:100%;padding:13px 16px;background:rgba(255,255,255,0.06);border:1.5px solid rgba(255,255,255,0.08);border-radius:12px;color:#fff;font-size:13px;font-family:'Poppins',sans-serif;outline:none;appearance:none;transition:all 0.3s;}
.form-group select option{background:#0a1f0a;color:#fff;}
.form-group select:focus{border-color:rgba(34,197,94,0.5);background:rgba(34,197,94,0.05);}

/* ===== SCAN MODE TABS ===== */
.scan-mode-tabs{display:flex;gap:8px;margin-bottom:18px;}
.smt{flex:1;padding:11px;border-radius:11px;border:1.5px solid rgba(255,255,255,0.08);background:rgba(255,255,255,0.04);color:rgba(255,255,255,0.5);font-size:12px;font-weight:700;font-family:'Poppins',sans-serif;cursor:pointer;transition:all 0.3s;display:flex;align-items:center;justify-content:center;gap:7px;}
.smt.active{background:rgba(34,197,94,0.12);border-color:rgba(34,197,94,0.4);color:#4ade80;}
.smt:hover:not(.active){border-color:rgba(34,197,94,0.25);color:rgba(255,255,255,0.75);}

/* ===== CAMERA MODE ===== */
.camera-wrap{position:relative;border-radius:16px;overflow:hidden;margin-bottom:16px;background:#000;border:2px solid rgba(255,255,255,0.06);min-height:220px;}
.camera-wrap.scanning{border-color:rgba(34,197,94,0.5);box-shadow:0 0 30px rgba(34,197,94,0.12);}
.cam-corner{position:absolute;width:22px;height:22px;z-index:5;}
.cam-corner.tl{top:10px;left:10px;border-top:3px solid #22c55e;border-left:3px solid #22c55e;border-radius:3px 0 0 0;}
.cam-corner.tr{top:10px;right:10px;border-top:3px solid #22c55e;border-right:3px solid #22c55e;border-radius:0 3px 0 0;}
.cam-corner.bl{bottom:10px;left:10px;border-bottom:3px solid #22c55e;border-left:3px solid #22c55e;border-radius:0 0 0 3px;}
.cam-corner.br{bottom:10px;right:10px;border-bottom:3px solid #22c55e;border-right:3px solid #22c55e;border-radius:0 0 3px 0;}
.scan-laser{position:absolute;left:10px;right:10px;height:2px;background:linear-gradient(90deg,transparent,#22c55e,rgba(34,197,94,0.8),#22c55e,transparent);display:none;z-index:4;border-radius:2px;box-shadow:0 0 12px rgba(34,197,94,0.8);}
.camera-wrap.scanning .scan-laser{display:block;animation:laserScan 1.5s ease-in-out infinite;}
@keyframes laserScan{0%{top:10px;}50%{top:calc(100% - 12px);}100%{top:10px;}}
/* Hidden canvas for jsQR processing */
#qrCanvas{display:none;}
video#cameraPreview{width:100%;display:block;object-fit:cover;}
.cam-placeholder{min-height:220px;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:10px;padding:32px;}
.cam-ph-icon{font-size:48px;animation:camBounce 2s ease-in-out infinite;}
@keyframes camBounce{0%,100%{transform:scale(1);}50%{transform:scale(1.1);}}
.cam-ph-text{font-size:13px;color:rgba(255,255,255,0.3);text-align:center;line-height:1.6;}
.fps-badge{position:absolute;top:8px;left:50%;transform:translateX(-50%);background:rgba(0,0,0,0.6);color:#4ade80;font-size:10px;font-weight:700;padding:3px 10px;border-radius:20px;z-index:6;display:none;}
.camera-wrap.scanning .fps-badge{display:block;}

/* ===== UPLOAD MODE ===== */
.upload-zone{border:2px dashed rgba(34,197,94,0.3);border-radius:16px;padding:36px 24px;text-align:center;cursor:pointer;transition:all 0.3s;background:rgba(34,197,94,0.03);position:relative;margin-bottom:16px;display:none;}
.upload-zone:hover,.upload-zone.dragover{border-color:rgba(34,197,94,0.6);background:rgba(34,197,94,0.07);}
.upload-zone input[type=file]{position:absolute;inset:0;width:100%;height:100%;opacity:0;cursor:pointer;}
.uz-icon{font-size:44px;margin-bottom:12px;display:block;}
.uz-title{font-size:14px;font-weight:700;color:#fff;margin-bottom:6px;}
.uz-sub{font-size:12px;color:rgba(255,255,255,0.4);line-height:1.6;}
.uz-types{display:flex;gap:8px;justify-content:center;margin-top:14px;flex-wrap:wrap;}
.uz-type{padding:4px 12px;border-radius:20px;font-size:11px;font-weight:700;border:1px solid;}
.uz-type.img{background:rgba(34,197,94,0.1);border-color:rgba(34,197,94,0.3);color:#4ade80;}
.uz-type.pdf{background:rgba(239,68,68,0.1);border-color:rgba(239,68,68,0.3);color:#fca5a5;}
/* Upload preview */
.upload-preview{display:none;border-radius:13px;overflow:hidden;margin-bottom:16px;position:relative;border:2px solid rgba(34,197,94,0.3);}
.upload-preview img{width:100%;display:block;max-height:240px;object-fit:contain;background:#0a0f0a;}
.upload-preview-overlay{position:absolute;inset:0;display:flex;align-items:center;justify-content:center;background:rgba(0,0,0,0.55);}
.processing-spinner{width:40px;height:40px;border:3px solid rgba(34,197,94,0.2);border-top-color:#22c55e;border-radius:50%;animation:spin 0.7s linear infinite;}
@keyframes spin{to{transform:rotate(360deg);}}
.btn-clear-upload{position:absolute;top:8px;right:8px;background:rgba(0,0,0,0.6);color:#fff;border:none;border-radius:8px;padding:5px 10px;font-size:11px;cursor:pointer;z-index:5;}

/* Buttons */
.btn-start{width:100%;padding:14px;background:linear-gradient(135deg,#22c55e,#16a34a);border:none;border-radius:12px;color:#fff;font-size:14px;font-weight:800;font-family:'Poppins',sans-serif;cursor:pointer;transition:all 0.3s;box-shadow:0 6px 20px rgba(34,197,94,0.35);}
.btn-start:hover{transform:translateY(-2px);box-shadow:0 10px 28px rgba(34,197,94,0.5);}
.btn-stop{width:100%;padding:14px;background:rgba(245,101,101,0.1);border:1.5px solid rgba(245,101,101,0.3);border-radius:12px;color:#fc8181;font-size:14px;font-weight:700;font-family:'Poppins',sans-serif;cursor:pointer;transition:all 0.3s;display:none;margin-top:10px;}
.btn-stop:hover{background:rgba(245,101,101,0.18);}

/* Result */
.result-box{border-radius:16px;padding:16px 20px;margin-bottom:20px;display:flex;align-items:center;gap:14px;background:rgba(255,255,255,0.04);border:1.5px solid rgba(255,255,255,0.08);transition:all 0.4s;min-height:70px;}
.result-box.success{background:rgba(34,197,94,0.1);border-color:rgba(34,197,94,0.35);box-shadow:0 6px 20px rgba(34,197,94,0.1);}
.result-box.error{background:rgba(245,101,101,0.1);border-color:rgba(245,101,101,0.35);}
.result-box.processing{background:rgba(34,197,94,0.07);border-color:rgba(34,197,94,0.3);}
.res-icon{font-size:32px;flex-shrink:0;}
.res-name{font-size:15px;font-weight:800;color:#fff;margin-bottom:3px;}
.res-detail{font-size:12px;color:rgba(255,255,255,0.45);line-height:1.5;}
.res-time{font-size:11px;font-weight:600;color:rgba(255,255,255,0.3);white-space:nowrap;flex-shrink:0;}

/* Scan log */
.scan-log{background:rgba(255,255,255,0.03);border:1px solid rgba(255,255,255,0.07);border-radius:20px;overflow:hidden;}
.log-head{padding:16px 20px;border-bottom:1px solid rgba(255,255,255,0.06);display:flex;align-items:center;justify-content:space-between;}
.log-head h3{font-size:14px;font-weight:700;}
.log-count{background:linear-gradient(135deg,#22c55e,#16a34a);color:#fff;padding:3px 12px;border-radius:20px;font-size:11px;font-weight:800;}
table{width:100%;border-collapse:collapse;}
thead th{padding:10px 16px;background:rgba(0,0,0,0.2);color:rgba(255,255,255,0.3);font-size:10px;font-weight:700;text-transform:uppercase;letter-spacing:1px;text-align:left;}
tbody td{padding:12px 16px;font-size:13px;border-bottom:1px solid rgba(255,255,255,0.04);color:rgba(255,255,255,0.75);vertical-align:middle;}
.badge-board{background:rgba(34,197,94,0.15);border:1px solid rgba(34,197,94,0.25);color:#4ade80;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:700;}
.badge-drop{background:rgba(66,153,225,0.15);border:1px solid rgba(66,153,225,0.25);color:#63b3ed;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:700;}
.badge-method{background:rgba(255,255,255,0.06);color:rgba(255,255,255,0.35);padding:2px 8px;border-radius:10px;font-size:10px;font-weight:600;}
.empty-log{text-align:center;padding:28px;color:rgba(255,255,255,0.2);font-size:13px;}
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
    <a href="${pageContext.request.contextPath}/driver/dashboard" class="sb-item"><span class="sb-ico">📊</span><span>Dashboard</span></a>
    <div class="sb-section">Actions</div>
    <a href="${pageContext.request.contextPath}/driver/scan" class="sb-item active"><span class="sb-ico">📷</span><span>Scan QR Code</span></a>
    <div class="sb-section">Account</div>
    <a href="${pageContext.request.contextPath}/driver/profile" class="sb-item"><span class="sb-ico">⚙️</span><span>My Profile</span></a>
  </div>
  <div class="sb-footer">
    <a href="${pageContext.request.contextPath}/driver/logout" class="sb-logout">🚪 Logout</a>
  </div>
</div>

<!-- MAIN -->
<div class="main">
  <div class="topbar">
    <div class="topbar-left">
      <h1>📷 QR Scanner</h1>
      <p>Scan student QR codes — camera or upload image/PDF</p>
    </div>
    <div class="live-badge"><div class="live-dot"></div>Scanner Ready</div>
  </div>

  <div class="page-body">
    <div class="scan-layout">

      <!-- LEFT COLUMN -->
      <div>
        <!-- Step 1: Bus -->
        <div class="step-card active-step">
          <div class="step-header">
            <div class="step-num">1</div>
            <div><div class="step-title">Your Bus</div><div class="step-sub">Auto-assigned from your profile</div></div>
          </div>
          <c:choose>
            <c:when test="${not empty driver.bus}">
              <div class="bus-info-chip">
                <div class="bus-chip-icon">🚌</div>
                <div><div class="bus-chip-num">${driver.bus.busNumber}</div><div class="bus-chip-detail">🛣️ ${driver.bus.route}</div></div>
                <span class="bus-chip-badge">✅ Assigned</span>
              </div>
              <input type="hidden" id="busId" value="${driver.bus.busId}"/>
            </c:when>
            <c:otherwise>
              <div class="form-group">
                <label>🚌 Select Bus</label>
                <select id="busId">
                  <option value="">-- Select Bus --</option>
                  <c:forEach var="bus" items="${buses}">
                    <option value="${bus.busId}">${bus.busNumber} — ${bus.driverName}</option>
                  </c:forEach>
                </select>
              </div>
            </c:otherwise>
          </c:choose>
          <div class="form-group" style="margin-bottom:0;">
            <label>📍 Event Type</label>
            <select id="eventType">
              <option value="BOARDING">🟢 BOARDING — Getting on bus</option>
              <option value="DROPOFF">🔵 DROPOFF — Getting off bus</option>
            </select>
          </div>
        </div>

        <!-- Step 2: Scan -->
        <div class="step-card" id="step2Card">
          <div class="step-header">
            <div class="step-num">2</div>
            <div><div class="step-title">Scan Student QR</div><div class="step-sub">Choose camera or upload image / PDF</div></div>
          </div>

          <!-- MODE TABS -->
          <div class="scan-mode-tabs">
            <button class="smt active" id="tabCamera" onclick="switchMode('camera')">📷 Camera Scan</button>
            <button class="smt" id="tabUpload" onclick="switchMode('upload')">📁 Upload Image/PDF</button>
          </div>

          <!-- CAMERA MODE -->
          <div id="cameraMode">
            <div class="camera-wrap" id="cameraBox">
              <div class="cam-corner tl"></div><div class="cam-corner tr"></div>
              <div class="cam-corner bl"></div><div class="cam-corner br"></div>
              <div class="scan-laser"></div>
              <div class="fps-badge" id="fpsBadge">⚡ Scanning...</div>
              <canvas id="qrCanvas" style="display:none;"></canvas>
              <video id="cameraPreview" style="display:none;" playsinline muted></video>
              <div class="cam-placeholder" id="camPlaceholder">
                <div class="cam-ph-icon">📷</div>
                <div class="cam-ph-text">Click <strong>Start Camera</strong> to begin fast QR scanning<br><small style="opacity:0.5;">jsQR engine — detects in milliseconds</small></div>
              </div>
            </div>
            <button onclick="startScanner()" id="startBtn" class="btn-start">⚡ Start Camera Scanner</button>
            <button onclick="stopScanner()" id="stopBtn" class="btn-stop">⏹ Stop Camera</button>
          </div>

          <!-- UPLOAD MODE -->
          <div id="uploadMode" style="display:none;">
            <div class="upload-zone" id="uploadZone" onclick="document.getElementById('qrFileInput').click()">
              <input type="file" id="qrFileInput" accept="image/*,.pdf,image/jpeg,image/png,image/webp" onchange="handleFileUpload(event)" style="display:none;"/>
              <span class="uz-icon">📤</span>
              <div class="uz-title">Tap here to choose file</div>
              <div class="uz-sub">Upload any image with QR code, or a PDF containing the QR.<br>Works with screenshots, WhatsApp photos, printed QR cards.</div>
              <div class="uz-types">
                <span class="uz-type img">📸 JPG / PNG</span>
                <span class="uz-type img">🖼️ Screenshot</span>
                <span class="uz-type pdf">📄 PDF File</span>
              </div>
            </div>
            <button onclick="document.getElementById('qrFileInput').click()" id="uploadBtn" style="display:none;width:100%;padding:14px;background:linear-gradient(135deg,#22c55e,#16a34a);border:none;border-radius:12px;color:#fff;font-size:14px;font-weight:800;font-family:'Poppins',sans-serif;cursor:pointer;margin-bottom:16px;">📁 Choose Image or PDF</button>
            <!-- Preview area -->
            <div class="upload-preview" id="uploadPreview">
              <img id="previewImg" src="" alt="QR Preview"/>
              <div class="upload-preview-overlay" id="processingOverlay" style="display:none;">
                <div class="processing-spinner"></div>
              </div>
              <button class="btn-clear-upload" onclick="clearUpload()">✕ Clear</button>
            </div>
          </div>
        </div>
      </div>

      <!-- RIGHT COLUMN -->
      <div>
        <div class="result-box" id="resultBox">
          <span class="res-icon">📡</span>
          <div><div class="res-name">Waiting for scan...</div><div class="res-detail">Start camera or upload a QR image/PDF</div></div>
        </div>

        <div class="scan-log">
          <div class="log-head">
            <h3>✅ Scanned This Session</h3>
            <span class="log-count" id="scanCount">0 scanned</span>
          </div>
          <table>
            <thead><tr><th>#</th><th>Student</th><th>Event</th><th>Method</th><th>Time</th></tr></thead>
            <tbody id="logBody">
              <tr><td colspan="5" class="empty-log">📋 No scans yet this session</td></tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </div>
</div>

<script>
// ===== GLOBAL STATE =====
var scanCount  = 0;
var lastScanned = '';
var firstRow   = true;
var scanning   = false;
var animFrame  = null;
var videoStream = null;

// PDF.js worker
pdfjsLib.GlobalWorkerOptions.workerSrc = 'https://cdnjs.cloudflare.com/ajax/libs/pdf.js/3.11.174/pdf.worker.min.js';

// ===== MODE SWITCH =====
function switchMode(mode) {
  if (mode === 'camera') {
    document.getElementById('tabCamera').classList.add('active');
    document.getElementById('tabUpload').classList.remove('active');
    document.getElementById('cameraMode').style.display = 'block';
    document.getElementById('uploadMode').style.display = 'none';
    stopScanner();
  } else {
    document.getElementById('tabUpload').classList.add('active');
    document.getElementById('tabCamera').classList.remove('active');
    document.getElementById('uploadMode').style.display = 'block';
    document.getElementById('cameraMode').style.display = 'none';
    document.getElementById('uploadBtn').style.display = 'block';
    stopScanner();
  }
}

// ===== FAST CAMERA SCANNER (jsQR @ 30fps) =====
function startScanner() {
  var busId = document.getElementById('busId').value;
  if (!busId) { alert('⚠️ No bus assigned. Contact admin.'); return; }

  document.getElementById('startBtn').style.display = 'none';
  document.getElementById('stopBtn').style.display  = 'block';
  document.getElementById('camPlaceholder').style.display = 'none';
  document.getElementById('cameraBox').classList.add('scanning');
  document.getElementById('step2Card').classList.add('active-step');

  // Request rear camera for mobile (environment), fallback to any
  var constraints = {
    video: {
      facingMode: { ideal: 'environment' },
      width:  { ideal: 1280 },
      height: { ideal: 720 }
    }
  };

  navigator.mediaDevices.getUserMedia(constraints)
    .then(function(stream) {
      videoStream = stream;
      var video = document.getElementById('cameraPreview');
      video.srcObject = stream;
      video.style.display = 'block';
      video.setAttribute('playsinline', true);
      video.play();
      scanning = true;
      video.addEventListener('loadedmetadata', function() {
        scanLoop();
      });
    })
    .catch(function(err) {
      alert('Camera error: ' + err.message + '\nTry the Upload tab instead.');
      stopScanner();
    });
}

function scanLoop() {
  if (!scanning) return;
  var video  = document.getElementById('cameraPreview');
  var canvas = document.getElementById('qrCanvas');
  var ctx    = canvas.getContext('2d');

  if (video.readyState === video.HAVE_ENOUGH_DATA) {
    canvas.width  = video.videoWidth;
    canvas.height = video.videoHeight;
    ctx.drawImage(video, 0, 0, canvas.width, canvas.height);
    var imageData = ctx.getImageData(0, 0, canvas.width, canvas.height);

    // jsQR is synchronous and extremely fast
    var code = jsQR(imageData.data, imageData.width, imageData.height, {
      inversionAttempts: 'dontInvert' // fastest mode
    });

    if (code && code.data) {
      var qrText = code.data.trim();
      if (qrText !== lastScanned) {
        lastScanned = qrText;
        setTimeout(function() { lastScanned = ''; }, 3000);
        sendScan(qrText, document.getElementById('busId').value, document.getElementById('eventType').value, 'Camera');
      }
    }
  }
  animFrame = requestAnimationFrame(scanLoop);
}

function stopScanner() {
  scanning = false;
  if (animFrame) { cancelAnimationFrame(animFrame); animFrame = null; }
  if (videoStream) {
    videoStream.getTracks().forEach(function(t) { t.stop(); });
    videoStream = null;
  }
  var video = document.getElementById('cameraPreview');
  video.srcObject = null;
  video.style.display  = 'none';
  document.getElementById('camPlaceholder').style.display = 'block';
  document.getElementById('startBtn').style.display = 'block';
  document.getElementById('stopBtn').style.display  = 'none';
  document.getElementById('cameraBox').classList.remove('scanning');
}

// ===== IMAGE/PDF UPLOAD =====
function handleFileUpload(event) {
  var file = event.target.files[0];
  if (!file) return;

  var busId = document.getElementById('busId').value;
  if (!busId) { alert('⚠️ Select event type and bus first.'); return; }

  var preview = document.getElementById('uploadPreview');
  preview.style.display = 'block';
  document.getElementById('uploadZone').style.display = 'none';

  if (file.type === 'application/pdf') {
    readQRFromPDF(file);
  } else {
    readQRFromImage(file);
  }
}

function readQRFromImage(file) {
  var reader = new FileReader();
  reader.onload = function(e) {
    var img = new Image();
    img.onload = function() {
      document.getElementById('previewImg').src = e.target.result;
      document.getElementById('processingOverlay').style.display = 'flex';

      // Use canvas to extract image data for jsQR
      var canvas = document.createElement('canvas');
      canvas.width  = img.width;
      canvas.height = img.height;
      var ctx = canvas.getContext('2d');
      ctx.drawImage(img, 0, 0);
      var imageData = ctx.getImageData(0, 0, canvas.width, canvas.height);

      // Try normal orientation first, then inverted
      var code = jsQR(imageData.data, imageData.width, imageData.height, {
        inversionAttempts: 'attemptBoth'
      });

      document.getElementById('processingOverlay').style.display = 'none';

      if (code && code.data) {
        sendScan(code.data.trim(), document.getElementById('busId').value, document.getElementById('eventType').value, 'Upload');
      } else {
        // Try with enhanced contrast
        tryEnhancedScan(canvas, ctx, img);
      }
    };
    img.src = e.target.result;
  };
  reader.readAsDataURL(file);
}

function tryEnhancedScan(canvas, ctx, img) {
  // Scale up small images for better QR detection
  if (img.width < 400 || img.height < 400) {
    canvas.width  = img.width  * 2;
    canvas.height = img.height * 2;
    ctx.drawImage(img, 0, 0, canvas.width, canvas.height);
  }
  var imageData = ctx.getImageData(0, 0, canvas.width, canvas.height);
  var code = jsQR(imageData.data, imageData.width, imageData.height, {
    inversionAttempts: 'attemptBoth'
  });
  if (code && code.data) {
    sendScan(code.data.trim(), document.getElementById('busId').value, document.getElementById('eventType').value, 'Upload');
  } else {
    showUploadError('No QR code found in this image. Try a clearer photo.');
  }
}

function readQRFromPDF(file) {
  document.getElementById('previewImg').src = '';
  document.getElementById('processingOverlay').style.display = 'flex';

  var reader = new FileReader();
  reader.onload = function(e) {
    var typedArray = new Uint8Array(e.target.result);
    pdfjsLib.getDocument({ data: typedArray }).promise.then(function(pdf) {
      // Scan all pages, stop on first QR found
      scanPDFPage(pdf, 1);
    }).catch(function(err) {
      document.getElementById('processingOverlay').style.display = 'none';
      showUploadError('Could not read PDF: ' + err.message);
    });
  };
  reader.readAsArrayBuffer(file);
}

function scanPDFPage(pdf, pageNum) {
  if (pageNum > pdf.numPages) {
    document.getElementById('processingOverlay').style.display = 'none';
    showUploadError('No QR code found in PDF. Try uploading an image instead.');
    return;
  }
  pdf.getPage(pageNum).then(function(page) {
    var scale = 2.0; // High resolution for better QR detection
    var viewport = page.getViewport({ scale: scale });
    var canvas = document.createElement('canvas');
    canvas.width  = viewport.width;
    canvas.height = viewport.height;
    var ctx = canvas.getContext('2d');
    page.render({ canvasContext: ctx, viewport: viewport }).promise.then(function() {
      // Show PDF preview
      document.getElementById('previewImg').src = canvas.toDataURL();
      var imageData = ctx.getImageData(0, 0, canvas.width, canvas.height);
      var code = jsQR(imageData.data, imageData.width, imageData.height, {
        inversionAttempts: 'attemptBoth'
      });
      document.getElementById('processingOverlay').style.display = 'none';
      if (code && code.data) {
        sendScan(code.data.trim(), document.getElementById('busId').value, document.getElementById('eventType').value, 'PDF');
      } else {
        scanPDFPage(pdf, pageNum + 1); // Try next page
      }
    });
  });
}

function showUploadError(msg) {
  var box = document.getElementById('resultBox');
  box.className = 'result-box error';
  box.innerHTML = '<span class="res-icon">❌</span><div><div class="res-name">QR Not Found</div><div class="res-detail">' + msg + '</div></div>';
}

function clearUpload() {
  document.getElementById('uploadPreview').style.display = 'none';
  document.getElementById('uploadZone').style.display = 'block';
  document.getElementById('qrFileInput').value = '';
  document.getElementById('previewImg').src = '';
  document.getElementById('resultBox').className = 'result-box';
  document.getElementById('resultBox').innerHTML = '<span class="res-icon">📡</span><div><div class="res-name">Ready for next scan</div><div class="res-detail">Upload another image or PDF</div></div>';
}

// Drag and drop support
var uploadZone = document.getElementById('uploadZone');
uploadZone.addEventListener('dragover', function(e) { e.preventDefault(); this.classList.add('dragover'); });
uploadZone.addEventListener('dragleave', function() { this.classList.remove('dragover'); });
uploadZone.addEventListener('drop', function(e) {
  e.preventDefault(); this.classList.remove('dragover');
  var file = e.dataTransfer.files[0];
  if (file) { handleFileUpload({ target: { files: [file] } }); }
});

// ===== SEND SCAN TO SERVER =====
function sendScan(qrCode, busId, eventType, method) {
  var box = document.getElementById('resultBox');
  box.className = 'result-box processing';
  box.innerHTML = '<span class="res-icon">⏳</span><div><div class="res-name">Processing...</div><div class="res-detail">' + qrCode + '</div></div>';

  fetch('${pageContext.request.contextPath}/driver/scan/process', {
    method: 'POST',
    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
    body: 'qrCode=' + encodeURIComponent(qrCode) + '&busId=' + encodeURIComponent(busId) + '&eventType=' + encodeURIComponent(eventType)
  })
  .then(function(r) { return r.text(); })
  .then(function(text) {
    if (text.startsWith('SUCCESS')) {
      var parts = text.split('|'), name = parts[1], evt = parts[2], time = parts[3];
      box.className = 'result-box success';
      box.innerHTML = '<span class="res-icon">✅</span><div class="res-info"><div class="res-name">' + name + '</div><div class="res-detail">' + (evt === 'BOARDING' ? '🟢 Boarded successfully' : '🔵 Dropped off successfully') + ' • Parent email sent ✉️</div></div><div class="res-time">' + time + '</div>';
      scanCount++;
      document.getElementById('scanCount').textContent = scanCount + ' scanned';
      var tbody = document.getElementById('logBody');
      if (firstRow) { tbody.innerHTML = ''; firstRow = false; }
      var badge = evt === 'BOARDING' ? '<span class="badge-board">🟢 BOARDING</span>' : '<span class="badge-drop">🔵 DROPOFF</span>';
      var methBadge = '<span class="badge-method">' + (method === 'Camera' ? '📷' : method === 'PDF' ? '📄' : '📸') + ' ' + method + '</span>';
      tbody.insertAdjacentHTML('afterbegin',
        '<tr><td style="color:rgba(255,255,255,0.25);font-size:11px;">' + scanCount + '</td>' +
        '<td style="font-weight:700;">' + name + '</td>' +
        '<td>' + badge + '</td>' +
        '<td>' + methBadge + '</td>' +
        '<td style="font-size:11px;color:rgba(255,255,255,0.4);">' + time + '</td></tr>');
      // Auto-clear upload after success
      if (method !== 'Camera') {
        setTimeout(clearUpload, 1800);
      }
    } else {
      box.className = 'result-box error';
      box.innerHTML = '<span class="res-icon">❌</span><div><div class="res-name">Scan Failed</div><div class="res-detail">' + text + '</div></div>';
    }
  })
  .catch(function(e) {
    box.className = 'result-box error';
    box.innerHTML = '<span class="res-icon">❌</span><div><div class="res-name">Network Error</div><div class="res-detail">' + e + '</div></div>';
  });
}
</script>
</body>
</html>
