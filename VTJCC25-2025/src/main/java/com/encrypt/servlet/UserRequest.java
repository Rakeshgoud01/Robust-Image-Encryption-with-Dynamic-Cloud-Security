package com.encrypt.servlet;

import java.io.IOException;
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

@WebServlet("/UserRequest")
public class UserRequest extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public UserRequest() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            // Get data from JSP form
            String imageId = request.getParameter("image_id");
            String filename = request.getParameter("filename");

            // Get requester_id from session
            HttpSession session = request.getSession(false);
            String requesterId = (session != null && session.getAttribute("user_id") != null)
                    ? (String) session.getAttribute("user_id")
                    : "UnknownUser";

            con = Database.getConnection();

            // Fetch provider_email from imagesdata table based on filename
            String providerSql = "SELECT provider_email FROM imagesdata WHERE filename = ?";
            ps = con.prepareStatement(providerSql);
            ps.setString(1, filename);
            rs = ps.executeQuery();

            String providerId = null;
            if (rs.next()) {
                providerId = rs.getString("provider_email");
            }
            rs.close();
            ps.close();

            if (providerId == null || providerId.isEmpty()) {
                request.setAttribute("message", "Provider not found for file: " + filename);
                request.getRequestDispatcher("viewImages.jsp").forward(request, response);
                return;
            }

            // Insert user request
            String insertSql = "INSERT INTO user_requests (requester_id, provider_id, image_id, filename, status) "
                             + "VALUES (?, ?, ?, ?, 'Pending')";
            ps = con.prepareStatement(insertSql);
            ps.setString(1, requesterId);
            ps.setString(2, providerId);
            ps.setInt(3, Integer.parseInt(imageId));
            ps.setString(4, filename);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                request.setAttribute("message", "Request sent successfully for file: " + filename);
            } else {
                request.setAttribute("message", "Failed to send request. Please try again.");
            }

            request.getRequestDispatcher("viewImages.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Error: " + e.getMessage());
            request.getRequestDispatcher("viewImages.jsp").forward(request, response);
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignore) {}
            try { if (ps != null) ps.close(); } catch (Exception ignore) {}
            try { if (con != null) con.close(); } catch (Exception ignore) {}
        }
    }
}
