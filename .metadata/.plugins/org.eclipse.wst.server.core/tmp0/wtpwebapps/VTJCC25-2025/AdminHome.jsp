<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | Cloud AI Portal</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

<style>
/* ===== Background Animation ===== */
body {
  margin: 0;
  font-family: 'Poppins', sans-serif;
  background: linear-gradient(135deg, #141E30, #243B55);
  min-height: 100vh;
  color: white;
  overflow-x: hidden;
}

.navbar {
  background: rgba(0, 0, 0, 0.5);
  backdrop-filter: blur(8px);
}

.sidebar {
  position: fixed;
  top: 56px;
  left: 0;
  width: 240px;
  height: calc(100% - 56px);
  background: rgba(0, 0, 0, 0.4);
  backdrop-filter: blur(10px);
  padding-top: 20px;
}

.sidebar a {
  color: #ddd;
  text-decoration: none;
  display: block;
  padding: 12px 20px;
  margin: 5px 15px;
  border-radius: 8px;
  transition: 0.3s;
}

.sidebar a:hover {
  background-color: #0dcaf0;
  color: white;
}

.content {
  margin-left: 260px;
  padding: 30px;
}

.card {
  background: rgba(255, 255, 255, 0.1);
  border: none;
  color: white;
  transition: transform 0.3s, background 0.3s;
}

.card:hover {
  transform: translateY(-5px);
  background: rgba(255, 255, 255, 0.2);
}

.footer {
  text-align: center;
  margin-top: 40px;
  color: #bbb;
}
</style>
</head>

<body>
<nav class="navbar navbar-dark navbar-expand-lg px-3">
  <a class="navbar-brand" href="#"><i class="bi bi-cloud-check-fill text-info"></i>  Admin Portal</a>
  <div class="ms-auto">
    <a href="index.jsp" class="btn btn-outline-info btn-sm"><i class="bi bi-box-arrow-right"></i> Logout</a>
  </div>
</nav>

<!-- Sidebar -->
<div class="sidebar">
  <a href="AdminHome.jsp"><i class="bi bi-speedometer2"></i> Dashboard</a>
  <a href="admin_approve_users.jsp"><i class="bi bi-person-check"></i> Approve Users</a>
  <a href="admin_approve_providers.jsp"><i class="bi bi-person-badge"></i> Approve Providers</a>
  <a href="ViewChaoticImage.jsp"><i class="bi bi-person-badge"></i> View Chaotic Image</a>
  <a href="index.jsp"><i class="bi bi-activity"></i>  Log Out</a>
</div>

<!-- Main Content -->
<div class="content">
  <h2 class="mb-4"><i class="bi bi-speedometer"></i> Welcome, Admin</h2>
  <p class="text-light mb-5">Manage users, data providers, and system operations efficiently.</p>

  <div class="row g-4">
    <div class="col-md-4">
      <div class="card p-4 shadow-lg text-center">
        <i class="bi bi-people display-4 text-info"></i>
        <h4 class="mt-3">Approve Users</h4>
        <p>Review and authorize registered users waiting for approval.</p>
        <a href="admin_approve_users.jsp" class="btn btn-info">Manage</a>
      </div>
    </div>

    <div class="col-md-4">
      <div class="card p-4 shadow-lg text-center">
        <i class="bi bi-person-badge display-4 text-success"></i>
        <h4 class="mt-3">Approve Providers</h4>
        <p>Approve or reject data provider requests for cloud access.</p>
        <a href="admin_approve_providers.jsp" class="btn btn-success">Manage</a>
      </div>
    </div>

    <div class="col-md-4">
      <div class="card p-4 shadow-lg text-center">
        <i class="bi bi-activity display-4 text-warning"></i>
        <h4 class="mt-3">System Logs</h4>
        <p>View login activities.</p>
        <a href="index.jsp" class="btn btn-warning">LOGOUT</a>
      </div>
    </div>
  </div>

  <div class="footer mt-5">
    <p>© 2025 Cloud AI Secure Portal | Designed for Admin Management</p>
  </div>
</div>

</body>
</html>
