<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="Database.Database" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Provider - Approve User Requests</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Poppins', sans-serif;
        margin: 0;
        background: radial-gradient(circle at 20% 30%, #0f0c29, #302b63, #24243e);
        background-size: 300% 300%;
        animation: gradientShift 12s ease infinite;
        color: #f8f9fa;
        min-height: 100vh;
    }

    @keyframes gradientShift {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    /* ==== Dashboard Header ==== */
    .dashboard {
        margin-top: 40px;
    }

    .dashboard h2 {
        font-weight: 600;
        color: #00e0ff;
        text-shadow: 0 0 10px #00e0ff;
    }

    .dashboard p {
        color: #adb5bd;
        font-size: 1rem;
    }

    /* ==== Card Menu ==== */
    .card-menu {
        display: flex;
        justify-content: center;
        gap: 25px;
        flex-wrap: wrap;
        margin-top: 40px;
        margin-bottom: 50px;
    }

    .card-item {
        width: 260px;
        height: 180px;
        background: rgba(255, 255, 255, 0.1);
        border-radius: 15px;
        box-shadow: 0 0 15px rgba(0, 255, 255, 0.3);
        transition: all 0.3s ease;
        padding: 20px;
    }

    .card-item i {
        font-size: 2.5rem;
        color: #00e0ff;
        margin-bottom: 10px;
    }

    .card-item h5 {
        font-weight: 600;
        color: #00e0ff;
    }

    .card-item:hover {
        transform: scale(1.05);
        background: rgba(255, 255, 255, 0.2);
        box-shadow: 0 0 25px rgba(0, 255, 255, 0.5);
    }

    .card-item p {
        color: #ccc;
        font-size: 0.85rem;
    }

    /* ==== Request Table ==== */
    .container {
        background: rgba(255, 255, 255, 0.08);
        border-radius: 15px;
        box-shadow: 0 0 20px rgba(0, 255, 255, 0.2);
        padding: 30px;
        margin-bottom: 60px;
        backdrop-filter: blur(10px);
    }

    h3 {
        text-align: center;
        font-weight: 600;
        color: #00e0ff;
        text-shadow: 0 0 10px #00e0ff;
        margin-bottom: 30px;
    }

    .table thead {
        background: rgba(0, 0, 0, 0.7);
        color: #00e0ff;
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    .table tbody tr:hover {
        background: rgba(0, 255, 255, 0.08);
        transform: scale(1.01);
        transition: 0.3s;
    }

    .btn-approve {
        background: linear-gradient(90deg, #28a745, #34d058);
        color: #fff;
        border: none;
        border-radius: 20px;
        padding: 5px 15px;
        transition: 0.3s;
    }

    .btn-reject {
        background: linear-gradient(90deg, #dc3545, #ff6b6b);
        color: #fff;
        border: none;
        border-radius: 20px;
        padding: 5px 15px;
        transition: 0.3s;
    }

    .btn-approve:hover {
        box-shadow: 0 0 10px #28a745;
        transform: translateY(-2px);
    }

    .btn-reject:hover {
        box-shadow: 0 0 10px #ff4d4d;
        transform: translateY(-2px);
    }

    .alert-info {
        background-color: rgba(0, 123, 255, 0.2);
        border: 1px solid #00bfff;
        color: #00d0ff;
    }

    .table-bordered > :not(caption) > * {
        border-color: rgba(255, 255, 255, 0.2);
    }

    .text-muted {
        color: #aaa !important;
    }
</style>
</head>
<body>

<!-- === Dashboard Section === -->
<div class="dashboard text-center">
    <h2>Welcome, <%=session.getAttribute("provider_name")%> </h2>
    <p class="text-light mb-4">Empower your cloud data sharing securely with encryption.</p>

    <div class="card-menu">
        <a href="provider_dashboard.jsp" class="card-item text-decoration-none text-light">
            <i class="bi bi-house-fill"></i>
            <h5>Homepage</h5>
            <p class="small text-secondary">Return to your main dashboard view.</p>
        </a>

        <a href="Upload.jsp" class="card-item text-decoration-none text-light">
            <i class="bi bi-cloud-upload-fill"></i>
            <h5>Upload & Share</h5>
            <p class="small text-secondary">Upload encrypted files & manage cloud storage.</p>
        </a>

        <a href="providerRequests.jsp" class="card-item text-decoration-none text-light">
            <i class="bi bi-people-fill"></i>
            <h5>User Requests</h5>
            <p class="small text-secondary">Review & approve data access requests.</p>
        </a>
         <a href="index.jsp" class="card-item text-decoration-none text-light">
            <i class="bi bi-people-fill"></i>
            <h5>Logout</h5>
            <p class="small text-secondary">signout.</p>
        </a>
    </div>
</div>

<!-- === Request Table Section === -->
<div class="container">
    <h3>Pending User Requests</h3>

    <%
        String providerEmail = null;
        if (session != null && session.getAttribute("provider_email") != null) {
            providerEmail = (String) session.getAttribute("provider_email");
        }
        if (providerEmail == null) {
            providerEmail = request.getParameter("provider_email");
            if (providerEmail == null) {
                providerEmail = "test_provider@example.com"; // fallback
            }
        }

        String message = (String) request.getAttribute("message");
        if (message != null) {
    %>
        <div class="alert alert-info text-center"><%= message %></div>
    <%
        }
    %>

    <table class="table table-bordered table-hover align-middle">
        <thead>
            <tr>
                <th>ID</th>
                <th>Requester ID</th>
                <th>Filename</th>
                <th>Status</th>
                <th>Request Time</th>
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
                String sql = "SELECT * FROM user_requests WHERE provider_id = ? ORDER BY request_time DESC";
                ps = con.prepareStatement(sql);
                ps.setString(1, providerEmail);
                rs = ps.executeQuery();

                boolean hasData = false;
                while (rs.next()) {
                    hasData = true;
                    int id = rs.getInt("id");
                    String requesterId = rs.getString("requester_id");
                    String filename = rs.getString("filename");
                    String status = rs.getString("status");
                    Timestamp reqTime = rs.getTimestamp("request_time");
        %>
            <tr>
                <td><%= id %></td>
                <td><%= requesterId %></td>
                <td><%= filename %></td>
                <td><%= status %></td>
                <td><%= reqTime %></td>
                <td>
                    <% if ("Pending".equalsIgnoreCase(status)) { %>
                        <form action="ProviderAction" method="post" style="display:inline;">
                            <input type="hidden" name="request_id" value="<%= id %>">
                            <input type="hidden" name="action" value="Approved">
                            <input type="hidden" name="provider_email" value="<%= providerEmail %>">
                            <button type="submit" class="btn btn-approve btn-sm">Approve</button>
                        </form>
                        <form action="ProviderAction" method="post" style="display:inline;">
                            <input type="hidden" name="request_id" value="<%= id %>">
                            <input type="hidden" name="action" value="Rejected">
                            <input type="hidden" name="provider_email" value="<%= providerEmail %>">
                            <button type="submit" class="btn btn-reject btn-sm">Reject</button>
                        </form>
                    <% } else { %>
                        <span class="text-muted">No Action</span>
                    <% } %>
                </td>
            </tr>
        <%
                }

                if (!hasData) {
        %>
            <tr>
                <td colspan="6" class="text-center text-muted">No requests found.</td>
            </tr>
        <%
                }

            } catch (Exception e) {
                out.println("<tr><td colspan='6' class='text-danger'>Database Error: " + e.getMessage() + "</td></tr>");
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
