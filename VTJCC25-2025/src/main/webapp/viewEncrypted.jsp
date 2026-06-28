<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Encryption Success</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light text-center">
    <div class="container mt-5">
        <div class="card p-4 shadow-lg">
            <h3 class="text-success">${message}</h3>
            <p>Filename: <strong>${filename}</strong></p>
            <a href="decrypt.jsp" class="btn btn-primary">Decrypt Image</a>
        </div>
    </div>
</body>
</html>
