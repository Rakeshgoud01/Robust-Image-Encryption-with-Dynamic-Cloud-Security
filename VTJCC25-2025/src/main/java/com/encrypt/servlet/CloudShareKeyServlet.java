package com.encrypt.servlet;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import Database.Database;

@WebServlet("/CloudShareKey")
public class CloudShareKeyServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            int cloudKeyId = Integer.parseInt(request.getParameter("key_id"));
            String requesterId = request.getParameter("requester_id");

            con = Database.getConnection();

            // Fetch key from cloud storage
            ps = con.prepareStatement("SELECT * FROM cloud_shared_keys WHERE id=? AND status='Pending'");
            ps.setInt(1, cloudKeyId);
            rs = ps.executeQuery();

            if (!rs.next()) {
                request.setAttribute("message", "No pending key found for sharing.");
                request.getRequestDispatcher("cloudKeys.jsp").forward(request, response);
                return;
            }

            int requestId = rs.getInt("request_id");
            int imageId = rs.getInt("image_id");
            String providerId = rs.getString("provider_id");
            String sharedKey = rs.getString("shared_key");
            rs.close(); ps.close();

            // Cloud delivers key to user
            ps = con.prepareStatement("INSERT INTO user_received_keys (request_id, requester_id, image_id, provider_id, shared_key) VALUES (?,?,?,?,?)");
            ps.setInt(1, requestId);
            ps.setString(2, requesterId);
            ps.setInt(3, imageId);
            ps.setString(4, providerId);
            ps.setString(5, sharedKey);
            ps.executeUpdate();
            ps.close();

            // Update cloud key status
            ps = con.prepareStatement("UPDATE cloud_shared_keys SET status='SentToUser', shared_to_user_time=NOW() WHERE id=?");
            ps.setInt(1, cloudKeyId);
            ps.executeUpdate();

            request.setAttribute("message", "Key shared to user successfully.");
            request.getRequestDispatcher("cloudKeys.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Error: " + e.getMessage());
            request.getRequestDispatcher("cloudKeys.jsp").forward(request, response);
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignore) {}
            try { if (ps != null) ps.close(); } catch (Exception ignore) {}
            try { if (con != null) con.close(); } catch (Exception ignore) {}
        }
    }
}
