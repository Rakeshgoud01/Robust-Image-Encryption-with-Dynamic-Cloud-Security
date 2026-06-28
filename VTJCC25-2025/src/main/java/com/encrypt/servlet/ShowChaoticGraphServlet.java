package com.encrypt.servlet;

import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.imageio.ImageIO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.encrypt.HyperchaoticGraphPlotter;
import com.encrypt.HyperchaoticGraphPlotter.GraphResult;

import Database.Database;

/**
 * Servlet implementation class ShowChaoticGraphServlet
 */
@WebServlet("/ShowChaoticGraphServlet")
public class ShowChaoticGraphServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ShowChaoticGraphServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		/*
		 * response.setContentType("image/png");
		 * 
		 * String filename = request.getParameter("filename"); if (filename == null ||
		 * filename.trim().equals("")) { filename = "graph_" +
		 * System.currentTimeMillis(); }
		 * 
		 * try { // ✅ Generate 4D hyperchaotic graph HyperchaoticGraphPlotter plotter =
		 * new HyperchaoticGraphPlotter(); GraphResult result =
		 * plotter.generateGraph(800, 600); BufferedImage image = result.graphImage;
		 * 
		 * // ✅ Convert image to byte array for database storage ByteArrayOutputStream
		 * baos = new ByteArrayOutputStream(); ImageIO.write(image, "png", baos); byte[]
		 * imageBytes = baos.toByteArray();
		 * 
		 * // ✅ Store in database Connection con = null; PreparedStatement ps = null;
		 * try { con = Database.getConnection(); ps = con.
		 * prepareStatement("INSERT INTO chaos_graphs (filename, graph_image, parameters) VALUES (?, ?, ?)"
		 * ); ps.setString(1, filename); ps.setBytes(2, imageBytes); ps.setString(3,
		 * result.parameters); ps.executeUpdate(); } catch (Exception e) {
		 * e.printStackTrace(); } finally { try { if (ps != null) ps.close(); } catch
		 * (Exception e) {} try { if (con != null) con.close(); } catch (Exception e) {}
		 * }
		 * 
		 * // ✅ Send image to browser OutputStream out = response.getOutputStream();
		 * ImageIO.write(image, "png", out); out.close();
		 * 
		 * } catch (Exception e) { e.printStackTrace();
		 * response.setContentType("text/html");
		 * response.getWriter().println("<h3>Error generating graph: " + e.getMessage()
		 * + "</h3>"); } }
		 */
		response.setContentType("image/png");
        String filename = request.getParameter("filename");
        if (filename == null || filename.trim().equals("")) {
            filename = "graph_" + System.currentTimeMillis();
        }

        try {
            // ✅ Generate a unique 4-D hyperchaotic graph
            HyperchaoticGraphPlotter plotter = new HyperchaoticGraphPlotter();
            GraphResult result = plotter.generateGraph(800, 600);
            BufferedImage image = result.graphImage;

            // ✅ Convert image to byte[]
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            ImageIO.write(image, "png", baos);
            byte[] imageBytes = baos.toByteArray();

            // ✅ Insert only once into DB
            try (Connection con = Database.getConnection();
                 PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO chaos_graphs (filename, graph_image, parameters) VALUES (?, ?, ?)")) {

                ps.setString(1, filename);
                ps.setBytes(2, imageBytes);
                ps.setString(3, result.parameters);
                ps.executeUpdate();
            }

            // ✅ Send image to browser
            try (OutputStream out = response.getOutputStream()) {
                ImageIO.write(image, "png", out);
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/html");
            response.getWriter().println("<h3>Error generating graph: " + e.getMessage() + "</h3>");
        }
    }

	    protected void doPost(HttpServletRequest request, HttpServletResponse response)
	            throws ServletException, IOException {
	        doGet(request, response);
	    }
	}
	
