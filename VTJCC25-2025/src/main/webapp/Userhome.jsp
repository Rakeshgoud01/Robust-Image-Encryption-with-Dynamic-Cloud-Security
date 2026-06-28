<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, javax.sql.*, Database.Database" %>

<%
    // --- Session check ---
   // HttpSession session = request.getSession(false);
    if (session == null || session.getAttribute("user_id") == null) {
        response.sendRedirect("Userlogin.jsp");
        return;
    }

    String userId = (String) session.getAttribute("user_id");
    String name = (String) session.getAttribute("name");

    String lastLoginIp = "";
    String lastLoginTime = "";

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        con = Database.getConnection();
        ps = con.prepareStatement("SELECT last_login_ip, last_login_time FROM user WHERE user_id=?");
        ps.setString(1, userId);
        rs = ps.executeQuery();
        if (rs.next()) {
            lastLoginIp = rs.getString("last_login_ip");
            lastLoginTime = rs.getString("last_login_time");
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (ps != null) ps.close(); } catch (Exception e) {}
        try { if (con != null) con.close(); } catch (Exception e) {}
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>User Dashboard | Cloud Portal</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

<style>
/* ==== Animated Futuristic Background ==== */
body {
  margin: 0;
  height: 100vh;
  background: linear-gradient(-45deg, #1a1a2e, #16213e, #0f3460, #533483);
  background-size: 400% 400%;
  animation: gradientBG 10s ease infinite;
  color: #fff;
  font-family: 'Poppins', sans-serif;
}
@keyframes gradientBG {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

/* ==== Card & Layout Styling ==== */
.container {
  max-width: 1100px;
  margin-top: 60px;
}
.card {
  border: none;
  border-radius: 18px;
  backdrop-filter: blur(10px);
  background: rgba(255, 255, 255, 0.1);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
  transition: transform 0.3s ease;
}
.card:hover {
  transform: translateY(-5px);
}

/* ==== Button Styling ==== */
.btn-custom {
  background: linear-gradient(45deg, #6a11cb, #2575fc);
  border: none;
  color: white;
  border-radius: 10px;
  transition: all 0.3s ease;
}
.btn-custom:hover {
  background: linear-gradient(45deg, #2575fc, #6a11cb);
  transform: scale(1.05);
}

/* ==== Icon Cards ==== */
.feature-card {
  text-align: center;
  padding: 25px;
  border-radius: 15px;
  background: rgba(255, 255, 255, 0.15);
  transition: 0.4s;
}
.feature-card:hover {
  background: rgba(255, 255, 255, 0.25);
  transform: scale(1.05);
}
.feature-card i {
  font-size: 2.5rem;
  color: #00d4ff;
  margin-bottom: 10px;
}
.feature-card h5 {
  font-weight: 600;
  margin-bottom: 8px;
}

/* ==== Top header ==== */
.header {
  text-align: center;
  margin-bottom: 40px;
}
.header h2 {
  font-weight: 700;
  letter-spacing: 1px;
}
</style>
</head>

<body>
<div class="container">
  <div class="card p-4 text-center text-light">
    <div class="header">
      <h2>🌥️ Welcome, <%= name %>!</h2>
      <p class="text-info mb-0">User ID: <strong><%= userId %></strong></p>
      <p>Last Login: <%= (lastLoginTime != null && !lastLoginTime.isEmpty()) ? lastLoginTime : "N/A" %> | 
         IP: <%= (lastLoginIp != null && !lastLoginIp.isEmpty()) ? lastLoginIp : "N/A" %></p>
      <hr class="text-light">
    </div>

    <!-- === Dashboard Buttons === -->
    <div class="row g-4">
      <div class="col-md-3 col-sm-6">
        <a href="viewImages.jsp" class="text-decoration-none text-light">
          <div class="feature-card">
            <i class="bi bi-images"></i>
            <h5>View Data</h5>
            <p>Access uploaded cloud data.</p>
          </div>
        </a>
      </div>

      <div class="col-md-3 col-sm-6">
        <a href="userKeys.jsp" class="text-decoration-none text-light">
          <div class="feature-card">
            <i class="bi bi-key"></i>
            <h5>User Keys</h5>
            <p>Manage your encryption keys.</p>
          </div>
        </a>
      </div>

      <div class="col-md-3 col-sm-6">
        <a href="decrypt.jsp" class="text-decoration-none text-light">
          <div class="feature-card">
            <i class="bi bi-shield-lock"></i>
            <h5>Decrypt Files</h5>
            <p>Securely decrypt your images.</p>
          </div>
        </a>
      </div>

      <div class="col-md-3 col-sm-6">
        <a href="index.jsp" class="text-decoration-none text-light">
          <div class="feature-card">
            <i class="bi bi-box-arrow-right"></i>
            <h5>Logout</h5>
            <p>Sign out of your account.</p>
          </div>
        </a>
      </div>
    </div>
  </div>
</div>
</body>
</html>
