<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="Database.Database" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Received Keys</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background: radial-gradient(circle at 30% 30%, #0f2027, #203a43, #2c5364);
            min-height: 100vh;
            color: white;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .navbar-custom {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
            margin: 40px auto;
        }

        .feature-card {
            width: 200px;
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 20px 10px;
            text-align: center;
            transition: all 0.3s ease;
            box-shadow: 0 4px 20px rgba(0,0,0,0.3);
        }

        .feature-card:hover {
            transform: translateY(-8px);
            background: rgba(255,255,255,0.2);
            box-shadow: 0 6px 25px rgba(0,0,0,0.4);
        }

        .feature-card i {
            font-size: 2rem;
            margin-bottom: 10px;
            color: #ffd700;
        }

        .feature-card h5 {
            margin: 10px 0 5px;
            font-weight: 600;
            color: #fff;
        }

        .feature-card p {
            font-size: 0.9rem;
            color: #d1d1d1;
        }

        .container {
            margin-top: 20px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(8px);
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.4);
            padding: 30px;
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            font-weight: 700;
            color: #fff;
        }

        table {
            background: rgba(255,255,255,0.9);
            border-radius: 8px;
            overflow: hidden;
            color: #000;
        }

        thead {
            background-color: #212529;
            color: white;
        }

        .key-box {
            background: #f8f9fa;
            border: 1px solid #dee2e6;
            padding: 5px 10px;
            border-radius: 5px;
            font-family: monospace;
        }
    </style>
</head>
<body>

<!-- ===== NAVIGATION MODULES ===== -->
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

<!-- ===== MAIN CONTENT ===== -->
<div class="container">
    <h2>User - Received Keys from Cloud</h2>

    <%
        String requesterId = null;
        if (session != null && session.getAttribute("user_id") != null) {
            requesterId = (String) session.getAttribute("user_id");
        }
        if (requesterId == null) {
            requesterId = request.getParameter("requester_id");
            if (requesterId == null) {
                requesterId = "test_user@example.com"; // fallback for testing
            }
        }

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
    %>

    <table class="table table-bordered table-hover align-middle text-center">
        <thead>
            <tr>
                <th>Request ID</th>
                <th>Image Name</th>
                <th>Provider</th>
                <th>Shared Key</th>
                <th>Received Time</th>
            </tr>
        </thead>
        <tbody>
        <%
            try {
                con = Database.getConnection();
                String sql = "SELECT ur.id AS req_id, i.filename, urk.provider_id, urk.shared_key, urk.received_time " +
                             "FROM user_received_keys urk " +
                             "JOIN user_requests ur ON urk.request_id = ur.id " +
                             "JOIN imagesdata i ON ur.image_id = i.id " +
                             "WHERE ur.requester_id = ? ORDER BY urk.received_time DESC";

                ps = con.prepareStatement(sql);
                ps.setString(1, requesterId);
                rs = ps.executeQuery();

                boolean hasData = false;
                while (rs.next()) {
                    hasData = true;
        %>
            <tr>
                <td><%= rs.getInt("req_id") %></td>
                <td><%= rs.getString("filename") %></td>
                <td><%= rs.getString("provider_id") %></td>
                <td><span class="key-box"><%= rs.getString("shared_key") %></span></td>
                <td><%= rs.getTimestamp("received_time") %></td>
            </tr>
        <%
                }

                if (!hasData) {
        %>
            <tr>
                <td colspan="5" class="text-center text-muted">No keys received yet.</td>
            </tr>
        <%
                }

            } catch (Exception e) {
        %>
            <tr>
                <td colspan="5" class="text-danger text-center">Database Error: <%= e.getMessage() %></td>
            </tr>
        <%
                e.printStackTrace();
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception ignore) {}
                try { if (ps != null) ps.close(); } catch (Exception ignore) {}
                try { if (con != null) con.close(); } catch (Exception ignore) {}
            }
        %>
        </tbody>
    </table>
</div>

</body>
</html>
