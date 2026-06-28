<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>☁ Cloud Secure Login | AI-Driven Encryption</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

<style>
    * {
        font-family: 'Poppins', sans-serif;
    }

    body {
        background: radial-gradient(circle at top left, #0a192f, #1c1c1c, #000);
        color: #fff;
        overflow: hidden;
        height: 100vh;
    }

    /* ===== Navbar Modules ===== */
    .navbar-custom {
        background: rgba(255, 255, 255, 0.05);
        backdrop-filter: blur(10px);
        border-bottom: 1px solid rgba(255,255,255,0.1);
        box-shadow: 0 2px 10px rgba(0,0,0,0.3);
        position: fixed;
        width: 100%;
        top: 0;
        left: 0;
        z-index: 10;
        display: flex;
        justify-content: center;
        padding: 10px;
    }

    .navbar-custom a {
        color: #00e0ff;
        text-decoration: none;
        font-weight: 600;
        padding: 10px 20px;
        border-radius: 30px;
        margin: 0 8px;
        transition: all 0.3s ease-in-out;
    }

    .navbar-custom a:hover {
        background: linear-gradient(90deg, #00ff9f, #00e0ff);
        color: #000;
        box-shadow: 0 0 15px rgba(0,255,255,0.6);
    }

    /* ===== Login Box ===== */
    .login-container {
        background: rgba(255, 255, 255, 0.05);
        backdrop-filter: blur(12px);
        border: 1px solid rgba(255, 255, 255, 0.1);
        padding: 40px;
        border-radius: 20px;
        width: 400px;
        margin: 120px auto;
        box-shadow: 0px 0px 30px rgba(0, 255, 255, 0.1);
        animation: fadeIn 1.2s ease;
    }

    .login-container h3 {
        text-align: center;
        background: linear-gradient(90deg, #00e0ff, #00ff9f);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        font-weight: 700;
        font-size: 1.8rem;
        margin-bottom: 30px;
    }

    .form-control {
        background-color: rgba(255, 255, 255, 0.1);
        border: none;
        color: #fff;
        border-radius: 10px;
        padding: 12px;
    }

    .form-control::placeholder {
        color: rgba(255,255,255,0.6);
    }

    .btn-line {
        display: flex;
        justify-content: space-between;
        gap: 10px;
        margin-top: 15px;
    }

    .btn-custom {
        flex: 1;
        border: none;
        font-weight: 600;
        border-radius: 50px;
        padding: 12px 0;
        transition: all 0.3s ease-in-out;
    }

    .btn-login {
        background: linear-gradient(90deg, #0072ff, #00c6ff);
        color: #fff;
    }

    .btn-reset {
        background: linear-gradient(90deg, #ff416c, #ff4b2b);
        color: #fff;
    }

    .btn-login:hover, .btn-reset:hover {
        transform: translateY(-3px);
        box-shadow: 0 0 20px rgba(0,255,255,0.5);
    }

    .glow-orb {
        position: absolute;
        width: 250px;
        height: 250px;
        background: radial-gradient(circle, rgba(0,255,255,0.15), transparent 70%);
        border-radius: 50%;
        animation: moveOrb 8s infinite alternate ease-in-out;
        z-index: 0;
    }

    .glow-orb.one { top: 10%; left: 5%; }
    .glow-orb.two { bottom: 10%; right: 10%; }

    @keyframes moveOrb {
        from { transform: translate(0,0); }
        to { transform: translate(40px, -40px); }
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(40px); }
        to { opacity: 1; transform: translateY(0); }
    }

    footer {
        position: absolute;
        bottom: 15px;
        color: rgba(255,255,255,0.5);
        font-size: 0.85rem;
        text-align: center;
        width: 100%;
    }
</style>
</head>

<body>
<div class="glow-orb one"></div>
<div class="glow-orb two"></div>

<!-- ==== Top Navigation Modules ==== -->
<div class="navbar-custom">
    <a href="CloudLogin.jsp">☁️ Cloud</a>
    <a href="Userlogin.jsp">👤 User</a>
    <a href="admin_login.jsp">🛡️ Admin</a>
    <a href="data_provider_register.jsp">📤 Data Provider</a>
</div>

<!-- ==== Login Box ==== -->
<div class="login-container">
    <h3>☁  Cloud Login</h3>

    <form action="CloudLoginServlet" method="post">
        <div class="mb-3">
            <label class="form-label">User ID</label>
            <input type="text" name="user_id" class="form-control" placeholder="Enter your User ID" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="password" name="password" class="form-control" placeholder="Enter your Password" required>
        </div>

        <!-- Login + Reset Buttons in One Line -->
        <div class="btn-line">
            <button type="submit" class="btn-custom btn-login">🔐 Login</button>
            <button type="reset" class="btn-custom btn-reset">♻ Reset</button>
        </div>
    </form>

    <% 
        String msg = request.getParameter("msg");
        if ("invalid".equals(msg)) {
    %>
        <div class="alert alert-danger text-center mt-3">Invalid User ID or Password</div>
    <% } %>
</div>

<footer>© 2025 Quantum AI Cloud | Advanced Image Encryption Framework</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
