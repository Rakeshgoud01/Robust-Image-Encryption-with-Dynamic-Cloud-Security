<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.Base64, Database.Database" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>View Cloud Data | Hyper & Encrypted Images</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

<style>
/* ==== Animated Background ==== */
body {
  margin: 0;
  min-height: 100vh;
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

/* ==== Layout and Card Design ==== */
.container {
  max-width: 1200px;
  margin-top: 40px;
}
.card {
  border: none;
  border-radius: 18px;
  backdrop-filter: blur(10px);
  background: rgba(255, 255, 255, 0.1);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
}
.table thead {
  background: rgba(0, 0, 0, 0.8);
  color: #fff;
}
.table tbody tr {
  background: rgba(255, 255, 255, 0.1);
  color: #fff;
}
.table tbody tr:hover {
  background: rgba(255, 255, 255, 0.2);
}

/* ==== Top Dashboard Navigation ==== */
.navbar-custom {
  display: flex;
  justify-content: center;
  gap: 25px;
  margin-top: 25px;
  flex-wrap: wrap;
}
.feature-card {
  text-align: center;
  padding: 20px;
  width: 230px;
  border-radius: 15px;
  background: rgba(255, 255, 255, 0.15);
  transition: 0.4s;
}
.feature-card:hover {
  background: rgba(255, 255, 255, 0.3);
  transform: scale(1.05);
}
.feature-card i {
  font-size: 2rem;
  color: #00d4ff;
}
.feature-card h5 {
  font-weight: 600;
  color: #fff;
  margin-top: 10px;
}

/* ==== Images ==== */
.image-pair {
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 15px;
}
.image-pair img {
  border-radius: 12px;
  box-shadow: 0 0 6px rgba(0,0,0,0.3);
  object-fit: cover;
}
.btn-request {
  background: linear-gradient(45deg, #6a11cb, #2575fc);
  border: none;
  border-radius: 8px;
  transition: 0.3s;
}
.btn-request:hover {
  background: linear-gradient(45deg, #2575fc, #6a11cb);
  transform: scale(1.05);
}
</style>
</head>

<body>

<!-- === Navigation Modules (like Userhome.jsp) === -->
<div class="navbar-custom">
  <a href="viewImages.jsp" class="text-decoration-none text-light">
    <div class="feature-card">
      <i class="bi bi-images"></i>
      <h5>View Data</h5>
      <p>Access uploaded cloud data.</p>
    </div>
  </a>

  <a href="userKeys.jsp" class="text-decoration-none text-light">
    <div class="feature-card">
      <i class="bi bi-key"></i>
      <h5>User Keys</h5>
      <p>Manage your encryption keys.</p>
    </div>
  </a>

  <a href="decrypt.jsp" class="text-decoration-none text-light">
    <div class="feature-card">
      <i class="bi bi-shield-lock"></i>
      <h5>Decrypt Files</h5>
      <p>Securely decrypt your images.</p>
    </div>
  </a>

  <a href="index.jsp" class="text-decoration-none text-light">
    <div class="feature-card">
      <i class="bi bi-box-arrow-right"></i>
      <h5>Logout</h5>
      <p>Sign out of your account.</p>
    </div>
  </a>
</div>

<!-- === Image Display Table === -->
<div class="container">
  <div class="card p-4">
    <h2 class="text-center mb-4 text-light">🧠 Hyper & Encrypted Images</h2>

    <%
        String message = (String) request.getAttribute("message");
        if (message != null) {
    %>
      <div class="alert alert-info text-center"><%= message %></div>
    <%
        }
    %>

    <table class="table table-bordered table-hover text-center align-middle">
      <thead>
        <tr>
          <th>ID</th>
          <th>Filename</th>
          <th>4D-Hyperchaotic Image & Encrypted Image</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
      <%
          Connection con = null;
          PreparedStatement ps = null;
          ResultSet rs = null;

          try {
              con = Database.getConnection();
              String sql = "SELECT i.id, i.filename, i.encrypted_image, h.hyper_image " +
                           "FROM imagesdata i " +
                           "LEFT JOIN hyperchaotic_images h ON i.id = h.image_id " +
                           "ORDER BY i.id DESC";
              ps = con.prepareStatement(sql);
              rs = ps.executeQuery();

              boolean hasData = false;
              while (rs.next()) {
                  hasData = true;
                  int id = rs.getInt("id");
                  String filename = rs.getString("filename");

                  byte[] encryptedBytes = rs.getBytes("encrypted_image");
                  byte[] hyperBytes = rs.getBytes("hyper_image");

                  String encBase64 = (encryptedBytes != null && encryptedBytes.length > 0)
                      ? Base64.getEncoder().encodeToString(encryptedBytes) : "";
                  String hyperBase64 = (hyperBytes != null && hyperBytes.length > 0)
                      ? Base64.getEncoder().encodeToString(hyperBytes) : "";
      %>
        <tr>
          <td><%= id %></td>
          <td><%= filename %></td>
          <td>
            <div class="image-pair">
              <% if (!hyperBase64.isEmpty()) { %>
                <div>
                  <p class="fw-bold text-info">4D-Hyperchaotic</p>
                  <img src="data:image/png;base64,<%= hyperBase64 %>" width="150" height="150">
                </div>
              <% } else { %>
                <p class="text-muted">No Hyper Image</p>
              <% } %>

              <% if (!encBase64.isEmpty()) { %>
                <div>
                  <p class="fw-bold text-info">Encrypted</p>
                  <img src="data:image/png;base64,<%= encBase64 %>" width="150" height="150">
                </div>
              <% } else { %>
                <p class="text-muted">No Encrypted Image</p>
              <% } %>
            </div>
          </td>
          <td>
            <form action="UserRequest" method="post">
              <input type="hidden" name="image_id" value="<%= id %>">
              <input type="hidden" name="filename" value="<%= filename %>">
              <button type="submit" class="btn btn-request btn-sm text-white">
                Request Decrypt
              </button>
            </form>
          </td>
        </tr>
      <%
              }

              if (!hasData) {
      %>
        <tr>
          <td colspan="4" class="text-center text-muted">No images found.</td>
        </tr>
      <%
              }

          } catch (Exception e) {
              out.println("<tr><td colspan='4' class='text-danger'>Database Error: " + e.getMessage() + "</td></tr>");
          } finally {
              try { if (rs != null) rs.close(); } catch (Exception ignore) {}
              try { if (ps != null) ps.close(); } catch (Exception ignore) {}
              try { if (con != null) con.close(); } catch (Exception ignore) {}
          }
      %>
      </tbody>
    </table>
  </div>
</div>

</body>
</html>
