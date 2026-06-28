<%@ page import="java.sql.*, java.util.Base64, Database.Database" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>4D Hyperchaotic Visualization</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
      body {
          background: radial-gradient(circle at top left, #0a0a0f, #000);
          color: #f1f1f1;
      }
      .card {
          background-color: rgba(20, 20, 25, 0.9);
          border: 1px solid #00ffff33;
          box-shadow: 0 0 15px #00ffff22;
      }
      .img-fluid {
          border-radius: 10px;
          box-shadow: 0 0 20px rgba(0,255,255,0.3);
      }
  </style>
</head>
<body>
<div class="container mt-5">
  <h2 class="text-center text-info mb-4">4D Hyperchaotic Visualization</h2>
  <div class="card p-4">
  <%
      String filename = request.getParameter("filename");
      if (filename == null || filename.trim().equals("")) {
  %>
          <h4 class="text-warning text-center">⚠ No filename provided.</h4>
  <%
      } else {
          Connection con = null;
          PreparedStatement ps = null;
          ResultSet rs = null;
          try {
              con = Database.getConnection();
              ps = con.prepareStatement(
                  "SELECT graph_image, parameters, created_at FROM chaos_graphs WHERE filename=? ORDER BY id DESC LIMIT 1"
              );
              ps.setString(1, filename);
              rs = ps.executeQuery();

              if (rs.next()) {
                  byte[] imgBytes = rs.getBytes("graph_image");
                  String params = rs.getString("parameters");
                  String created = rs.getString("created_at");

                  if (imgBytes != null && imgBytes.length > 0) {
                      String base64Image = Base64.getEncoder().encodeToString(imgBytes);
  %>
                      <div class="text-center">
                          <img src="data:image/png;base64,<%= base64Image %>" 
                               alt="4D Hyperchaotic Graph"
                               class="img-fluid mb-3">
                      </div>
                      <p><strong class="text-info">Parameters:</strong> <%= params %></p>
                      <p><strong class="text-info">Generated:</strong> <%= created %></p>
  <%
                  } else {
  %>
                      <h5 class="text-danger text-center">No image data found for <%= filename %></h5>
  <%
                  }
              } else {
  %>
                  <h4 class="text-danger text-center">❌ No graph found for filename: <%= filename %></h4>
  <%
              }
          } catch (Exception e) {
  %>
              <div class="alert alert-danger">Error: <%= e.getMessage() %></div>
  <%
              e.printStackTrace();
          } finally {
              try { if (rs != null) rs.close(); } catch (Exception e) {}
              try { if (ps != null) ps.close(); } catch (Exception e) {}
              try { if (con != null) con.close(); } catch (Exception e) {}
          }
      }
  %>
  </div>
  <div class="text-center mt-4">
      <a href="Upload.jsp" class="btn btn-outline-info btn-lg">🔙 Back</a>
  </div>
</div>
</body>
</html>
