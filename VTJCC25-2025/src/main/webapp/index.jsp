<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AI-Powered Secure Cloud | Image Encryption Portal</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
<style>
    * {
        font-family: 'Poppins', sans-serif;
    }

    body {
        background: radial-gradient(circle at top right, #0f2027, #203a43, #2c5364);
        color: white;
        overflow-x: hidden;
        height: 100vh;
    }

    .hero {
        min-height: 100vh;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        text-align: center;
        position: relative;
        z-index: 2;
    }

    .hero h1 {
        font-size: 3rem;
        font-weight: 700;
        background: linear-gradient(90deg, #00dbde, #fc00ff);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        animation: fadeInDown 1.2s ease-in-out;
    }

    .hero p {
        max-width: 700px;
        margin-top: 20px;
        color: #d3d3d3;
        animation: fadeInUp 1.5s ease-in-out;
    }

    .button-group {
        margin-top: 40px;
        display: flex;
        flex-wrap: wrap;
        gap: 20px;
        justify-content: center;
    }

    .btn-custom {
        padding: 12px 30px;
        font-size: 1.1rem;
        font-weight: 600;
        border-radius: 50px;
        background: linear-gradient(90deg, #0072ff, #00c6ff);
        border: none;
        color: white;
        transition: all 0.4s ease;
    }

    .btn-custom:hover {
        transform: translateY(-5px);
        box-shadow: 0px 4px 20px rgba(0, 255, 255, 0.6);
    }

    .glow {
        position: absolute;
        width: 300px;
        height: 300px;
        background: radial-gradient(circle, rgba(0,255,255,0.2), transparent 60%);
        animation: moveGlow 10s infinite alternate ease-in-out;
    }

    .glow.one {
        top: 10%;
        left: 15%;
    }

    .glow.two {
        bottom: 10%;
        right: 20%;
    }

    footer {
        position: absolute;
        bottom: 10px;
        width: 100%;
        text-align: center;
        font-size: 0.9rem;
        color: #aaa;
    }

    @keyframes fadeInDown {
        from {opacity: 0; transform: translateY(-30px);}
        to {opacity: 1; transform: translateY(0);}
    }

    @keyframes fadeInUp {
        from {opacity: 0; transform: translateY(30px);}
        to {opacity: 1; transform: translateY(0);}
    }

    @keyframes moveGlow {
        from {transform: translate(0, 0);}
        to {transform: translate(50px, 50px);}
    }

    .ai-ring {
        position: absolute;
        top: -50px;
        right: -50px;
        width: 200px;
        height: 200px;
        border: 2px dashed #00ffff;
        border-radius: 50%;
        animation: rotate 10s linear infinite;
        opacity: 0.5;
    }

    @keyframes rotate {
        from {transform: rotate(0deg);}
        to {transform: rotate(360deg);}
    }
</style>
</head>
<body>

<div class="glow one"></div>
<div class="glow two"></div>

<div class="hero">
    <div class="ai-ring"></div>
    <h1>Robust Image Encryption with Dynamic Cloud  Security</h1>
    <p>
        Experience next-generation data protection with advanced  encryption, secure image management,
        and real-time quantum chaos algorithms for a safer digital future.
    </p>

    <div class="button-group">
        <a href="CloudLogin.jsp" class="btn btn-custom">☁️ Cloud Login</a>
        <a href="Userlogin.jsp" class="btn btn-custom">👤 User Login</a>
        <a href="admin_login.jsp" class="btn btn-custom">🛡️ Admin Login</a>
        <a href="data_provider_register.jsp" class="btn btn-custom">📤 Data Provider</a>
    </div>
</div>

<footer>
    © 2025 AI Secure Cloud Systems — Powered by Quantum Encryption
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
