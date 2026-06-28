package com.encrypt.servlet;

import java.awt.image.BufferedImage;
import java.awt.image.RenderedImage;
import java.security.SecureRandom;

public class QuantumChaosDNA {

    public static class Result {
        public RenderedImage encryptedImage;
        public String keyParams;
    }

    // 🔹 Quantum Chaos DNA-inspired Encryption (simple visual inversion demo)
    public Result encrypt(BufferedImage plainImage) {
        if (plainImage == null) {
            throw new IllegalArgumentException("Plain image is null!");
        }

        int width = plainImage.getWidth();
        int height = plainImage.getHeight();

        BufferedImage cipherImage = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB);

        SecureRandom rand = new SecureRandom();
        double a = rand.nextDouble() * 10;
        double b = rand.nextDouble() * 10;
        double c = rand.nextDouble() * 10;
        double d = rand.nextDouble() * 10;

        // Simple example: color inversion (replace with chaos + DNA logic)
        for (int y = 0; y < height; y++) {
            for (int x = 0; x < width; x++) {
                int rgb = plainImage.getRGB(x, y);
                cipherImage.setRGB(x, y, 0xFFFFFF - rgb);
            }
        }

        Result result = new Result();
        result.encryptedImage = cipherImage;
        result.keyParams = "a=" + a + ", b=" + b + ", c=" + c + ", d=" + d;
        return result;
    }

 // 🔹 Decryption method (inverse of above)
    public Result decrypt(BufferedImage encryptedImage, String keyParams) {
        if (encryptedImage == null) {
            throw new IllegalArgumentException("Encrypted image is null!");
        }

        int width = encryptedImage.getWidth();
        int height = encryptedImage.getHeight();

        BufferedImage decryptedImage = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB);

        // Since encryption = color inversion, decryption = same inversion
        for (int y = 0; y < height; y++) {
            for (int x = 0; x < width; x++) {
                int rgb = encryptedImage.getRGB(x, y);
                decryptedImage.setRGB(x, y, 0xFFFFFF - rgb);
            }
        }

        Result result = new Result();
        result.encryptedImage = decryptedImage; // now holds decrypted image
        result.keyParams = keyParams;
        return result;
    }
}