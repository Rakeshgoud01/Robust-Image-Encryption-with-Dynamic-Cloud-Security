<!DOCTYPE html>
<html>
<head>
    <title>Quantum-Chaotic Image Encryption</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-5">
    <h3 class="text-center mb-4">Quantum–Chaotic Image Encryption</h3>
    <form action="EncryptImageServlet" method="post" enctype="multipart/form-data" class="card p-4 shadow">
        <div class="mb-3">
            <label for="image" class="form-label">Select Image:</label>
            <input type="file" name="image" class="form-control" accept="image/*" required>
        </div>
        <button type="submit" class="btn btn-primary w-100">Encrypt Image</button>
    </form>
</div>
</body>
</html>
