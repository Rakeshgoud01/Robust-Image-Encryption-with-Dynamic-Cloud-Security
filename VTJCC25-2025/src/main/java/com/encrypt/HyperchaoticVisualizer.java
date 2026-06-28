package com.encrypt;
import java.awt.*;
/*
 * import java.awt.image.BufferedImage; import java.security.SecureRandom;
 * 
 * public class HyperchaoticVisualizer {
 * 
 * public static class ChaoticResult { public BufferedImage chaoticImage; public
 * String chaoticParams; }
 * 
 * public ChaoticResult generate(BufferedImage input) { int width =
 * input.getWidth(); int height = input.getHeight(); BufferedImage chaoticImage
 * = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB);
 * 
 * SecureRandom rand = new SecureRandom();
 * 
 * // Lorenz–like 4-D hyperchaotic system parameters double a = 10 +
 * rand.nextDouble() * 10; double b = 8.0 / 3.0; double c = 28 +
 * rand.nextDouble() * 10; double d = 0.1 + rand.nextDouble() * 0.3;
 * 
 * // Initial state double x = rand.nextDouble(); double y = rand.nextDouble();
 * double z = rand.nextDouble(); double w = rand.nextDouble(); double dt = 0.01;
 * 
 * // Generate chaotic sequences for pixel permutation int total = width *
 * height; int[] xSeq = new int[total]; int[] ySeq = new int[total];
 * 
 * for (int i = 0; i < total; i++) { double dx = a * (y - x) + w; double dy = c
 * * x - y - x * z; double dz = x * y - b * z; double dw = -d * y;
 * 
 * x += dx * dt; y += dy * dt; z += dz * dt; w += dw * dt;
 * 
 * // Normalize to valid pixel ranges xSeq[i] = (int) (Math.abs(x) * 1000) %
 * width; ySeq[i] = (int) (Math.abs(y) * 1000) % height; }
 * 
 * // Map pixels using generated chaotic coordinates int index = 0; for (int j =
 * 0; j < height; j++) { for (int i = 0; i < width; i++) { int rgb =
 * input.getRGB(i, j); int nx = xSeq[index]; int ny = ySeq[index];
 * chaoticImage.setRGB(nx, ny, rgb); index++; } }
 * 
 * ChaoticResult result = new ChaoticResult(); result.chaoticImage =
 * chaoticImage; result.chaoticParams = "a=" + a + ", b=" + b + ", c=" + c +
 * ", d=" + d; return result; } }
 */
import java.awt.*;
import java.awt.image.BufferedImage;
import java.security.SecureRandom;

public class HyperchaoticVisualizer {

    public static class ChaoticResult {
        public BufferedImage chaoticImage;
        public String chaoticParams;
    }

    public ChaoticResult generate(BufferedImage input) {
        int width = input.getWidth();
        int height = input.getHeight();
        BufferedImage chaoticImage = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB);

        SecureRandom rand = new SecureRandom();

        // 4D Hyperchaotic Chen–Lü system parameters
        double a = 10 + rand.nextDouble() * 10;
        double b = 8.0 / 3.0;
        double c = 28 + rand.nextDouble() * 10;
        double d = 0.5 + rand.nextDouble() * 0.5;

        // Initial state
        double x = rand.nextDouble();
        double y = rand.nextDouble();
        double z = rand.nextDouble();
        double w = rand.nextDouble();
        double dt = 0.01;

        int total = width * height;
        int[] xSeq = new int[total];
        int[] ySeq = new int[total];

        // Generate 4D chaotic coordinates
        for (int i = 0; i < total; i++) {
            double dx = a * (y - x) + w;
            double dy = c * x - x * z + y + z;
            double dz = x * y - b * z;
            double dw = -d * z + 0.2 * y;

            x += dx * dt;
            y += dy * dt;
            z += dz * dt;
            w += dw * dt;

            // Project 4D → 2D
            double projX = (x + 2 * y + 0.5 * z + 1.5 * w) / 4.0;
            double projY = (y + z + w) / 3.0;

            xSeq[i] = (int) (Math.abs(projX) * 1000) % width;
            ySeq[i] = (int) (Math.abs(projY) * 1000) % height;
        }

        // Chaotic pixel permutation (encryption look)
        int index = 0;
        for (int j = 0; j < height; j++) {
            for (int i = 0; i < width; i++) {
                int rgb = input.getRGB(i, j);
                int nx = xSeq[index];
                int ny = ySeq[index];
                chaoticImage.setRGB(nx, ny, rgb);
                index++;
            }
        }

        // ---- 🔹 Overlay Chaotic Attractor Path ----
        Graphics2D g2d = chaoticImage.createGraphics();
        g2d.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
        g2d.setStroke(new BasicStroke(1.5f));

        // Draw attractor path (color fades gradually)
        int steps = 5000;
        double xx = 0.1, yy = 0.2, zz = 0.3, ww = 0.4;
        for (int i = 0; i < steps; i++) {
            double dx = a * (yy - xx) + ww;
            double dy = c * xx - xx * zz + yy + zz;
            double dz = xx * yy - b * zz;
            double dw = -d * zz + 0.2 * yy;

            xx += dx * dt;
            yy += dy * dt;
            zz += dz * dt;
            ww += dw * dt;

            int px = (int) (Math.abs((xx + yy + ww) * 40)) % width;
            int py = (int) (Math.abs((yy + zz + ww) * 40)) % height;

            float hue = (float) ((i % 360) / 360.0);
            g2d.setColor(Color.getHSBColor(hue, 1.0f, 1.0f));
            g2d.drawLine(px, py, px, py);
        }

        // ---- 🔹 Color Enhancement ----
        for (int y1 = 0; y1 < height; y1++) {
            for (int x1 = 0; x1 < width; x1++) {
                int rgb = chaoticImage.getRGB(x1, y1);
                Color c1 = new Color(rgb);

                int r = Math.min(255, (int) (c1.getRed() * 1.2));
                int g = Math.min(255, (int) (c1.getGreen() * 1.1));
                int b2 = Math.min(255, (int) (c1.getBlue() * 1.25));

                chaoticImage.setRGB(x1, y1, new Color(r, g, b2).getRGB());
            }
        }

        g2d.dispose();

        ChaoticResult result = new ChaoticResult();
        result.chaoticImage = chaoticImage;
        result.chaoticParams = String.format(
            "4D Hyperchaotic Chen–Lü System: a=%.3f, b=%.3f, c=%.3f, d=%.3f",
            a, b, c, d
        );
        return result;
    }
}