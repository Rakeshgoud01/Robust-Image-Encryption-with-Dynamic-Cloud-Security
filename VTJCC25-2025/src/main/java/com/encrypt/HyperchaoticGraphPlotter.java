package com.encrypt;

/*
 * import java.awt.*; import java.awt.image.BufferedImage; import
 * java.security.SecureRandom;
 * 
 * public class HyperchaoticGraphPlotter {
 * 
 * public static class GraphResult { public BufferedImage graphImage; public
 * String parameters; }
 * 
 * public GraphResult generateGraph(int width, int height) { BufferedImage graph
 * = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB); Graphics2D g
 * = graph.createGraphics();
 * 
 * // Background g.setColor(Color.BLACK); g.fillRect(0, 0, width, height);
 * g.setRenderingHint(RenderingHints.KEY_ANTIALIASING,
 * RenderingHints.VALUE_ANTIALIAS_ON);
 * 
 * SecureRandom rand = new SecureRandom();
 * 
 * // 4D hyperchaotic Chen–Lü system parameters double a = 10 +
 * rand.nextDouble() * 10; double b = 8.0 / 3.0; double c = 28 +
 * rand.nextDouble() * 10; double d = 0.5 + rand.nextDouble() * 0.5;
 * 
 * double x = 0.1, y = 0.2, z = 0.3, w = 0.4; double dt = 0.01;
 * 
 * int steps = 30000;
 * 
 * for (int i = 0; i < steps; i++) { // 4D hyperchaotic dynamics double dx = a *
 * (y - x) + w; double dy = c * x - x * z + y + z; double dz = x * y - b * z;
 * double dw = -d * z + 0.2 * y;
 * 
 * x += dx * dt; y += dy * dt; z += dz * dt; w += dw * dt;
 * 
 * // Normalize + scale int px = (int) ((x + 30) * (width / 60.0)); int py =
 * (int) ((y + 30) * (height / 60.0));
 * 
 * // Color variation based on w float hue = (float) ((w + 10) / 20.0);
 * g.setColor(Color.getHSBColor(hue, 1.0f, 1.0f));
 * 
 * g.fillRect(px % width, py % height, 1, 1); }
 * 
 * // Labels and frame g.setColor(Color.WHITE);
 * g.drawString("4D Hyperchaotic Chen–Lü System", 20, 20);
 * g.drawString(String.format("a=%.3f  b=%.3f  c=%.3f  d=%.3f", a, b, c, d), 20,
 * 40); g.drawRect(5, 5, width - 10, height - 10);
 * 
 * g.dispose();
 * 
 * GraphResult result = new GraphResult(); result.graphImage = graph;
 * result.parameters = String.format("a=%.3f, b=%.3f, c=%.3f, d=%.3f", a, b, c,
 * d); return result; } }
 */
/*
 * import java.awt.*; import java.awt.image.BufferedImage; import
 * org.jfree.chart.*; import org.jfree.chart.plot.*; import org.jfree.data.xy.*;
 * 
 *//**
	 * Generates a 4D hyperchaotic trajectory projection graph.
	 */
/*
 * public class HyperchaoticGraphPlotter {
 * 
 *//** Result container for the generated graph */
