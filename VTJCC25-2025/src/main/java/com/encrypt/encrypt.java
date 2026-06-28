package com.encrypt;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Database.Database;

@WebServlet("/encrypt")
public class encrypt extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String UPLOAD_DIR = "D:\\MajorData2025\\VTJCC25-2025\\src\\main\\webapp\\images";
    private static final String ENCRYPT_DIR = "D:\\MajorData2025\\VTJCC25-2025\\src\\main\\webapp\\images\\encrypted";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fileName = request.getParameter("filename");
        if (fileName == null || fileName.isEmpty()) {
            throw new ServletException("Filename not provided.");
        }

        // Input file
        File inputFile = new File(UPLOAD_DIR + File.separator + fileName);
        if (!inputFile.exists()) {
            throw new ServletException("File not found: " + inputFile.getAbsolutePath());
        }

        // Ensure encrypted folder exists
        File encDir = new File(ENCRYPT_DIR);
        if (!encDir.exists()) encDir.mkdirs();

        // Encrypt file (simple XOR encryption for demo)
        String encryptedFileName = "enc_" + fileName;
        File encryptedFile = new File(ENCRYPT_DIR + File.separator + encryptedFileName);

        try (FileInputStream fis = new FileInputStream(inputFile);
             OutputStream os = java.nio.file.Files.newOutputStream(encryptedFile.toPath())) {
            byte[] buffer = new byte[1024];
            int bytesRead;
            while ((bytesRead = fis.read(buffer)) != -1) {
                for (int i = 0; i < bytesRead; i++) {
                    buffer[i] = (byte) (buffer[i] ^ 0xFF);
                }
                os.write(buffer, 0, bytesRead);
            }
        }

        // Save encrypted filename in DB
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "UPDATE images SET encrypted_filename=? WHERE filename=?")) {
            ps.setString(1, encryptedFileName);
            ps.setString(2, fileName);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Database error: " + e.getMessage());
        }

        // Forward to JSP to display encrypted image
        request.setAttribute("encryptedFile", "images/encrypted/" + encryptedFileName);
        request.getRequestDispatcher("viewEncrypted.jsp").forward(request, response);
    }
}
