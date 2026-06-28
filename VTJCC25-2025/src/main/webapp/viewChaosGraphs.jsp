<%@ page import="java.sql.*, java.io.*, javax.sql.*" %>
<%@ page import="Database.Database" %>
<%@ page import="java.util.Base64" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>View Chaos Graphs | Cloud AI Portal</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
/* ==== Animated Background ==== */
body {
  margin: 0;
  min-height: 100vh;
  background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
  background-size: 400% 400%;
  animation: bgShift 10s ease infinite;
  font-family: 'Poppins', sans-serif;
  color: #fff;
}

@keyframes bgShift {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

/* ==== Glass Table ==== */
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
  width: 100%;
  color: #fff;
  border-collapse: collapse;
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
  width: 140px;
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
      <h2>📈 Chaos Graph Visualizations</h2>
      <table class="table table-hover align-middle">
        <thead>
          <tr>
            <th>ID</th>
            <th>Filename</th>
            <th>Graph Image</th>
            <th>Parameters</th>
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
              ps = con.prepareStatement("SELECT id, filename, graph_image, parameters, created_at FROM chaos_graphs ORDER BY id DESC");
              rs = ps.executeQuery();

              while (rs.next()) {
                  int id = rs.getInt("id");
                  String filename = rs.getString("filename");
                  String parameters = rs.getString("parameters");
                  String createdAt = rs.getString("created_at");

                  byte[] graphBytes = rs.getBytes("graph_image");
                  String base64 = "";
                  if (graphBytes != null) {
                      base64 = Base64.getEncoder().encodeToString(graphBytes);
                  }
        %>
          <tr>
            <td><%= id %></td>
            <td><%= filename %></td>
            <td>
              <% if (!base64.isEmpty()) { %>
                <img src="data:image/png;base64,<%= base64 %>" alt="Chaos Graph">
              <% } else { %>
                <span style="color:#ff6b6b;">No Image</span>
              <% } %>
            </td>
            <td><div class="params-box"><%= parameters %></div></td>
            <td><%= createdAt %></td>
          </tr>
        <%
              }
          } catch (Exception e) {
              e.printStackTrace();
        %>
          <tr><td colspan="5" style="color:#ff6b6b;">Error fetching data: <%= e.getMessage() %></td></tr>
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
        <a href="index.jsp" class="btn-back">← Back to Dashboard</a>
      </div>
    </div>
  </div>
</body>
</html>
