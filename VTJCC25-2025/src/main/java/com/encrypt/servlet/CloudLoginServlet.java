package com.encrypt.servlet;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import Database.Database;


@WebServlet("/CloudLoginServlet")
public class CloudLoginServlet extends HttpServlet {

    // ✅ Detect real client IP (proxy-aware)
    private String getClientIpAddress(HttpServletRequest request) {
        String[] headerNames = {
            "X-Forwarded-For",
            "Proxy-Client-IP",
            "WL-Proxy-Client-IP",
            "HTTP_CLIENT_IP",
            "HTTP_X_FORWARDED_FOR"
        };

        for (String header : headerNames) {
            String ip = request.getHeader(header);
            if (ip != null && ip.length() != 0 && !"unknown".equalsIgnoreCase(ip)) {
                if (ip.contains(",")) {
                    ip = ip.split(",")[0].trim();
                }
                return ip;
            }
        }
        return request.getRemoteAddr();
    }

    // ✅ Fallback: Get Public IP from Internet API
    private String getPublicIPv4() {
        try {
            URL url = new URL("https://api.ipify.org"); // returns plain text IP
            HttpURLConnection con = (HttpURLConnection) url.openConnection();
            con.setRequestMethod("GET");
            con.setConnectTimeout(3000);
            con.setReadTimeout(3000);

            try (BufferedReader in = new BufferedReader(new InputStreamReader(con.getInputStream()))) {
                return in.readLine();
            }
        } catch (Exception e) {
            e.printStackTrace();
            return "Unknown";
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userId = request.getParameter("user_id");
        String password = request.getParameter("password");

        String clientIP = getClientIpAddress(request);

        // ✅ If internal IP or localhost, resolve public IP
        if (clientIP.startsWith("192.168.") || clientIP.startsWith("10.") || 
            clientIP.startsWith("172.") || "127.0.0.1".equals(clientIP) || 
            "0:0:0:0:0:0:0:1".equals(clientIP)) {
            String publicIP = getPublicIPv4();
            if (publicIP != null && !"Unknown".equals(publicIP)) {
                clientIP = publicIP;
            }
        }

        System.out.println("Real-Time Detected IP: " + clientIP);

        try (Connection con = Database.getConnection()) {
            String sql = "SELECT * FROM cloud_user WHERE user_id=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, userId);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                HttpSession session = request.getSession();
                session.setAttribute("user_id", rs.getString("user_id"));
                session.setAttribute("name", rs.getString("name"));

                // ✅ Update real public IP and login time
                String update = "UPDATE cloud_user SET last_login_ip=?, last_login_time=NOW() WHERE user_id=?";
                PreparedStatement ps2 = con.prepareStatement(update);
                ps2.setString(1, clientIP);
                ps2.setString(2, userId);
                ps2.executeUpdate();

                response.sendRedirect("cloud_home.jsp");
            } else {
                response.sendRedirect("CloudLogin.jsp?msg=invalid");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("CloudLogin.jsp?msg=invalid");
        }
    }
}
