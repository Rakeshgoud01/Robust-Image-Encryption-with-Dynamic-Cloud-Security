package com.encrypt.servlet;

import java.io.IOException;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.security.MessageDigest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Enumeration;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Database.Database;

@WebServlet("/UserLogin")
public class UserLogin extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public UserLogin() {
        super();
    }

    // ✅ Password hashing (SHA-256)
    private String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(password.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b : hash) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    // ✅ Get the real server IPv4 address
    private String getServerIPv4() {
        try {
            Enumeration<NetworkInterface> nics = NetworkInterface.getNetworkInterfaces();
            while (nics.hasMoreElements()) {
                NetworkInterface ni = nics.nextElement();
                Enumeration<InetAddress> addrs = ni.getInetAddresses();
                while (addrs.hasMoreElements()) {
                    InetAddress addr = addrs.nextElement();
                    if (addr instanceof Inet4Address && !addr.isLoopbackAddress()) {
                        return addr.getHostAddress();
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "Unknown";
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userId = request.getParameter("user_id");
        String password = hashPassword(request.getParameter("password"));

        // ✅ Get only the server IPv4
        String serverIp = getServerIPv4();

        try (Connection con = Database.getConnection()) {
            String sql = "SELECT * FROM user WHERE user_id=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, userId);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String status = rs.getString("status");

                if ("approved".equalsIgnoreCase(status)) {
                    // ✅ Update last_login_ip with server IP only
                    String updateSql = "UPDATE user SET last_login_ip=?, last_login_time=NOW() WHERE user_id=?";
                    PreparedStatement psUpdate = con.prepareStatement(updateSql);
                    psUpdate.setString(1, serverIp);
                    psUpdate.setString(2, userId);
                    psUpdate.executeUpdate();
                    psUpdate.close();

                    // ✅ Create session and redirect
                    HttpSession session = request.getSession();
                    session.setAttribute("user_id", rs.getString("user_id"));
                    session.setAttribute("name", rs.getString("name"));

                    System.out.println("✅ User " + userId + " logged in | Server IP: " + serverIp);

                    response.sendRedirect("Userhome.jsp");
                } else {
                    response.sendRedirect("Userlogin.jsp?msg=pending");
                }
            } else {
                response.sendRedirect("Userlogin.jsp?msg=invalid");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Userlogin.jsp?msg=error");
        }
    }
}
