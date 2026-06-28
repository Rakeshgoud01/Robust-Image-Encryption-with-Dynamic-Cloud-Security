<%@ page language="java" %>
<%
    if (session.getAttribute("provider_id") == null) {
        response.sendRedirect("data_provider_login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>☁️ Provider Dashboard | Cloud AI Portal</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

<style>
/* ==== Animated 3D Gradient Background ==== */
body {
  margin: 0;
  height: 100vh;
  background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
  overflow: hidden;
  color: white;
  font-family: 'Poppins', sans-serif;
  display: flex;
  justify-content: center;
  align-items: center;
}

/* Floating glowing orbs (3D illusion) */
body::before, body::after {
  content: '';
  position: absolute;
  width: 400px;
  height: 400px;
  border-radius: 50%;
  background: radial-gradient(circle, rgba(0,255,255,0.5) 0%, transparent 70%);
  animation: float 8s ease-in-out infinite;
  z-index: 0;
}
body::after {
  background: radial-gradient(circle, rgba(0,150,255,0.4) 0%, transparent 70%);
  top: 40%;
  left: 60%;
  animation-delay: 4s;
}
@keyframes float {
  0%, 100% { transform: translateY(0px); }
  50% { transform: translateY(-40px); }
}

/* ==== Dashboard Card ==== */
.dashboard {
  position: relative;
  z-index: 2;
  background: rgba(255, 255, 255, 0.1);
  border-radius: 25px;
  padding: 40px;
  width: 90%;
  max-width: 900px;
  box-shadow: 0 0 40px rgba(0, 255, 255, 0.3);
  backdrop-filter: blur(10px);
  border: 1px solid rgba(255, 255, 255, 0.2);
  animation: appear 1s ease-in;
}
@keyframes appear {
  from { opacity: 0; transform: scale(0.9); }
  to { opacity: 1; transform: scale(1); }
}

/* ==== Header ==== */
.dashboard h2 {
  font-weight: 700;
  margin-bottom: 10px;
  background: linear-gradient(90deg, #00d2ff, #3a7bd5);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  text-shadow: 0 0 15px rgba(0, 255, 255, 0.5);
}

/* ==== Card Buttons ==== */
.card-menu {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 25px;
  margin-top: 30px;
}

.card-item {
  background: rgba(255,255,255,0.08);
  border-radius: 20px;
  padding: 25px;
  transition: all 0.4s ease;
  text-align: center;
  border: 1px solid rgba(255,255,255,0.2);
  box-shadow: 0 8px 25px rgba(0,0,0,0.3);
  backdrop-filter: blur(6px);
}
.card-item:hover {
  transform: translateY(-10px) scale(1.05);
  box-shadow: 0 0 30px rgba(0,255,255,0.5);
}

/* ==== Card Icons ==== */
.card-item i {
  font-size: 40px;
  margin-bottom: 15px;
  color: #00e6ff;
  text-shadow: 0 0 10px rgba(0,255,255,0.4);
}

/* ==== Logout Button ==== */
.logout-btn {
  display: inline-block;
  margin-top: 30px;
  background: linear-gradient(90deg, #ff416c, #ff4b2b);
  color: white;
  padding: 12px 40px;
  border-radius: 50px;
  text-decoration: none;
  font-weight: 600;
  transition: all 0.3s ease;
}
.logout-btn:hover {
  transform: scale(1.05);
  background: linear-gradient(90deg, #ff4b2b, #ff416c);
  box-shadow: 0 0 15px rgba(255, 65, 108, 0.5);
}
</style>
</head>

<body>

  <div class="dashboard text-center">
      <h2>Welcome, <%=session.getAttribute("provider_name")%> </h2>
      <p class="text-light mb-4">Empower your cloud data sharing securely with  encryption.</p>

      <div class="card-menu">
          <a href="provider_dashboard.jsp" class="card-item text-decoration-none text-light">
              <i class="bi bi-house-fill"></i>
              <h5>Homepage</h5>
              <p class="small text-secondary">Return to your main dashboard view.</p>
          </a>

          <a href="Upload.jsp" class="card-item text-decoration-none text-light">
              <i class="bi bi-cloud-upload-fill"></i>
              <h5>Upload & Share</h5>
              <p class="small text-secondary">Upload encrypted files & manage cloud storage.</p>
          </a>

          <a href="providerRequests.jsp" class="card-item text-decoration-none text-light">
              <i class="bi bi-people-fill"></i>
              <h5>User Requests</h5>
              <p class="small text-secondary">Review & approve data access requests.</p>
          </a>

          <!-- <a href="profile.jsp" class="card-item text-decoration-none text-light">
              <i class="bi bi-person-badge-fill"></i>
              <h5>My Profile</h5>
              <p class="small text-secondary">View your account details and activities.</p>
          </a> -->
      </div>

      <a href="index.jsp" class="logout-btn mt-4"><i class="bi bi-box-arrow-right"></i> Logout</a>
  </div>
</body>
</html>
