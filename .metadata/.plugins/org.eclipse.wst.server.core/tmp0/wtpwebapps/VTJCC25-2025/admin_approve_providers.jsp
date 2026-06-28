<%@ page import="java.sql.*" %>
<%@ page import="Database.Database" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin | Approve Data Providers</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

<style>
/* ======= Modern Animated Background ======= */
body {
  margin: 0;
  font-family: 'Poppins', sans-serif;
  color: #fff;
  background: radial-gradient(circle at top left, #020024, #090979, #00d4ff);
  overflow-x: hidden;
  min-height: 100vh;
}

/* Floating particles (soft bubbles) */
.bg-shape {
  position: absolute;
  border-radius: 50%;
  opacity: 0.25;
  animation: float 12s infinite ease-in-out;
}

.bg-shape:nth-child(1) {
  width: 200px; height: 200px;
  background: #00d4ff;
  top: 10%; left: 5%;
  animation-delay: 0s;
}

.bg-shape:nth-child(2) {
  width: 300px; height: 300px;
  background: #ff00cc;
  bottom: 15%; right: 10%;
  animation-delay: 3s;
}

.bg-shape:nth-child(3) {
  width: 250px; height: 250px;
  background: #00ff88;
  top: 60%; left: 40%;
  animation-delay: 6s;
}

@keyframes float {
  0%, 100% { transform: translateY(0) scale(1); }
  50% { transform: translateY(-30px) scale(1.05); }
}

/* ======= Layout Styling ======= */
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
  border-bottom: 1px solid rgba(255,255,255,0.1);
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

.container {
  position: relative;
  background: rgba(255, 255, 255, 0.08);
  backdrop-filter: blur(15px);
  border-radius: 20px;
  padding: 30px;
  margin-top: 100px;
  box-shadow: 0 0 20px rgba(0,0,0,0.3);
}

h3 {
  text-align: center;
  margin-bottom: 25px;
  font-weight: 600;
  color: #fff;
}

.table {
  background-color: rgba(255, 255, 255, 0.1);
  border-radius: 8px;
  overflow: hidden;
}

.table thead {
  background: linear-gradient(90deg, #00e0ff, #0072ff);
  color: #fff;
}

.table tbody tr:hover {
  background-color: rgba(255, 255, 255, 0.15);
  transition: 0.3s;
}

.btn-success, .btn-danger {
  border: none;
  transition: transform 0.2s ease;
}

.btn-success:hover, .btn-danger:hover {
  transform: scale(1.08);
}

.badge {
  font-size: 0.9rem;
  padding: 6px 10px;
}
</style>
</head>

<body>
<!-- Floating Animated Background Shapes -->
<div class="bg-shape"></div>
<div class="bg-shape"></div>
<div class="bg-shape"></div>

<!-- Top Navigation Bar -->
<div class="top-bar">
  <h2><i class="bi bi-person-badge"></i> Provider Approval Panel</h2>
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
  <h3><i class="bi bi-check-circle"></i> Pending Data Providers</h3>

  <table class="table table-bordered table-striped text-light align-middle">
    <thead>
      <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Organization</th>
        <th>Status</th>
        <th class="text-center">Action</th>
      </tr>
    </thead>
    <tbody>
      <%
      Connection con = Database.getConnection();
      PreparedStatement ps = con.prepareStatement("SELECT * FROM data_providers");
      ResultSet rs = ps.executeQuery();
      while(rs.next()){
      %>
      <tr>
        <td><%=rs.getInt("id")%></td>
        <td><%=rs.getString("name")%></td>
        <td><%=rs.getString("email")%></td>
        <td><%=rs.getString("organization")%></td>
        <td>
          <span class="badge 
            <%= rs.getString("status").equalsIgnoreCase("Approved") ? "bg-success" :
                rs.getString("status").equalsIgnoreCase("Rejected") ? "bg-danger" : "bg-warning text-dark" %>">
            <%=rs.getString("status")%>
          </span>
        </td>
        <td class="text-center">
          <form action="ApproveProviderServlet" method="post" style="display:inline;">
            <input type="hidden" name="id" value="<%=rs.getInt("id")%>">
            <button name="action" value="Approve" class="btn btn-success btn-sm">
              <i class="bi bi-check-circle"></i> Approve
            </button>
          </form>
          <form action="ApproveProviderServlet" method="post" style="display:inline;">
            <input type="hidden" name="id" value="<%=rs.getInt("id")%>">
            <button name="action" value="Reject" class="btn btn-danger btn-sm">
              <i class="bi bi-x-circle"></i> Reject
            </button>
          </form>
        </td>
      </tr>
      <% } %>
    </tbody>
  </table>
</div>
</body>
</html>
