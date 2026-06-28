<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    String userId = (String) session.getAttribute("user_id");
    String name = (String) session.getAttribute("name");
    if (userId == null) {
        response.sendRedirect("CloudLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>☁ Cloud Dashboard | Secure AI System</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

<style>
    * {
        font-family: 'Poppins', sans-serif;
    }

    body {
        background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
        color: white;
        min-height: 100vh;
        overflow-x: hidden;
    }

    .navbar-custom {
        background: rgba(255, 255, 255, 0.05);
        backdrop-filter: blur(10px);
        border-bottom: 1px solid rgba(255,255,255,0.1);
        padding: 12px 0;
        position: fixed;
        width: 100%;
        z-index: 1000;
    }

    .navbar-custom a {
        color: #00e0ff;
        font-weight: 600;
        text-decoration: none;
        margin: 0 15px;
        transition: all 0.3s ease;
    }

    .navbar-custom a:hover {
        color: #fff;
        text-shadow: 0 0 10px cyan;
    }

    .dashboard-container {
        padding-top: 120px;
        text-align: center;
        animation: fadeIn 1s ease-in-out;
    }

    .dashboard-header {
        background: linear-gradient(90deg, #00dbde, #fc00ff);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        font-weight: 700;
        font-size: 2.5rem;
        margin-bottom: 20px;
    }

    .dashboard-sub {
        color: #d9d9d9;
        font-size: 1.1rem;
    }

    .cards {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        gap: 25px;
        margin-top: 50px;
    }

    .card-custom {
        background: rgba(255,255,255,0.08);
        backdrop-filter: blur(12px);
        border: 1px solid rgba(255,255,255,0.1);
        border-radius: 20px;
        width: 250px;
        height: 180px;
        color: #fff;
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        box-shadow: 0 0 20px rgba(0,255,255,0.1);
        transition: all 0.4s ease;
        text-decoration: none;
    }

    .card-custom:hover {
        transform: translateY(-8px);
        box-shadow: 0 0 25px rgba(0,255,255,0.4);
        border-color: rgba(0,255,255,0.4);
    }

    .card-custom i {
        font-size: 2.5rem;
        color: #00ffff;
        margin-bottom: 10px;
    }

    footer {
        margin-top: 70px;
        text-align: center;
        color: rgba(255,255,255,0.6);
        font-size: 0.9rem;
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(20px);}
        to {opacity: 1; transform: translateY(0);}
    }

    .glow-orb {
        position: absolute;
        width: 300px;
        height: 300px;
        background: radial-gradient(circle, rgba(0,255,255,0.15), transparent 70%);
        border-radius: 50%;
        z-index: 0;
        animation: floatOrb 8s infinite alternate ease-in-out;
    }

    .glow-orb.one { top: 15%; left: 10%; }
    .glow-orb.two { bottom: 10%; right: 15%; }

    @keyframes floatOrb {
        from { transform: translate(0,0); }
        to { transform: translate(40px, -40px); }
    }
</style>
<script src="https://kit.fontawesome.com/a2d9d6b6c5.js" crossorigin="anonymous"></script>
</head>

<body>
<div class="glow-orb one"></div>
<div class="glow-orb two"></div>

<!-- ===== Navbar ===== -->
<nav class="navbar-custom text-center">
    <a href="cloud_home.jsp">🏠 Home</a>
    <a href="cloudKeys.jsp">🔑 Cloud Keys</a>
     <a href="viewChaosGraphs.jsp">View Graph</a>
    <a href="index.jsp" class="text-danger">🚪 Logout</a>
</nav>

<!-- ===== Dashboard ===== -->
<div class="dashboard-container">
    <h1 class="dashboard-header">Welcome, <%= name != null ? name : userId %> ☁</h1>
    <p class="dashboard-sub">You are securely connected to the  Cloud Encryption System.</p>

    <div class="cards">
        <a href="cloudKeys.jsp" class="card-custom">
            <i class="fa-solid fa-key"></i>
            <h5>Cloud Keys</h5>
        </a>
       
        <a href="index.jsp" class="card-custom">
            <i class="fa-solid fa-right-from-bracket"></i>
            <h5>Logout</h5>
        </a>
    </div>
</div>

<footer>
    © 2025 Quantum AI Cloud | Robust Image Encryption System
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
