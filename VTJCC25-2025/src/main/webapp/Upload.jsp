<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>🌌 Quantum Chaos DNA Encryption | Secure Upload</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

<style>
/* ==== Futuristic Animated Background ==== */
body {
  margin: 0;
  height: 100vh;
  overflow: hidden;
  background: radial-gradient(circle at 20% 30%, #0f0c29, #302b63, #24243e);
  background-size: 300% 300%;
  animation: gradientShift 12s ease infinite;
  display: flex;
  justify-content: center;
  align-items: center;
  color: #fff;
  font-family: 'Poppins', sans-serif;
}
@keyframes gradientShift {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

/* ==== Floating Particles ==== */
.particle {
  position: absolute;
  width: 6px;
  height: 6px;
  background: rgba(0, 255, 255, 0.8);
  border-radius: 50%;
  animation: floatParticle 10s linear infinite;
}
@keyframes floatParticle {
  0% { transform: translateY(0) rotate(0deg); opacity: 1; }
  100% { transform: translateY(-1000px) rotate(720deg); opacity: 0; }
}
.particle:nth-child(odd) {
  background: rgba(255, 0, 150, 0.7);
}

/* ==== Upload Card ==== */
.upload-card {
  position: relative;
  z-index: 2;
  background: rgba(255, 255, 255, 0.08);
  border: 1px solid rgba(255, 255, 255, 0.2);
  border-radius: 25px;
  backdrop-filter: blur(15px);
  padding: 50px;
  width: 90%;
  max-width: 600px;
  text-align: center;
  box-shadow: 0 0 30px rgba(0,255,255,0.3), inset 0 0 30px rgba(0,255,255,0.1);
  animation: floatCard 6s ease-in-out infinite;
}
@keyframes floatCard {
  0%, 100% { transform: translateY(0px) rotateY(0deg); }
  50% { transform: translateY(-15px) rotateY(6deg); }
}

/* ==== Heading ==== */
.upload-card h2 {
  background: linear-gradient(90deg, #00c6ff, #0072ff);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  text-shadow: 0 0 20px rgba(0,255,255,0.5);
  font-weight: 700;
}

/* ==== File Input ==== */
/* ==== File Input (Cyber Glow + Readable Filename Fix) ==== */
input[type=file].form-control {
  background: rgba(10, 30, 50, 0.6) !important; /* Dark semi-transparent contrast background */
  border: 2px solid rgba(0, 255, 255, 0.6) !important;
  color: #ffffff !important; /* Force bright white filename text */
  font-weight: 500;
  text-shadow: 0 0 6px rgba(0, 255, 255, 0.9);
  padding: 12px;
  border-radius: 15px;
  cursor: pointer;
  width: 100%;
  transition: all 0.4s ease-in-out;
  box-shadow: 0 0 12px rgba(0, 255, 255, 0.3),
              inset 0 0 10px rgba(0, 255, 255, 0.2);
}

/* Hover & focus glow */
input[type=file].form-control:hover,
input[type=file].form-control:focus {
  border-color: rgba(0,255,255,1) !important;
  box-shadow: 0 0 25px rgba(0,255,255,0.8),
              inset 0 0 12px rgba(0,255,255,0.4);
  transform: scale(1.02);
}

/* File selector button styling */
input[type=file].form-control::file-selector-button {
  background: linear-gradient(90deg, #00f5ff, #00b3ff);
  color: #001f3f !important;
  border: none;
  border-radius: 12px;
  padding: 10px 20px;
  margin-right: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
  font-weight: 600;
  text-shadow: 0 0 3px rgba(255,255,255,0.7);
  box-shadow: 0 0 15px rgba(0,255,255,0.6);
}

input[type=file].form-control::file-selector-button:hover {
  background: linear-gradient(90deg, #00b3ff, #00f5ff);
  box-shadow: 0 0 25px rgba(0,255,255,0.9);
  transform: scale(1.05);
}


/* === Optional pulsing glow animation === */
@keyframes cyberGlow {
  0%, 100% {
    box-shadow: 0 0 12px rgba(0,255,255,0.6), inset 0 0 8px rgba(0,255,255,0.3);
  }
  50% {
    box-shadow: 0 0 25px rgba(0,255,255,1), inset 0 0 15px rgba(0,255,255,0.5);
  }
}

input[type=file]:focus {
  animation: cyberGlow 2s infinite alternate;
}

/* ==== Upload Button ==== */
.btn-encrypt {
  margin-top: 25px;
  width: 100%;
  border-radius: 50px;
  background: linear-gradient(90deg, #00c6ff, #0072ff);
  color: blue;
  font-weight: 600;
  padding: 12px;
  transition: all 0.3s ease;
  box-shadow: 0 0 15px rgba(0,255,255,0.4);
}
.btn-encrypt:hover {
  transform: scale(1.05);
  box-shadow: 0 0 25px rgba(0,255,255,0.7);
}

/* ==== Back Link ==== */
.back-link {
  color: #4d7bbd;
  text-decoration: none;
  margin-top: 20px;
  display: inline-block;
  font-weight: 500;
}
.back-link:hover {
  text-shadow: 0 0 10px rgba(0,255,255,0.8);
}
</style>
</head>

<body>

<!-- Floating 4D Particles -->
<div class="particle" style="top:90%; left:10%; animation-delay:0s;"></div>
<div class="particle" style="top:95%; left:25%; animation-delay:2s;"></div>
<div class="particle" style="top:85%; left:60%; animation-delay:4s;"></div>
<div class="particle" style="top:90%; left:80%; animation-delay:1s;"></div>
<div class="particle" style="top:88%; left:45%; animation-delay:3s;"></div>

<!-- Upload Card -->
<div class="upload-card">
  <h2 class="mb-4">🧬 Quantum Chaos DNA Encryption</h2>
  <p class="text-info mb-4">Upload your image to encrypt it using 4D Hyperchaotic AI algorithms.</p>

  <form action="upload" method="post" enctype="multipart/form-data">
    <div class="mb-3">
      <!-- <input type="file" name="file" required class="form-control text-light"> -->
      <input type="file" name="file" required class="form-control cyber-input">
      
    </div>
    <button type="submit" class="btn btn-encrypt">
      <i class="bi bi-cloud-upload-fill"></i> Upload & Encrypt
    </button>
  </form>

  <a href="provider_dashboard.jsp" class="back-link">
    <i class="bi bi-arrow-left"></i> Back to Dashboard
  </a>
</div>

</body>
</html>
