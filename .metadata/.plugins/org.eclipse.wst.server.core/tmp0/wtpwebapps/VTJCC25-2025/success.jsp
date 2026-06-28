<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Encryption Success</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<%-- <body class="bg-light text-center">
    <div class="container mt-5">
        <div class="card p-4 shadow-lg">
            <h3 class="text-success"><%= request.getAttribute("message") %></h3>
            <p>Filename: <strong><%= request.getAttribute("filename") %></strong></p>
            <a href="decrypt.jsp" class="btn btn-primary">Decrypt Image</a>
        </div>
    </div> --%>
   <body class="bg-dark text-light text-center">
    <div class="container mt-5">
        <h2 class="text-info">✅ Upload & Encryption Successful!</h2>
        <p class="mt-3">File <strong><%= request.getAttribute("filename") %></strong> was encrypted and processed using 4D Hyperchaotic Chen–Lü system.</p>

        <div class="row justify-content-center mt-4">
            <div class="col-md-5">
                <div class="card bg-secondary shadow">
                    <div class="card-body">
                        <h5 class="card-title text-warning">Encrypted Image</h5>
                        <img src="DisplayImageServlet?filename=<%= request.getAttribute("filename") %>&type=encrypted"
                             class="img-fluid border border-warning rounded" />
                    </div>
                </div>
            </div>

            <div class="col-md-5">
                <div class="card bg-secondary shadow">
                    <div class="card-body">
                        <h5 class="card-title text-info">4D Hyperchaotic Visualization</h5>
                        <img src="ShowChaoticGraphServlet?file=<%= request.getAttribute("filename") %>"
                             class="img-fluid border border-info rounded" />
                    </div>
                </div>
            </div>
        </div>

        <a href="Upload.jsp" class="btn btn-outline-info mt-4">⬅ Upload Another</a>
        <a href="viewGraph.jsp?filename=${filename}">View Hyperchaotic Graph</a>
    </div>
</body>
</html>
