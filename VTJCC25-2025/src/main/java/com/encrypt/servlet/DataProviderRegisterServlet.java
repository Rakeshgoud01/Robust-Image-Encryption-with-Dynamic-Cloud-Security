package com.encrypt.servlet;

import java.io.IOException;
import java.security.MessageDigest;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Database.Database;

@WebServlet("/DataProviderRegisterServlet")
public class DataProviderRegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String organization = request.getParameter("organization");

        try {
            // Hash password using SHA-256
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hashBytes = md.digest(password.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b : hashBytes) sb.append(String.format("%02x", b));
            String passwordHash = sb.toString();

            Connection con = Database.getConnection();
            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO data_providers(name,email,password_hash,organization,status) VALUES(?,?,?,?,?)");
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, passwordHash);
            ps.setString(4, organization);
            ps.setString(5, "Pending");

            int i = ps.executeUpdate();
            if (i > 0) {
                response.getWriter().println("<script>alert('Registered successfully! Await admin approval.');window.location='data_provider_login.jsp';</script>");
            } else {
                response.getWriter().println("<script>alert('Registration failed.');history.back();</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<script>alert('Error: " + e.getMessage() + "');history.back();</script>");
        }
    }
}
