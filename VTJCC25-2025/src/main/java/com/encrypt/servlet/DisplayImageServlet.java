package com.encrypt.servlet;

import java.io.IOException;
import java.io.OutputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Database.Database;

/**
 * Servlet implementation class DisplayImageServlet
 */
@WebServlet("/DisplayImageServlet")
public class DisplayImageServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DisplayImageServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub

        String filename = request.getParameter("filename");
        String type = request.getParameter("type"); // plain, encrypted, or hyper

        if (filename == null || type == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing parameters");
            return;
        }

        byte[] imageData = null;

        try (Connection con = Database.getConnection()) {
            String query = "";
            if (type.equals("plain"))
                query = "SELECT plain_image FROM imagesdata WHERE filename=?";
            else if (type.equals("encrypted"))
                query = "SELECT encrypted_image FROM imagesdata WHERE filename=?";
            else if (type.equals("hyper"))
                query = "SELECT hyper_image FROM hyperchaotic_images WHERE filename=?";

            try (PreparedStatement ps = con.prepareStatement(query)) {
                ps.setString(1, filename);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    imageData = rs.getBytes(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        if (imageData != null) {
            response.setContentType("image/png");
            OutputStream out = response.getOutputStream();
            out.write(imageData);
            out.close();
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Image not found");
        }
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
