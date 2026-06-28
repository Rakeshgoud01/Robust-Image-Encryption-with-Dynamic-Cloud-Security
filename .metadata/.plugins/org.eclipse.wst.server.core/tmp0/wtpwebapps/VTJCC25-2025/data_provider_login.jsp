<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>☁️ Data Provider Login | Cloud AI Portal</title>

<!-- Bootstrap 5 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
/* ==== Animated Gradient Background ==== */
body {
  background: linear-gradient(-45deg, #6a11cb, #2575fc, #00c6ff, #0072ff);
  background-size: 400% 400%;
  animation: gradientBG 10s ease infinite;
  min-height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
  font-family: 'Poppins', sans-serif;
}

@keyframes gradientBG {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

/* ==== Card Styling ==== */
.card {
  background: rgba(255, 255, 255, 0.95);
  border: none;
  border-radius: 25px;
  padding: 40px;
  max-width: 450px;
  width: 100%;
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
  transition: all 0.3s ease;
}
.card:hover {
  transform: translateY(-5px);
}

/* ==== Header ==== */
.card h3 {
  text-align: center;
  font-weight: 700;
  color: #0072ff;
  margin-bottom: 25px;
  text-shadow: 0 0 8px rgba(0,114,255,0.2);
}

/* ==== Input Fields ==== */
.form-control {
  border-radius: 10px;
  border: 1px solid #ddd;
  box-shadow: inset 0 1px 4px rgba(0,0,0,0.1);
}
.form-control:focus {
  border-color: #0072ff;
  box-shadow: 0 0 8px rgba(0,114,255,0.4);
}

/* ==== Buttons ==== */
.btn-login {
  border-radius: 50px;
  background: linear-gradient(90deg, #0072ff, #00c6ff);
  color: white;
  font-weight: 600;
  transition: all 0.3s ease;
}
.btn-login:hover {
  background: linear-gradient(90deg, #00c6ff, #0072ff);
  transform: scale(1.05);
}

.btn-reset {
  border-radius: 50px;
  background: linear-gradient(90deg, #ff4b2b, #ff416c);
  color: white;
  font-weight: 600;
  transition: all 0.3s ease;
}
.btn-reset:hover {
  background: linear-gradient(90deg, #ff416c, #ff4b2b);
  transform: scale(1.05);
}

/* ==== Icon ==== */
.icon {
  font-size: 50px;
  color: #00c6ff;
  text-align: center;
  margin-bottom: 15px;
}

/* ==== Register Link ==== */
.register-link {
  margin-top: 20px;
  text-align: center;
  font-weight: 500;
}
.register-link a {
  color: #0072ff;
  text-decoration: none;
  font-weight: 600;
  transition: color 0.3s ease;
}
.register-link a:hover {
  color: #00c6ff;
  text-decoration: underline;
}
</style>
</head>

<body>

<div class="card">
    <div class="icon">☁️</div>
    <h3>Data Provider Login</h3>

    <form action="DataProviderLoginServlet" method="post">
        <div class="mb-3">
            <label class="form-label fw-semibold">Email Address</label>
            <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
        </div>

        <div class="mb-3">
            <label class="form-label fw-semibold">Password</label>
            <input type="password" name="password" class="form-control" placeholder="Enter your password" required>
        </div>

        <!-- ==== Login & Reset in One Line ==== -->
        <div class="d-flex justify-content-between mt-4">
            <button type="submit" class="btn btn-login w-50 me-2">🔐 Login</button>
            <button type="reset" class="btn btn-reset w-50">🔄 Reset</button>
        </div>
    </form>

    <div class="register-link">
        <p class="text-muted mb-0">Don’t have an account?</p>
        <a href="data_provider_register.jsp">📤 Register here</a>
    </div>
</div>

</body>
</html>
