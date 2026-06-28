<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Decrypt Image | Cloud Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        /* === Background and Global Styles === */
        body {
            background: radial-gradient(circle at 30% 30%, #0f2027, #203a43, #2c5364);
            min-height: 100vh;
            color: white;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        /* === Navigation Cards === */
        .navbar-custom {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
            margin: 40px auto 20px;
        }

        .feature-card {
            width: 200px;
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 20px 10px;
            text-align: center;
            transition: all 0.3s ease;
            box-shadow: 0 4px 20px rgba(0,0,0,0.3);
        }

        .feature-card:hover {
            transform: translateY(-8px);
            background: rgba(255,255,255,0.2);
            box-shadow: 0 6px 25px rgba(0,0,0,0.4);
        }

        .feature-card i {
            font-size: 2rem;
            margin-bottom: 10px;
            color: #00c9ff;
        }

        .feature-card h5 {
            margin: 10px 0 5px;
            font-weight: 600;
            color: #fff;
        }

        .feature-card p {
            font-size: 0.9rem;
            color: #d1d1d1;
        }

        /* === Decrypt Form Card === */
        .container {
            width: 90%;
            max-width: 500px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            box-shadow: 0 4px 25px rgba(0,0,0,0.4);
            padding: 30px 40px;
            margin-bottom: 50px;
        }

        h3 {
            color: #ffd700;
            font-weight: 700;
            margin-bottom: 25px;
        }

        .form-label {
            font-weight: 600;
            color: #fff;
        }

        .form-control {
            border-radius: 8px;
            background: rgba(255,255,255,0.9);
            border: none;
        }

        .btn-decrypt {
            background: linear-gradient(45deg, #00c9ff, #92fe9d);
            border: none;
            color: #000;
            font-weight: 600;
            padding: 10px 25px;
            border-radius: 8px;
            transition: 0.3s;
        }

        .btn-decrypt:hover {
            background: linear-gradient(45deg, #92fe9d, #00c9ff);
            transform: scale(1.05);
        }
    </style>
</head>
<body>

<!-- ===== NAVIGATION MODULES ===== -->
<div class="navbar-custom">
  <a href="viewImages.jsp" class="text-decoration-none text-light">
    <div class="feature-card">
      <i class="bi bi-images"></i>
      <h5>View Data</h5>
      <p>Access uploaded cloud data.</p>
    </div>
  </a>

  <a href="userKeys.jsp" class="text-decoration-none text-light">
    <div class="feature-card">
      <i class="bi bi-key"></i>
      <h5>User Keys</h5>
      <p>Manage your encryption keys.</p>
    </div>
  </a>

  <a href="decrypt.jsp" class="text-decoration-none text-light">
    <div class="feature-card">
      <i class="bi bi-shield-lock"></i>
      <h5>Decrypt Files</h5>
      <p>Securely decrypt your images.</p>
    </div>
  </a>

  <a href="index.jsp" class="text-decoration-none text-light">
    <div class="feature-card">
      <i class="bi bi-box-arrow-right"></i>
      <h5>Logout</h5>
      <p>Sign out of your account.</p>
    </div>
  </a>
</div>

<!-- ===== DECRYPT FORM ===== -->
<div class="container text-center">
    <h3><i class="bi bi-lock-open"></i> Decrypt Encrypted Image</h3>
    <form action="DecryptServlet" method="post">
        <div class="mb-3">
            <label for="filename" class="form-label">Enter Filename</label>
            <input type="text" class="form-control" id="filename" name="filename" placeholder="example.png" required>
        </div>
        <div class="mb-3">
            <label for="private_key" class="form-label">Enter Private Key</label>
            <input type="password" class="form-control" id="private_key" name="private_key" placeholder="Enter your private key" required>
        </div>
        <button type="submit" class="btn btn-decrypt w-100 mt-3">
            <i class="bi bi-unlock"></i> Decrypt
        </button>
    </form>
</div>

</body>
</html>
