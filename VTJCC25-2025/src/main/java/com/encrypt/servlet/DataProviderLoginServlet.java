package com.encrypt.servlet;

import java.io.IOException;
import java.security.MessageDigest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Database.Database;

@WebServlet("/DataProviderLoginServlet")
public class DataProviderLoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            // Hash password
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hashBytes = md.digest(password.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b : hashBytes) sb.append(String.format("%02x", b));
            String passwordHash = sb.toString();

            Connection con = Database.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM data_providers WHERE email=? AND password_hash=?");
            ps.setString(1, email);
            ps.setString(2, passwordHash);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                String status = rs.getString("status");
                if ("Approved".equalsIgnoreCase(status)) {
                    HttpSession session = request.getSession();
                    session.setAttribute("provider_email", rs.getString("email"));   // ✅ Important
                    session.setAttribute("provider_name", rs.getString("name"));
                    session.setAttribute("provider_id", rs.getInt("id"));
					/*
					 * session.setAttribute("provider_id", rs.getInt("id"));
					 * session.setAttribute("provider_name", rs.getString("name"));
					 */
                    response.sendRedirect("provider_dashboard.jsp");
                } else {
                    response.getWriter().println("<script>alert('Your account is not approved by Admin yet.');history.back();</script>");
                }
            } else {
                response.getWriter().println("<script>alert('Invalid email or password');history.back();</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<script>alert('Error: " + e.getMessage() + "');history.back();</script>");
        }
    }
}
