<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cloud Portal | User Login</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
/* === Animated Gradient Background === */
body {
  margin: 0;
  height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
  background: linear-gradient(-45deg, #0f2027, #203a43, #2c5364, #1b2735);
  background-size: 400% 400%;
  animation: gradientShift 10s ease infinite;
  font-family: 'Poppins', sans-serif;
}

@keyframes gradientShift {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

/* === Login Card Styling === */
.card {
  background: rgba(255, 255, 255, 0.1);
  border: 2px solid rgba(255, 255, 255, 0.2);
  backdrop-filter: blur(15px);
  border-radius: 20px;
  color: white;
  box-shadow: 0 0 25px rgba(0, 255, 255, 0.3);
  transition: 0.4s;
}

.card:hover {
  box-shadow: 0 0 35px rgba(0, 255, 255, 0.6);
}

/* === Input Fields === */
.form-control {
  background: rgba(255, 255, 255, 0.2);
  color: white;
  border: none;
  border-radius: 10px;
  padding: 10px;
}

.form-control:focus {
  box-shadow: 0 0 10px #00ffff;
  background: rgba(255, 255, 255, 0.3);
  color: white;
}

::placeholder {
  color: #e0e0e0;
}

/* === Buttons === */
.btn-primary {
  background: linear-gradient(45deg, #00c6ff, #0072ff);
  border: none;
  border-radius: 10px;
  font-weight: bold;
  transition: 0.3s;
}

.btn-primary:hover {
  background: linear-gradient(45deg, #0072ff, #00c6ff);
  transform: scale(1.05);
  box-shadow: 0 0 15px rgba(0, 255, 255, 0.5);
}

.btn-secondary {
  background: linear-gradient(45deg, #ff416c, #ff4b2b);
  border: none;
  border-radius: 10px;
  font-weight: bold;
  transition: 0.3s;
}

.btn-secondary:hover {
  background: linear-gradient(45deg, #ff4b2b, #ff416c);
  transform: scale(1.05);
  box-shadow: 0 0 15px rgba(255, 100, 100, 0.5);
}

/* === Headings === */
h3 {
  font-weight: 700;
  color: #00ffff;
  text-shadow: 0 0 10px rgba(0, 255, 255, 0.5);
}

/* === Links === */
a {
  color: #00ffff;
  text-decoration: none;
  transition: 0.3s;
}

a:hover {
  color: #80ffff;
  text-decoration: underline;
}

/* === Alert Messages === */
.alert {
  border-radius: 10px;
  background-color: rgba(255,255,255,0.2);
  color: white;
  border: none;
}

/* === Portal Navigation Buttons === */
.nav-links {
  text-align: center;
  margin-bottom: 25px;
}

.btn-custom {
  margin: 5px;
  padding: 8px 15px;
  background: rgba(255, 255, 255, 0.15);
  border: 1px solid rgba(255, 255, 255, 0.3);
  border-radius: 12px;
  color: #00ffff;
  font-weight: 600;
  transition: 0.3s;
  backdrop-filter: blur(10px);
}

.btn-custom:hover {
  background: rgba(0, 255, 255, 0.2);
  color: white;
  transform: scale(1.05);
}
</style>
</head>

<body>
<div class="container">
  <div class="row justify-content-center">
    <div class="col-md-5">
      
      <!-- === Navigation Buttons === -->
      <div class="nav-links">
        <a href="CloudLogin.jsp" class="btn btn-custom">☁️ Cloud Login</a>
        <a href="Userlogin.jsp" class="btn btn-custom">👤 User Login</a>
        <a href="admin_login.jsp" class="btn btn-custom">🛡️ Admin Login</a>
        <a href="data_provider_register.jsp" class="btn btn-custom">📤 Data Provider</a>
      </div>

      <!-- === Login Card === -->
      <div class="card p-4 shadow-lg">
        <h3 class="text-center mb-4">☁ Cloud User Login</h3>
        <form action="UserLogin" method="post">
          <div class="mb-3">
            <label class="form-label">User ID</label>
            <input type="text" name="user_id" class="form-control" placeholder="Enter your User ID" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="password" name="password" class="form-control" placeholder="Enter Password" required>
          </div>

          <div class="d-flex justify-content-between mt-3">
            <button type="submit" class="btn btn-primary w-50 me-2">Login</button>
            <button type="reset" class="btn btn-secondary w-50">Reset</button>
          </div>
        </form>

        <div class="text-center mt-3">
          <a href="UserRegister.jsp">🆕 New user? Register here</a>
        </div>

        <% 
          String msg = request.getParameter("msg");
          if ("invalid".equals(msg)) { 
        %>
            <div class="alert alert-danger mt-3 text-center">Invalid User ID or Password</div>
        <% } else if ("pending".equals(msg)) { %>
            <div class="alert alert-warning mt-3 text-center">Your account is awaiting admin approval.</div>
        <% } %>
      </div>
    </div>
  </div>
</div>
</body>
</html>
