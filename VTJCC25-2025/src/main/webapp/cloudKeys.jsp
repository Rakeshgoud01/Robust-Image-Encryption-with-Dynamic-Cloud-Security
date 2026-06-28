<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="Database.Database" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>AI Cloud Key Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

    <style>
        /* -------- GLOBAL THEME -------- */
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            height: 100vh;
            overflow-x: hidden;
            color: #fff;
            background: radial-gradient(circle at 30% 30%, #1b0036, #010314);
            position: relative;
        }

        /* -------- DYNAMIC BACKGROUND ANIMATION -------- */
        .bg-animation {
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            overflow: hidden;
            z-index: -1;
        }

        .bg-animation span {
            position: absolute;
            width: 20px;
            height: 20px;
            background: rgba(0, 255, 255, 0.3);
            border-radius: 50%;
            animation: move 15s linear infinite;
        }

        @keyframes move {
            0% { transform: translateY(0) scale(1); opacity: 0.8; }
            50% { transform: translateY(-800px) scale(1.2); opacity: 0.4; }
            100% { transform: translateY(-1600px) scale(0.8); opacity: 0; }
        }

        .glow {
            position: absolute;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: radial-gradient(circle at center, rgba(0,255,255,0.05), transparent);
            filter: blur(80px);
            animation: glowMove 8s ease-in-out infinite alternate;
        }

        @keyframes glowMove {
            0% { transform: translateX(-50px) translateY(-50px); }
            100% { transform: translateX(50px) translateY(50px); }
        }

        /* -------- CONTAINER DESIGN -------- */
        .container {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 20px;
            box-shadow: 0 0 30px rgba(0, 255, 255, 0.2);
            backdrop-filter: blur(10px);
            padding: 40px;
            margin-top: 80px;
            animation: fadeIn 1s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* -------- TITLE -------- */
        h3 {
            color: #00ffff;
            font-weight: 700;
            text-shadow: 0 0 25px rgba(0,255,255,0.8);
            letter-spacing: 1px;
        }

        /* -------- TABLE STYLES -------- */
        table {
            border-radius: 12px;
            overflow: hidden;
        }

        thead {
            background: linear-gradient(90deg, #00c6ff, #0072ff);
        }

        tbody tr {
            transition: all 0.3s ease;
        }

        tbody tr:hover {
            background: rgba(0, 255, 255, 0.05);
            transform: scale(1.02);
            box-shadow: 0 0 20px rgba(0, 255, 255, 0.2);
        }

        .btn-custom {
            border: none;
            background: linear-gradient(90deg, #00f0ff, #007bff);
            color: white;
            padding: 7px 16px;
            border-radius: 25px;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .btn-custom:hover {
            transform: scale(1.08);
            box-shadow: 0 0 20px rgba(0,255,255,0.6);
            background: linear-gradient(90deg, #007bff, #00f0ff);
        }

        .no-data {
            color: #ccc;
            font-style: italic;
        }

        /* -------- FLOATING HEADER -------- */
        .page-header {
            text-align: center;
            padding-top: 40px;
        }

        .page-header h1 {
            font-size: 2rem;
            font-weight: 700;
            color: #00ffff;
            text-shadow: 0 0 25px #00e0ff;
        }

        .page-header p {
            font-size: 1rem;
            color: #aaa;
            letter-spacing: 0.5px;
        }
    </style>
</head>
<body>

<!-- Animated Background Elements -->
<div class="bg-animation">
    <div class="glow"></div>
    <% for(int i = 0; i < 30; i++) { %>
        <span style="left:<%= (int)(Math.random()*100) %>%; animation-delay:<%= (Math.random()*10) %>s;"></span>
    <% } %>
</div>

<!-- Page Header -->
<div class="page-header">
    <h1>🌐 AI Cloud Key Management</h1>
    <p>Secure, Intelligent, and Real-time Key Sharing Platform</p>
</div>

<!-- Cloud Table Container -->
<div class="container">
    <h3 class="text-center mb-4">🔐 Pending Key Requests</h3>

    <table class="table table-dark table-hover text-center align-middle">
        <thead>
            <tr>
                <th>Request ID</th>
                <th>Provider</th>
                <th>Image ID</th>
                <th>Shared Key</th>
                <th>Requester ID</th>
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
                String sql = "SELECT c.id, c.request_id, c.provider_id, c.image_id, c.shared_key, u.requester_id " +
                             "FROM cloud_shared_keys c JOIN user_requests u ON c.request_id=u.id WHERE c.status='Pending'";
                ps = con.prepareStatement(sql);
                rs = ps.executeQuery();

                boolean hasData = false;
                while (rs.next()) {
                    hasData = true;
        %>
                    <tr>
                        <td><%= rs.getInt("request_id") %></td>
                        <td><%= rs.getString("provider_id") %></td>
                        <td><%= rs.getInt("image_id") %></td>
                        <td><%= rs.getString("shared_key") %></td>
                        <td><%= rs.getString("requester_id") %></td>
                        <td>
                            <form action="CloudShareKey" method="post">
                                <input type="hidden" name="key_id" value="<%= rs.getInt("id") %>">
                                <input type="hidden" name="requester_id" value="<%= rs.getString("requester_id") %>">
                                <button type="submit" class="btn btn-custom btn-sm">Share to User</button>
                            </form>
                        </td>
                    </tr>
        <%
                }
                if (!hasData) {
        %>
                    <tr><td colspan="6" class="text-center no-data">No pending keys available.</td></tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='6' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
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
