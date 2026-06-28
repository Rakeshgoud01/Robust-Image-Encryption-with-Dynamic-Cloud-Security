<%@ page import="java.sql.*, java.io.*, javax.sql.*" %>
<%@ page import="Database.Database" %>
<%@ page import="java.util.Base64" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>View Hyperchaotic Images | Cloud AI Portal</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
/* ==== Background Animation ==== */
body {
  margin: 0;
  min-height: 100vh;
  background: linear-gradient(135deg, #0f0c29, #302b63, #24243e);
  background-size: 400% 400%;
  animation: gradientShift 10s ease infinite;
  font-family: 'Poppins', sans-serif;
  color: #fff;
}

@keyframes gradientShift {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

/* ==== Glass Table Design ==== */
.table-container {
  background: rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(12px);
  border-radius: 20px;
  padding: 30px;
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.4);
  margin: 50px auto;
  max-width: 95%;
  overflow-x: auto;
}

h2 {
  color: #00e0ff;
  text-shadow: 0 0 15px rgba(0, 224, 255, 0.8);
  text-align: center;
  margin-bottom: 30px;
}

table {
  color: #fff;
  border-collapse: collapse;
  width: 100%;
}

thead {
  background: rgba(0, 0, 0, 0.3);
}

th, td {
  padding: 12px 15px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.2);
  text-align: center;
  vertical-align: middle;
}

th {
  color: #00e0ff;
  font-weight: 600;
  text-transform: uppercase;
}

img {
  width: 100px;
  height: auto;
  border-radius: 10px;
  box-shadow: 0 0 10px rgba(0,255,255,0.5);
}

.params-box {
  background: rgba(0,0,0,0.3);
  border-radius: 8px;
  padding: 8px;
  font-size: 13px;
  max-height: 120px;
  overflow-y: auto;
  color: #d1e8ff;
  text-align: left;
}

.btn-back {
  display: inline-block;
  margin-top: 20px;
  background: linear-gradient(90deg, #00c6ff, #0072ff);
  border: none;
  border-radius: 12px;
  color: white;
  font-weight: 600;
  padding: 10px 25px;
  transition: 0.3s;
  text-decoration: none;
}

.btn-back:hover {
  background: linear-gradient(90deg, #0072ff, #00c6ff);
  transform: scale(1.05);
}
</style>
</head>

<body>
  <div class="container">
    <div class="table-container">
      <h2>🧬 Hyperchaotic Image Records</h2>
      <table class="table table-hover align-middle">
        <thead>
          <tr>
            <th>ID</th>
            <th>Filename</th>
            <th>Preview</th>
            <th>Chaotic Parameters</th>
            <th>Created At</th>
          </tr>
        </thead>
        <tbody>
        <%
          Connection con = null;
          PreparedStatement ps = null;
          ResultSet rs = null;

          try {
              con = Database.getConnection();
              ps = con.prepareStatement("SELECT id, filename, hyper_image, chaotic_params, created_at FROM hyperchaotic_images ORDER BY id DESC");
              rs = ps.executeQuery();

              while (rs.next()) {
                  int id = rs.getInt("id");
                  String filename = rs.getString("filename");
                  String chaoticParams = rs.getString("chaotic_params");
                  String createdAt = rs.getString("created_at");

                  byte[] imageBytes = rs.getBytes("hyper_image");
                  String base64 = "";
                  if (imageBytes != null) {
                      base64 = Base64.getEncoder().encodeToString(imageBytes);
                  }
        %>
          <tr>
            <td><%= id %></td>
            <td><%= filename %></td>
            <td>
              <% if (!base64.isEmpty()) { %>
                <img src="data:image/png;base64,<%= base64 %>" alt="Hyperchaotic Image">
              <% } else { %>
                <span style="color:#ff6b6b;">No Image</span>
              <% } %>
            </td>
            <td><div class="params-box"><%= chaoticParams %></div></td>
            <td><%= createdAt %></td>
          </tr>
        <%
              }
          } catch (Exception e) {
              e.printStackTrace();
        %>
          <tr><td colspan="5" style="color:#ff6b6b;">Error fetching data.</td></tr>
        <%
          } finally {
              try { if (rs != null) rs.close(); } catch (Exception e) {}
              try { if (ps != null) ps.close(); } catch (Exception e) {}
              try { if (con != null) con.close(); } catch (Exception e) {}
          }
        %>
        </tbody>
      </table>
      <div class="text-center">
        <a href="dashboard.jsp" class="btn-back">← Back to Dashboard</a>
      </div>
    </div>
  </div>
</body>
</html>
