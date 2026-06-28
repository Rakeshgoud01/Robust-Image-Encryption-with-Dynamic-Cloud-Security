package com.encrypt.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Database.Database;

@WebServlet("/ApproveProviderServlet")
public class ApproveProviderServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");
        String action = request.getParameter("action");
        String status = action.equals("Approve") ? "Approved" : "Rejected";

        try {
            Connection con = Database.getConnection();
            PreparedStatement ps = con.prepareStatement("UPDATE data_providers SET status=? WHERE id=?");
            ps.setString(1, status);
            ps.setString(2, id);
            ps.executeUpdate();

            response.sendRedirect("admin_approve_providers.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<script>alert('Error: " + e.getMessage() + "');history.back();</script>");
        }
    }
}
