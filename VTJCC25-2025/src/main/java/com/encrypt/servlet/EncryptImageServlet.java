package com.encrypt.servlet;

import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;
import java.awt.image.BufferedImage;
import java.io.*;
import java.util.Random;
import javax.imageio.ImageIO;
import java.sql.*;

@MultipartConfig(maxFileSize = 16177215)
public class EncryptImageServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        Part filePart = request.getPart("image");

        if (filePart == null) {
            out.println("No file uploaded!");
            return;
        }

        // Read uploaded image
        BufferedImage inputImage = ImageIO.read(filePart.getInputStream());
        if (inputImage == null) {
            out.println("❌ Invalid image format!");
            return;
        }

        // Convert to grayscale for simplicity
        int width = inputImage.getWidth();
        int height = inputImage.getHeight();
        BufferedImage grayImage = new BufferedImage(width, height, BufferedImage.TYPE_BYTE_GRAY);
        for (int y = 0; y < height; y++) {
            for (int x = 0; x < width; x++) {
                int rgb = inputImage.getRGB(x, y);
                grayImage.setRGB(x, y, rgb);
            }
        }

        // 🔐 Quantum–Hyperchaotic–DNA Encryption (Simplified Simulation)
        Random rand = new Random();
        BufferedImage encryptedImage = new BufferedImage(width, height, BufferedImage.TYPE_BYTE_GRAY);

        for (int y = 0; y < height; y++) {
            for (int x = 0; x < width; x++) {
                int pixel = grayImage.getRGB(x, y) & 0xFF;
                double chaos = Math.sin(x * 0.01 + rand.nextDouble() * 3.1415) * 255;
                int encrypted = (int) ((pixel + chaos) % 256);
                int rgb = (encrypted << 16) | (encrypted << 8) | encrypted;
                encryptedImage.setRGB(x, y, rgb);
            }
        }

        // Save encrypted image temporarily
        String outputPath = getServletContext().getRealPath("/") + "encrypted_image.png";
        ImageIO.write(encryptedImage, "png", new File(outputPath));

        // (Optional) Store encrypted data in DB
        /*
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        ImageIO.write(encryptedImage, "png", baos);
        byte[] encryptedBytes = baos.toByteArray();

        Connection con = Dao.getConnection();
        PreparedStatement ps = con.prepareStatement("INSERT INTO encrypted_images(filename, encrypted_data) VALUES (?, ?)");
        ps.setString(1, filePart.getSubmittedFileName());
        ps.setBytes(2, encryptedBytes);
        ps.executeUpdate();
        con.close();
        */

        out.println("<div style='text-align:center;'>");
        out.println("<h3>✅ Image Encrypted Successfully!</h3>");
        out.println("<img src='encrypted_image.png' width='400'><br><br>");
        out.println("<a href='encrypted_image.png' download class='btn btn-success'>Download Encrypted Image</a>");
        out.println("</div>");
    }
}
