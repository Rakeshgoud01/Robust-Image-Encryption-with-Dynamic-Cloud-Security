<%@ page import="java.sql.*" %>
<%@ page import="javax.sql.*" %>
<%
    // --- Ensure admin session ---
    // HttpSession session = request.getSession(false);
    if (session == null || session.getAttribute("admin_id") == null) {
        response.sendRedirect("admin_login.jsp");
        return;
    }

    // --- Database Connection ---
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    String message = "";

    // --- Approve user action ---
    String approveId = request.getParameter("approve");
    if (approveId != null) {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/vtjcc25-25", "root", "root");
            ps = con.prepareStatement("UPDATE user SET status='approved' WHERE user_id=?");
            ps.setString(1, approveId);
            int i = ps.executeUpdate();
            if (i > 0) {
                message = "User '" + approveId + "' approved successfully!";
            }
        } catch (Exception e) {
            message = "Error: " + e.getMessage();
        } finally {
            try { if (ps != null) ps.close(); if (con != null) con.close(); } catch (Exception e) {}
        }
    }

    // --- Fetch all pending users ---
    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/vtjcc25-25", "root", "root");
        ps = con.prepareStatement("SELECT * FROM user WHERE status='pending'");
        rs = ps.executeQuery();
    } catch (Exception e) {
        out.println("<div class='alert alert-danger'>Database Error: " + e.getMessage() + "</div>");
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin - Approve Users</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

<style>
/* ===== Animated Background ===== */
body {
  margin: 0;
  font-family: 'Poppins', sans-serif;
  background: radial-gradient(circle at top left, #1e3c72, #2a5298, #00c6ff);
  color: #fff;
  overflow-x: hidden;
  min-height: 100vh;
}

/* Floating background orbs */
.bg-orb {
  position: absolute;
  border-radius: 50%;
  opacity: 0.25;
  animation: float 14s infinite ease-in-out;
}

.bg-orb:nth-child(1) {
  width: 250px; height: 250px;
  background: #00d4ff;
  top: 15%; left: 5%;
  animation-delay: 0s;
}

.bg-orb:nth-child(2) {
  width: 300px; height: 300px;
  background: #ff0099;
  bottom: 10%; right: 10%;
  animation-delay: 3s;
}

@keyframes float {
  0%, 100% { transform: translateY(0); }
  50% { transform: translateY(-30px); }
}

/* ===== Navbar ===== */
.top-bar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background: rgba(0,0,0,0.4);
  padding: 15px 30px;
  position: fixed;
  top: 0;
  width: 100%;
  z-index: 10;
  backdrop-filter: blur(10px);
}

.top-bar h2 {
  color: #00e0ff;
  font-weight: 600;
}

.top-bar a {
  color: #fff;
  text-decoration: none;
  margin-left: 20px;
  font-weight: 500;
}

.top-bar a:hover {
  color: #00e0ff;
}

/* ===== Main Container ===== */
.container {
  background: rgba(255, 255, 255, 0.08);
  backdrop-filter: blur(12px);
  border-radius: 16px;
  padding: 30px;
  margin-top: 100px;
  box-shadow: 0 0 25px rgba(0,0,0,0.3);
}

h2 {
  text-align: center;
  margin-bottom: 30px;
  color: #fff;
  font-weight: 600;
}

.table {
  background: rgba(255,255,255,0.1);
  color: #fff;
}

.table thead {
  background: linear-gradient(90deg, #00e0ff, #0072ff);
  color: #fff;
}

.table tbody tr:hover {
  background-color: rgba(255,255,255,0.15);
  transition: 0.3s;
}

.badge {
  font-size: 0.9rem;
}

.btn-success {
  background-color: #00c851;
  border: none;
}

.btn-success:hover {
  background-color: #00e676;
  transform: scale(1.05);
  transition: 0.2s;
}

.alert {
  background: rgba(0,0,0,0.4);
  color: #fff;
  border: 1px solid rgba(255,255,255,0.1);
  backdrop-filter: blur(10px);
}
</style>
</head>

<body>
<!-- Animated Background Orbs -->
<div class="bg-orb"></div>
<div class="bg-orb"></div>

<!-- Top Navigation Bar -->
<div class="top-bar">
  <h2><i class="bi bi-person-check"></i> User Approval Dashboard</h2>
  <div>
    <a href="AdminHome.jsp"><i class="bi bi-speedometer2"></i> Dashboard</a>
  <a href="admin_approve_users.jsp"><i class="bi bi-person-check"></i> Approve Users</a>
  <a href="admin_approve_providers.jsp"><i class="bi bi-person-badge"></i> Approve Providers</a>
  <a href="ViewChaoticImage.jsp"><i class="bi bi-person-badge"></i> View Chaotic Image</a>
  <a href="index.jsp"><i class="bi bi-activity"></i>  Log Out</a>
  </div>
</div>

<!-- Main Container -->
<div class="container">
  <h2><i class="bi bi-person-lines-fill"></i> Pending User Approvals</h2>

  <% if (!message.isEmpty()) { %>
      <div class="alert alert-info text-center"><%= message %></div>
  <% } %>

  <table class="table table-bordered table-hover align-middle text-light shadow-sm">
      <thead>
          <tr>
              <th>ID</th>
              <th>User ID</th>
              <th>Name</th>
              <th>Email</th>
              <th>Last Login IP</th>
              <th>Last Login Time</th>
              <th>Status</th>
              <th>Action</th>
          </tr>
      </thead>
      <tbody>
          <%
              boolean hasData = false;
              while (rs != null && rs.next()) {
                  hasData = true;
          %>
              <tr>
                  <td><%= rs.getInt("id") %></td>
                  <td><%= rs.getString("user_id") %></td>
                  <td><%= rs.getString("name") %></td>
                  <td><%= rs.getString("email") %></td>
                  <td><%= rs.getString("last_login_ip") %></td>
                  <td><%= rs.getTimestamp("last_login_time") %></td>
                  <td><span class="badge bg-warning text-dark"><%= rs.getString("status") %></span></td>
                  <td>
                      <a href="admin_approve_users.jsp?approve=<%= rs.getString("user_id") %>"
                         class="btn btn-success btn-sm">
                         <i class="bi bi-check-circle"></i> Approve
                      </a>
                  </td>
              </tr>
          <%
              }
              if (!hasData) {
          %>
              <tr><td colspan="8" class="text-center text-muted">No pending users found.</td></tr>
          <% } %>
      </tbody>
  </table>
</div>
</body>
</html>

<%
    // --- Close resources ---
    try { if (rs != null) rs.close(); if (ps != null) ps.close(); if (con != null) con.close(); } catch (Exception e) {}
%>
