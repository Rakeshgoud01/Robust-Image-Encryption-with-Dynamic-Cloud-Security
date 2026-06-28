<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login | Cloud AI Portal</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
/* ==== Background Animation ==== */
body {
  margin: 0;
  height: 100vh;
  background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
  background-size: 400% 400%;
  animation: gradientShift 10s ease infinite;
  display: flex;
  align-items: center;
  justify-content: center;
  font-family: 'Poppins', sans-serif;
  color: #fff;
}
@keyframes gradientShift {
  0% {background-position: 0% 50%;}
  50% {background-position: 100% 50%;}
  100% {background-position: 0% 50%;}
}

/* ==== Card Style ==== */
.card {
  background: rgba(255, 255, 255, 0.1);
  border: 1px solid rgba(255, 255, 255, 0.2);
  border-radius: 20px;
  backdrop-filter: blur(12px);
  box-shadow: 0 8px 32px rgba(0,0,0,0.4);
  padding: 30px;
  width: 360px;
  text-align: center;
  animation: float 6s ease-in-out infinite;
}
@keyframes float {
  0%, 100% {transform: translateY(0);}
  50% {transform: translateY(-10px);}
}

/* ==== Buttons ==== */
.btn-custom {
  background: rgba(255, 255, 255, 0.15);
  color: #fff;
  border: 1px solid rgba(255,255,255,0.3);
  border-radius: 30px;
  padding: 10px 20px;
  margin: 5px;
  transition: all 0.3s;
  text-decoration: none;
}
.btn-custom:hover {
  background: #00c6ff;
  color: #000;
  transform: scale(1.05);
}

/* ==== Form Inputs ==== */
.form-control {
  background: rgba(255,255,255,0.2);
  border: none;
  color: #fff;
}
.form-control:focus {
  background: rgba(255,255,255,0.3);
  outline: none;
  box-shadow: 0 0 5px #00c6ff;
}

/* ==== Login & Reset on Same Line ==== */
.form-actions {
  display: flex;
  justify-content: space-between;
  gap: 10px;
}

/* ==== Title ==== */
h3 {
  color: #00c6ff;
  font-weight: 600;
  text-shadow: 0 0 10px #00c6ff;
}

/* ==== Modules ==== */
.modules {
  margin-bottom: 20px;
}
</style>
</head>

<body>
  <div class="card">
    

    <h3>🛡️ Admin Login</h3>

    <form action="AdminLoginServlet" method="post">
      <div class="mb-3 text-start">
        <label>Admin ID</label>
        <input type="text" name="admin_id" class="form-control" required>
      </div>
      <div class="mb-3 text-start">
        <label>Password</label>
        <input type="password" name="password" class="form-control" required>
      </div>

      <div class="form-actions">
        <button type="submit" class="btn btn-primary w-50">Login</button>
        <button type="reset" class="btn btn-secondary w-50">Reset</button>
      </div>
    </form>

    <%
      String msg = request.getParameter("msg");
      if ("invalid".equals(msg)) {
    %>
      <div class="alert alert-danger mt-3 text-center">Invalid Admin Credentials</div>
    <% } %>
  </div>
</body>
</html>
