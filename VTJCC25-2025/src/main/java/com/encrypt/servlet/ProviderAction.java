package com.encrypt.servlet;

import java.io.IOException;
import java.sql.*;
import java.sql.Timestamp;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import Database.Database;

@WebServlet("/ProviderAction")
public class ProviderAction extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            // ✅ Fixed name
            String providerEmail = request.getParameter("provider_email");
            int requestId = Integer.parseInt(request.getParameter("request_id"));
            String action = request.getParameter("action");

            con = Database.getConnection();

            // Verify request belongs to this provider
            String checkSql = "SELECT * FROM user_requests WHERE id = ? AND provider_id = ?";
            ps = con.prepareStatement(checkSql);
            ps.setInt(1, requestId);
            ps.setString(2, providerEmail);
            rs = ps.executeQuery();

            if (!rs.next()) {
                request.setAttribute("message", "Unauthorized or invalid request.");
                request.getRequestDispatcher("providerRequests.jsp").forward(request, response);
                return;
            }

            int imageId = rs.getInt("image_id");
            String requesterId = rs.getString("requester_id");
            rs.close(); ps.close();

            if ("Approved".equalsIgnoreCase(action)) {
                // Fetch private key from image
                ps = con.prepareStatement("SELECT private_key FROM imagesdata WHERE id=?");
                ps.setInt(1, imageId);
                rs = ps.executeQuery();
                String privateKey = null;
                if (rs.next()) {
                    privateKey = rs.getString("private_key");
                }
                rs.close(); ps.close();

                // Step 1: Provider sends the key to cloud
                ps = con.prepareStatement(
                    "INSERT INTO cloud_shared_keys (request_id, provider_id, image_id, shared_key, status) VALUES (?,?,?,?,?)"
                );
                ps.setInt(1, requestId);
                ps.setString(2, providerEmail);
                ps.setInt(3, imageId);
                ps.setString(4, privateKey);
                ps.setString(5, "Pending");
                ps.executeUpdate();
                ps.close();

                // Update request status to approved
                ps = con.prepareStatement(
                    "UPDATE user_requests SET status=?, response_time=?, remarks=? WHERE id=?"
                );
                ps.setString(1, "Approved");
                ps.setTimestamp(2, new Timestamp(System.currentTimeMillis()));
                ps.setString(3, "Key shared to cloud, waiting for cloud delivery.");
                ps.setInt(4, requestId);
                ps.executeUpdate();

                request.setAttribute("message", "Approved and key shared to cloud.");
            } 
            else if ("Rejected".equalsIgnoreCase(action)) {
                ps = con.prepareStatement(
                    "UPDATE user_requests SET status=?, response_time=?, remarks=? WHERE id=?"
                );
                ps.setString(1, "Rejected");
                ps.setTimestamp(2, new Timestamp(System.currentTimeMillis()));
                ps.setString(3, "Request rejected by provider.");
                ps.setInt(4, requestId);
                ps.executeUpdate();

                request.setAttribute("message", "Request rejected successfully.");
            }

            request.getRequestDispatcher("providerRequests.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Error: " + e.getMessage());
            request.getRequestDispatcher("providerRequests.jsp").forward(request, response);
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignore) {}
            try { if (ps != null) ps.close(); } catch (Exception ignore) {}
            try { if (con != null) con.close(); } catch (Exception ignore) {}
        }
    }
}
