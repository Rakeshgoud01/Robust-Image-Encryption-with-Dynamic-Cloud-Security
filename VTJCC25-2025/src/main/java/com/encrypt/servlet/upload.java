package com.encrypt.servlet;

import java.awt.image.BufferedImage;
import java.io.*;
import java.sql.*;
import javax.imageio.ImageIO;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import Database.Database;
import com.encrypt.HyperchaoticVisualizer;
import com.encrypt.servlet.QuantumChaosDNA;

@WebServlet("/upload")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
    maxFileSize = 1024 * 1024 * 10,       // 10MB
    maxRequestSize = 1024 * 1024 * 50     // 50MB
)
public class upload extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String UPLOAD_DIR = "D:\\MajorData2025\\VTJCC25-2025\\src\\main\\webapp\\images";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ Get email from session
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("provider_email") == null) {
            response.sendRedirect("data_provider_login.jsp");
            return;
        }
        String providerEmail = (String) session.getAttribute("provider_email");

        // Step 1: Get uploaded file
        Part filePart = request.getPart("file");
        if (filePart == null) {
            throw new ServletException("File part missing. Make sure input name='file'");
        }

        // Step 2: Extract filename
        String fileName = getFileName(filePart);
        if (fileName == null || fileName.trim().isEmpty()) {
            throw new ServletException("Invalid file name.");
        }

        // Step 3: Create directory if it doesn't exist
        File uploadDir = new File(UPLOAD_DIR);
        if (!uploadDir.exists()) uploadDir.mkdirs();

        // Step 4: Save uploaded file
        String uploadPath = UPLOAD_DIR + File.separator + fileName;
        filePart.write(uploadPath);

        // Step 5: Read uploaded image
        BufferedImage plainImage = ImageIO.read(new File(uploadPath));
        if (plainImage == null) {
            throw new ServletException("Uploaded file is not a valid image: " + fileName);
        }

        // Step 6: Encrypt image
        QuantumChaosDNA qEncryptor = new QuantumChaosDNA();
        QuantumChaosDNA.Result result = qEncryptor.encrypt(plainImage);

        BufferedImage encryptedImage = (BufferedImage) result.encryptedImage;
        if (encryptedImage == null) {
            throw new ServletException("Encryption failed.");
        }

        // ✅ Generate random 16-character private key
        String privateKey = generateRandomKey(16);

        // Combine QuantumChaos key params with random private key
        String keyParams = result.keyParams + "; PrivateKey=" + privateKey;

        // Step 7: Convert images to byte arrays
        byte[] plainBytes;
        byte[] encryptedBytes;
        try (ByteArrayOutputStream plainBaos = new ByteArrayOutputStream();
             ByteArrayOutputStream encBaos = new ByteArrayOutputStream()) {

            ImageIO.write(plainImage, "png", plainBaos);
            ImageIO.write(encryptedImage, "png", encBaos);

            plainBytes = plainBaos.toByteArray();
            encryptedBytes = encBaos.toByteArray();
        }

        // Step 8: Insert into MySQL with provider email and private key
     // Step 8: Insert into MySQL with provider email and private key
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(
                 "INSERT INTO imagesdata(provider_email, filename, plain_image, encrypted_image, key_params, private_key) VALUES (?,?,?,?,?,?)"
             )) {

            ps.setString(1, providerEmail);
            ps.setString(2, fileName);
            ps.setBytes(3, plainBytes);
            ps.setBytes(4, encryptedBytes);
            ps.setString(5, result.keyParams);  // QuantumChaos params
            ps.setString(6, privateKey);       // Random 16-char key
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
            throw new ServletException("Database error: " + e.getMessage());
        }

        // Step 9: Generate 4D Hyperchaotic visualization
        HyperchaoticVisualizer visualizer = new HyperchaoticVisualizer();
        HyperchaoticVisualizer.ChaoticResult chaosResult = visualizer.generate(plainImage);

        ByteArrayOutputStream chaosBaos = new ByteArrayOutputStream();
        ImageIO.write(chaosResult.chaoticImage, "png", chaosBaos);
        byte[] hyperBytes = chaosBaos.toByteArray();

        // Step 10: Insert into hyperchaotic_images table
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(
                 "INSERT INTO hyperchaotic_images (image_id, filename, hyper_image, chaotic_params) " +
                 "VALUES ((SELECT id FROM imagesdata WHERE filename=?), ?, ?, ?)"
             )) {

            ps.setString(1, fileName);
            ps.setString(2, fileName);
            ps.setBytes(3, hyperBytes);
            ps.setString(4, chaosResult.chaoticParams);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
            throw new ServletException("Hyperchaotic DB error: " + e.getMessage());
        }

        // Step 11: Store chaotic graph
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "INSERT INTO chaos_graphs(filename, graph_image, parameters) VALUES (?,?,?)"
             )) {

            ps.setString(1, fileName);
            ps.setBytes(2, hyperBytes);
            ps.setString(3, chaosResult.chaoticParams);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
            throw new ServletException("Error saving hyperchaotic visualization: " + e.getMessage());
        }

        // Step 12: Forward to success.jsp
        request.setAttribute("message", "Encryption & 4D Hyperchaotic Transformation Successful!");
        request.setAttribute("filename", fileName);
        request.getRequestDispatcher("success.jsp").forward(request, response);
    }

    // ✅ Helper method: Extract filename
    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        if (contentDisp == null) return null;
        for (String token : contentDisp.split(";")) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf('=') + 1).trim().replace("\"", "");
            }
        }
        return null;
    }

    // ✅ Helper method: Generate random 16-character key
    private String generateRandomKey(int length) {
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder key = new StringBuilder();
        for (int i = 0; i < length; i++) {
            int idx = (int) (Math.random() * chars.length());
            key.append(chars.charAt(idx));
        }
        return key.toString();
    }
}