/*
 * public static class GraphResult { public BufferedImage graphImage; public
 * String parameters; }
 * 
 *//** Generates a 4D hyperchaotic graph visualization *//*
															 * public GraphResult generateGraph(int width, int height) {
															 * XYSeries series = new
															 * XYSeries("4D Hyperchaotic Projection");
															 * 
															 * // 4D system variables double x = 0.1, y = 0.1, z = 0.1,
															 * w = 0.1; double a = 10, b = 8.0 / 3.0, c = 28, d = 0.5;
															 * double dt = 0.01;
															 * 
															 * // Generate trajectory points for (int i = 0; i < 15000;
															 * i++) { double dx = a * (y - x) + w; double dy = c * x - y
															 * - x * z; double dz = x * y - b * z + w; double dw = -d *
															 * y + 0.1 * x;
															 * 
															 * x += dx * dt; y += dy * dt; z += dz * dt; w += dw * dt;
															 * 
															 * // Project 4D → 2D (x+w vs y+z) series.add(x + w, y + z);
															 * }
															 * 
															 * // Create dataset XYSeriesCollection dataset = new
															 * XYSeriesCollection(series);
															 * 
															 * // Create chart JFreeChart chart =
															 * ChartFactory.createXYLineChart(
															 * "4D Hyperchaotic System Projection", "X+W", "Y+Z",
															 * dataset, PlotOrientation.VERTICAL, false, false, false );
															 * 
															 * // Styling chart.setBackgroundPaint(Color.BLACK); XYPlot
															 * plot = chart.getXYPlot();
															 * plot.setBackgroundPaint(Color.DARK_GRAY);
															 * plot.setDomainGridlinePaint(Color.GRAY);
															 * plot.setRangeGridlinePaint(Color.GRAY);
															 * plot.getRenderer().setSeriesPaint(0, Color.CYAN);
															 * 
															 * // Return result GraphResult result = new GraphResult();
															 * result.graphImage = chart.createBufferedImage(width,
															 * height); result.parameters =
															 * String.format("a=%.2f, b=%.2f, c=%.2f, d=%.2f", a, b, c,
															 * d); return result; } }
															 */
import java.awt.*;
import java.awt.image.BufferedImage;
import java.util.Random;
import org.jfree.chart.*;
import org.jfree.chart.plot.*;
import org.jfree.data.xy.*;

/**
 * Generates a true 4D hyperchaotic trajectory projection graph.
 */
public class HyperchaoticGraphPlotter {

    /** Container for graph image and parameters */
    public static class GraphResult {
        public BufferedImage graphImage;
        public String parameters;
    }

    /** Generates a 4D hyperchaotic graph with unique parameters each time */
    public GraphResult generateGraph(int width, int height) {
        XYSeries series = new XYSeries("4D Hyperchaotic Projection");
        Random rand = new Random();

        // Randomized initial 4D state
        double x = rand.nextDouble() * 2 - 1;
        double y = rand.nextDouble() * 2 - 1;
        double z = rand.nextDouble() * 2 - 1;
        double w = rand.nextDouble() * 2 - 1;

        // Slightly randomized parameters to ensure unique chaotic behavior
        double a = 8 + rand.nextDouble() * 4;    // 8–12
        double b = 2 + rand.nextDouble() * 2;    // 2–4
        double c = 20 + rand.nextDouble() * 10;  // 20–30
        double d = 0.3 + rand.nextDouble() * 0.5; // 0.3–0.8
        double dt = 0.01;

        // Generate trajectory points (4D → 2D projection)
        for (int i = 0; i < 15000; i++) {
            double dx = a * (y - x) + w;
            double dy = c * x - y - x * z;
            double dz = x * y - b * z + w;
            double dw = -d * y + 0.1 * x;

            x += dx * dt;
            y += dy * dt;
            z += dz * dt;
            w += dw * dt;

            // Project 4D → 2D (x+w, y+z)
            series.add(x + w, y + z);
        }

        XYSeriesCollection dataset = new XYSeriesCollection(series);

        // Create chart (4D projection)
        JFreeChart chart = ChartFactory.createXYLineChart(
                "4D Hyperchaotic System Projection",
                "X+W", "Y+Z",
                dataset,
                PlotOrientation.VERTICAL,
                false, false, false
        );

        // Style the chart
        chart.setBackgroundPaint(Color.BLACK);
        XYPlot plot = chart.getXYPlot();
        plot.setBackgroundPaint(Color.BLACK);
        plot.setDomainGridlinePaint(Color.DARK_GRAY);
        plot.setRangeGridlinePaint(Color.DARK_GRAY);

        // Give each run a random line color
        plot.getRenderer().setSeriesPaint(0, new Color(rand.nextInt(255), rand.nextInt(255), rand.nextInt(255)));

        // Output
        GraphResult result = new GraphResult();
        result.graphImage = chart.createBufferedImage(width, height);
        result.parameters = String.format("a=%.3f, b=%.3f, c=%.3f, d=%.3f", a, b, c, d);
        return result;
    }
}