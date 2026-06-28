package com.encrypt.servlet;

import java.awt.image.BufferedImage;
import java.io.*;
import java.sql.*;
import javax.imageio.ImageIO;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import Database.Database;
import com.encrypt.servlet.QuantumChaosDNA;

@WebServlet("/DecryptServlet")
public class DecryptServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String filename = request.getParameter("filename");
        String privateKey = request.getParameter("private_key"); // ✅ User-provided or fetched securely from cloud

        if (filename == null || filename.trim().isEmpty()) {
            throw new ServletException("Filename missing.");
        }
        if (privateKey == null || privateKey.trim().isEmpty()) {
            throw new ServletException("Private key is required for decryption.");
        }

        byte[] encryptedBytes = null;
        String keyParams = null;
        String storedPrivateKey = null;

        // Step 1: Fetch from database
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "SELECT encrypted_image, key_params, private_key FROM imagesdata WHERE filename=?")) {

            ps.setString(1, filename);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                encryptedBytes = rs.getBytes("encrypted_image");
                keyParams = rs.getString("key_params");
                storedPrivateKey = rs.getString("private_key");
            } else {
                throw new ServletException("No record found for filename: " + filename);
            }
        } catch (SQLException e) {
            throw new ServletException("Database fetch error: " + e.getMessage());
        }

        if (encryptedBytes == null) {
            throw new ServletException("Encrypted image not found for: " + filename);
        }

        // ✅ Step 2: Validate private key
        if (!privateKey.trim().equals(storedPrivateKey)) {
            throw new ServletException("Private key mismatch! Unauthorized decryption attempt.");
        }

        // Step 3: Convert byte[] → BufferedImage
        BufferedImage encryptedImage = ImageIO.read(new ByteArrayInputStream(encryptedBytes));
        if (encryptedImage == null) {
            throw new ServletException("Invalid encrypted image format.");
        }

        // Step 4: Decrypt using QuantumChaosDNA
        QuantumChaosDNA qDecryptor = new QuantumChaosDNA();
        QuantumChaosDNA.Result decryptedResult = qDecryptor.decrypt(encryptedImage, keyParams);
        BufferedImage decryptedImage = (BufferedImage) decryptedResult.encryptedImage;

        // Step 5: Convert decrypted image to bytes
        byte[] decryptedBytes;
        try (ByteArrayOutputStream baos = new ByteArrayOutputStream()) {
            ImageIO.write(decryptedImage, "png", baos);
            decryptedBytes = baos.toByteArray();
        }

        // Step 6: Update database with decrypted image
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "UPDATE imagesdata SET decrypted_image=? WHERE filename=?")) {

            ps.setBytes(1, decryptedBytes);
            ps.setString(2, filename);
            ps.executeUpdate();

        } catch (SQLException e) {
            throw new ServletException("Database update error: " + e.getMessage());
        }

        // Step 7: Forward to result page
        request.setAttribute("filename", filename);
        request.setAttribute("key", keyParams);
        request.getRequestDispatcher("showDecrypted.jsp").forward(request, response);
    }
}
