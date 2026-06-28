<%@ page import="java.sql.*, java.io.*, javax.sql.*" %>
<%@ page import="Database.Database" %>
<%@ page import="java.util.Base64" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Decrypted Image Viewer | Cloud AI Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        /* === Animated Quantum Gradient Background === */
        body {
            margin: 0;
            height: 100vh;
            background: linear-gradient(-45deg, #0a0f24, #1a1a40, #16213e, #3a0ca3);
            background-size: 400% 400%;
            animation: gradientShift 12s ease infinite;
            display: flex;
            justify-content: center;
            align-items: center;
            color: #fff;
            font-family: "Poppins", sans-serif;
        }

        @keyframes gradientShift {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* === Glassmorphic Card === */
        .card-glass {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(15px);
            border-radius: 20px;
            padding: 30px 40px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.4);
            text-align: center;
            width: 500px;
        }

        .card-glass h3 {
            color: #00e0ff;
            margin-bottom: 20px;
            text-shadow: 0 0 10px rgba(0, 224, 255, 0.8);
        }

        .filename {
            font-weight: 600;
            color: #ffdd57;
            margin-bottom: 15px;
        }

        img {
            max-width: 100%;
            height: auto;
            border-radius: 12px;
            box-shadow: 0 0 20px rgba(0, 255, 255, 0.6);
            margin-top: 10px;
        }

        .btn-back {
            margin-top: 25px;
            background: linear-gradient(90deg, #00c6ff, #0072ff);
            border: none;
            border-radius: 12px;
            color: white;
            font-weight: 600;
            padding: 10px 25px;
            transition: 0.3s;
            text-decoration: none;
            display: inline-block;
        }

        .btn-back:hover {
            background: linear-gradient(90deg, #0072ff, #00c6ff);
            transform: scale(1.05);
            text-decoration: none;
        }

        .error-text {
            color: #ff6b6b;
            font-weight: 500;
        }
    </style>
</head>
<body>
    <div class="card-glass">
        <%
            String filename = (String) request.getAttribute("filename");
            String key = (String) request.getAttribute("key");
            byte[] imageBytes = null;

            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            try {
                con = Database.getConnection();
                ps = con.prepareStatement("SELECT decrypted_image FROM imagesdata WHERE filename=?");
                ps.setString(1, filename);
                rs = ps.executeQuery();

                if (rs.next()) {
                    imageBytes = rs.getBytes("decrypted_image");
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception e) {}
                try { if (ps != null) ps.close(); } catch (Exception e) {}
                try { if (con != null) con.close(); } catch (Exception e) {}
            }

            if (imageBytes != null) {
                String base64 = Base64.getEncoder().encodeToString(imageBytes);
        %>
                <h3>🔓 Decrypted Image</h3>
                <p class="filename">Filename: <%= filename %></p>
                <img src="data:image/png;base64,<%= base64 %>" alt="Decrypted Image" />
        <%
            } else {
        %>
                <h3>⚠️ No Image Found</h3>
                <p class="error-text">No decrypted image available for "<%= filename %>".</p>
        <%
            }
        %>
        <a href="Userhome.jsp" class="btn-back">← Back to Decrypt Page</a>
    </div>
</body>
</html>
