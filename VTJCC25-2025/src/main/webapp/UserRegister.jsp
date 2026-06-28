<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>☁ Cloud User Registration</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<style>
/* ==== Cloud Theme ==== */
body {
    background: linear-gradient(135deg, #667eea, #764ba2);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    color: #fff;
}
.card {
    border-radius: 20px;
    background: #ffffff;
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
}
h3 {
    color: #5a67d8;
    font-weight: 700;
}
.nav-buttons {
    display: flex;
    justify-content: center;
    gap: 15px;
    margin-bottom: 30px;
}
.btn-custom {
    background: #5a67d8;
    color: white;
    border-radius: 30px;
    padding: 10px 18px;
    font-weight: 500;
    transition: all 0.3s ease;
    text-decoration: none;
}
.btn-custom:hover {
    background: #764ba2;
    transform: scale(1.05);
}
.btn-success {
    background-color: #28a745;
    border: none;
    border-radius: 30px;
    font-weight: 600;
}
.btn-success:hover {
    background-color: #218838;
}
.btn-reset {
    background-color: #6c757d;
    border: none;
    border-radius: 30px;
    font-weight: 600;
    color: white;
}
.btn-reset:hover {
    background-color: #5a6268;
}
.login-link {
    text-align: center;
    margin-top: 20px;
}
.login-link a {
    color: #5a67d8;
    font-weight: 600;
    text-decoration: none;
    transition: color 0.3s ease;
}
.login-link a:hover {
    color: #764ba2;
    text-decoration: underline;
}
</style>
</head>
<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-7 col-lg-6">
            <!-- ==== Navigation Buttons ==== -->
            <div class="nav-buttons">
                <a href="CloudLogin.jsp" class="btn btn-custom">☁️ Cloud Login</a>
                <a href="Userlogin.jsp" class="btn btn-custom">👤 User Login</a>
                <a href="admin_login.jsp" class="btn btn-custom">🛡️ Admin Login</a>
                <a href="data_provider_register.jsp" class="btn btn-custom">📤 Data Provider</a>
            </div>

            <!-- ==== Registration Card ==== -->
            <div class="card p-4">
                <h3 class="text-center mb-4">☁ User Registration</h3>

                <form action="UserRegisterServlet" method="post">
                    <div class="mb-3">
                        <label class="form-label">User ID</label>
                        <input type="text" name="user_id" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Name</label>
                        <input type="text" name="name" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <input type="email" name="email" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Password</label>
                        <input type="password" name="password" class="form-control" required>
                    </div>

                    <!-- Buttons Row -->
                    <div class="d-flex justify-content-between mt-4">
                        <button type="reset" class="btn btn-reset w-45">Reset</button>
                        <button type="submit" class="btn btn-success w-45">Register</button>
                    </div>
                </form>

                <!-- ==== User Login Link ==== -->
                <div class="login-link">
                    <p>Already have an account? <a href="Userlogin.jsp">User Login</a></p>
                </div>

                <%-- ==== Message Handling ==== --%>
                <%
                    String msg = request.getParameter("msg");
                    if ("success".equals(msg)) {
                %>
                    <div class="alert alert-success mt-3 text-center">
                        ✅ Registered successfully! Waiting for admin approval.
                    </div>
                <% } else if ("exists".equals(msg)) { %>
                    <div class="alert alert-warning mt-3 text-center">
                        ⚠️ User ID already exists!
                    </div>
                <% } else if ("error".equals(msg)) { %>
                    <div class="alert alert-danger mt-3 text-center">
                        ❌ Error while registering. Try again.
                    </div>
                <% } %>
            </div>
        </div>
    </div>
</div>

</body>
</html>
