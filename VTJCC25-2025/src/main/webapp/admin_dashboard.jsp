<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    //HttpSession session = request.getSession(false);
    if (session == null || session.getAttribute("admin_id") == null) {
        response.sendRedirect("admin_login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h2 class="text-center mb-4">☁ Pending User Approvals</h2>
    <div class="text-end mb-3">
        <a href="LogoutServlet" class="btn btn-danger btn-sm">Logout</a>
    </div>

    <table class="table table-bordered table-hover">
        <thead class="table-primary">
            <tr>
                <th>User ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <%
            ResultSet rs = (ResultSet) request.getAttribute("users");
            boolean hasData = false;
            if (rs != null) {
                while (rs.next()) {
                    hasData = true;
        %>
            <tr>
                <td><%= rs.getString("user_id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("status") %></td>
                <td>
                    <form action="ApproveUserServlet" method="post" style="display:inline;">
                        <input type="hidden" name="user_id" value="<%= rs.getString("user_id") %>">
                        <button type="submit" class="btn btn-success btn-sm">Approve</button>
                    </form>
                </td>
            </tr>
        <%
                }
            }
            if (!hasData) {
        %>
            <tr>
                <td colspan="5" class="text-center text-muted">No pending users found.</td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>
</body>
</html>
