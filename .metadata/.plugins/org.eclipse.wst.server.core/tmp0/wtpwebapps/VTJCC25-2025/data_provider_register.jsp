<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>🌐 Data Provider Registration | Cloud AI Portal</title>

<!-- Bootstrap 5 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
/* ==== Animated Gradient Background ==== */
body {
  background: linear-gradient(-45deg, #1e3c72, #2a5298, #2575fc, #6a11cb);
  background-size: 400% 400%;
  animation: gradientBG 12s ease infinite;
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  font-family: 'Poppins', sans-serif;
}

@keyframes gradientBG {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

/* ==== Provider Modules Section ==== */
.module-section {
  background: rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(15px);
  border-radius: 25px;
  padding: 30px 40px;
  width: 90%;
  max-width: 900px;
  text-align: center;
  margin-bottom: 40px;
  box-shadow: 0 8px 30px rgba(0,0,0,0.3);
  transition: transform 0.3s ease;
}
.module-section:hover {
  transform: translateY(-4px);
}
.module-section h1 {
  color: #ffffff;
  font-weight: 800;
  margin-bottom: 30px;
  text-shadow: 0 0 15px rgba(0, 255, 255, 0.5);
  letter-spacing: 1.2px;
  animation: titleGlow 3s infinite alternate;
}
@keyframes titleGlow {
  from { text-shadow: 0 0 10px #00c6ff; }
  to { text-shadow: 0 0 25px #0072ff; }
}

/* ==== Module Buttons ==== */
.module-buttons {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 20px;
}
.module-buttons a {
  position: relative;
  overflow: hidden;
  display: inline-block;
  padding: 15px 30px;
  border-radius: 50px;
  background: rgba(255,255,255,0.15);
  color: #fff;
  text-decoration: none;
  font-weight: 600;
  transition: all 0.4s ease;
  box-shadow: 0px 6px 18px rgba(0,0,0,0.3);
  border: 1px solid rgba(255,255,255,0.2);
}
.module-buttons a:hover {
  background: linear-gradient(90deg, #00c6ff, #0072ff);
  transform: translateY(-4px) scale(1.05);
  box-shadow: 0 0 20px rgba(0,198,255,0.7);
}
.module-buttons a::before {
  content: '';
  position: absolute;
  top: -50%;
  left: -50%;
  width: 200%;
  height: 200%;
  background: radial-gradient(circle at center, rgba(255,255,255,0.4), transparent 70%);
  opacity: 0;
  transition: opacity 0.4s;
}
.module-buttons a:hover::before {
  opacity: 1;
}

/* ==== Card Styling ==== */
.card {
  border: none;
  border-radius: 25px;
  background: rgba(255, 255, 255, 0.97);
  box-shadow: 0px 8px 30px rgba(0, 0, 0, 0.25);
  transition: transform 0.3s ease;
  width: 100%;
  max-width: 500px;
}
.card:hover {
  transform: translateY(-5px);
}

/* ==== Buttons ==== */
.btn-custom {
  border-radius: 50px;
  background: linear-gradient(90deg, #0072ff, #00c6ff);
  color: white;
  font-weight: 600;
  transition: all 0.3s ease;
}
.btn-custom:hover {
  background: linear-gradient(90deg, #00c6ff, #0072ff);
  transform: scale(1.05);
}
.btn-reset {
  border-radius: 50px;
  background: linear-gradient(90deg, #ff416c, #ff4b2b);
  color: white;
  font-weight: 600;
  transition: all 0.3s ease;
}
.btn-reset:hover {
  background: linear-gradient(90deg, #ff4b2b, #ff416c);
  transform: scale(1.05);
}
</style>
</head>

<body>

    <!-- ==== Provider Modules Header ==== -->
    <div class="module-section">
        <h1>🌩️  Modules</h1>
        <div class="module-buttons">
            <a href="CloudLogin.jsp">☁️ Cloud Login</a>
            <a href="Userlogin.jsp">👤 User Login</a>
            <a href="admin_login.jsp">🛡️ Admin Login</a>
            <a href="data_provider_register.jsp" style="background: linear-gradient(90deg,#00c6ff,#0072ff); box-shadow:0 0 20px rgba(0,198,255,0.7);">📤 Data Provider</a>
        </div>
    </div>

    <!-- ==== Registration Card ==== -->
    <div class="card p-5 mx-auto text-dark">
        <h2 class="text-center text-primary mb-4">📤 Data Provider Registration</h2>

        <form action="DataProviderRegisterServlet" method="post">
            <div class="mb-3">
                <label class="form-label fw-semibold">Full Name</label>
                <input type="text" name="name" class="form-control" placeholder="Enter your full name" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Email Address</label>
                <input type="email" name="email" class="form-control" placeholder="example@domain.com" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Organization</label>
                <input type="text" name="organization" class="form-control" placeholder="Your organization name" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Password</label>
                <input type="password" name="password" class="form-control" placeholder="Create a strong password" required>
            </div>

            <!-- ==== Submit & Reset in One Line ==== -->
            <div class="d-flex justify-content-between mt-4">
                <button type="submit" class="btn btn-custom w-50 me-2">🚀 Submit</button>
                <button type="reset" class="btn btn-reset w-50">🔄 Reset</button>
            </div>
        </form>

        <div class="text-center mt-4">
            <p class="text-muted mb-0">Already have an account?</p>
            <a href="data_provider_login.jsp" class="text-decoration-none fw-semibold text-primary">Login here</a>
        </div>
    </div>

</body>
</html>
