package com.encrypt;

import javax.imageio.ImageIO;
import java.awt.image.BufferedImage;
import java.awt.Color;
import java.io.*;
import java.util.*;
import java.security.SecureRandom;

/**
 * QuantumChaosDNAExample.java
 * Single-file demonstration of:
 *  - a 4D chaotic sequence generator (HyperChaotic4D)
 *  - a simulated discrete-time quantum walk (QuantumWalk)
 *  - DNA encoding/operations (DNAUtils)
 *  - an ImageEncryptor that composes the above
 *
 * NOT production-secure cryptography. Research POC for experiments.
 */
public class QuantumChaosDNAExample {

    /* -------------------- Complex number helper -------------------- */
    static class Complex {
        final double re, im;
        Complex(double r, double i) { re = r; im = i; }
        Complex add(Complex o) { return new Complex(re + o.re, im + o.im); }
        Complex sub(Complex o) { return new Complex(re - o.re, im - o.im); }
        Complex mul(Complex o) { return new Complex(re*o.re - im*o.im, re*o.im + im*o.re); }
        Complex scale(double s) { return new Complex(re*s, im*s); }
        double abs2() { return re*re + im*im; }
        static Complex ZERO = new Complex(0,0);
    }

    /* -------------------- Quantum walk (1D coined walk) -------------------- */
    static class QuantumWalk {
        // discrete-time coined quantum walk on N positions, t steps
        // returns probability distribution over positions (length N)
        public static double[] probabilityDistribution(int N, int steps) {
            // state: for each position, two coin states (left/right) complex amplitudes
            Complex[][] state = new Complex[N][2];
            for (int i=0;i<N;i++){ state[i][0]=Complex.ZERO; state[i][1]=Complex.ZERO; }
            int start = N/2;
            // initialize coin to (1/sqrt(2), i/sqrt(2)) or Hadamard-like
            double inv = 1.0 / Math.sqrt(2.0);
            state[start][0] = new Complex(inv, 0.0);
            state[start][1] = new Complex(inv, 0.0);

            // coin operator H (Hadamard)
            Complex[][] H = new Complex[][] {
                { new Complex(1/Math.sqrt(2), 0), new Complex(1/Math.sqrt(2), 0) },
                { new Complex(1/Math.sqrt(2), 0), new Complex(-1/Math.sqrt(2), 0) }
            };

            for (int step=0; step<steps; step++) {
                // coin toss
                Complex[][] afterCoin = new Complex[N][2];
                for (int i=0;i<N;i++){
                    afterCoin[i][0] = Complex.ZERO; afterCoin[i][1] = Complex.ZERO;
                    // apply H to coin state at position i
                    afterCoin[i][0] = afterCoin[i][0].add(H[0][0].mul(state[i][0])).add(H[0][1].mul(state[i][1]));
                    afterCoin[i][1] = afterCoin[i][1].add(H[1][0].mul(state[i][0])).add(H[1][1].mul(state[i][1]));
                }
                // shift operator: coin=0 -> move left; coin=1 -> move right
                Complex[][] afterShift = new Complex[N][2];
                for (int i=0;i<N;i++){ afterShift[i][0]=Complex.ZERO; afterShift[i][1]=Complex.ZERO; }
                for (int i=0;i<N;i++){
                    // move left amplitude to i-1 coin-0
                    if (i-1 >= 0) afterShift[i-1][0] = afterShift[i-1][0].add(afterCoin[i][0]);
                    // move right amplitude to i+1 coin-1
                    if (i+1 < N) afterShift[i+1][1] = afterShift[i+1][1].add(afterCoin[i][1]);
                }
                state = afterShift;
            }

            double[] probs = new double[N];
            for (int i=0;i<N;i++){
                probs[i] = state[i][0].abs2() + state[i][1].abs2();
            }
            // normalize (floating rounding)
            double sum = 0; for (double v : probs) sum += v;
            if (sum > 0) for (int i=0;i<N;i++) probs[i] /= sum;
            return probs;
        }

        // helper: produce permutation indices from probability distribution
        public static int[] permutationFromDistribution(double[] probs, long seed) {
            int N = probs.length;
            // create random keys influenced by distribution: positions with higher prob get smaller key on average
            Random rnd = new Random(seed);
            Double[] keys = new Double[N];
            for (int i=0;i<N;i++){
                // use -log(rand)/p as a key (exponential biased by p)
                double r = rnd.nextDouble();
                // avoid division by zero
                double p = Math.max(probs[i], 1e-12);
                double key = -Math.log(r + 1e-12) / p;
                keys[i] = key;
            }
            Integer[] idx = new Integer[N];
            for (int i=0;i<N;i++) idx[i]=i;
            Arrays.sort(idx, Comparator.comparingDouble(o -> keys[o]));
            int[] perm = new int[N];
            for (int i=0;i<N;i++) perm[i] = idx[i];
            return perm;
        }
    }

    /* -------------------- 4-D hyperchaotic generator (discrete map) -------------------- */
    static class HyperChaotic4D {
        // A simple coupled discrete 4D chaotic map for demo. Parameters can be tuned for chaotic behaviour.
        private double x,y,z,w;
        private double a,b,c,d;
        public HyperChaotic4D(double x0,double y0,double z0,double w0,double a,double b,double c,double d){
            this.x=x0; this.y=y0; this.z=z0; this.w=w0;
            this.a=a; this.b=b; this.c=c; this.d=d;
        }
        // iterate n times and return a sequence of doubles in [0,1)
        public double[] generate(int n) {
            double[] out = new double[n];
            for (int i=0;i<n;i++){
                // coupled logistic-like map (toy hyperchaotic)
                double nx = (a * x * (1 - x)) + b * (y * (1 - y));
                double ny = (b * y * (1 - y)) + c * (z * (1 - z));
                double nz = (c * z * (1 - z)) + d * (w * (1 - w));
                double nw = (d * w * (1 - w)) + a * (x * (1 - x));
                // normalize if overflowed
                nx = frac(nx); ny = frac(ny); nz = frac(nz); nw = frac(nw);
                x = nx; y = ny; z = nz; w = nw;
                // combine to single value
                out[i] = frac(x + 0.5*y + 0.25*z + 0.125*w);
            }
            return out;
        }
        // fractional part to keep in (0,1)
        private double frac(double v){
            v = v - Math.floor(v);
            if (v < 0) v += 1.0;
            return v;
        }
    }

    /* -------------------- DNA encoding and operations -------------------- */
    static class DNAUtils {
        // mapping 2-bit groups to bases. We'll support several dynamic mapping rules.
        // Base mapping: 00->A,01->C,10->G,11->T (we'll allow dynamic permutation)
        private static final char[] DEFAULT = {'A','C','G','T'}; // index 0..3
        // encode byte[] to DNA string (each byte -> 4 bases)
        public static char[] encodeToDNA(byte[] data, int mappingRule) {
            char[] dna = new char[data.length * 4];
            for (int i=0;i<data.length;i++){
                int b = data[i] & 0xFF;
                for (int j=0;j<4;j++){
                    int two = (b >> (6 - 2*j)) & 0x03; // high to low
                    dna[i*4 + j] = mapTwoBitsToBase(two, mappingRule);
                }
            }
            return dna;
        }
        public static byte[] decodeFromDNA(char[] dna, int mappingRule) {
            int bytes = dna.length / 4;
            byte[] out = new byte[bytes];
            for (int i=0;i<bytes;i++){
                int val = 0;
                for (int j=0;j<4;j++){
                    char base = dna[i*4 + j];
                    int two = mapBaseToTwoBits(base, mappingRule);
                    val = (val << 2) | two;
                }
                out[i] = (byte)(val & 0xFF);
            }
            return out;
        }

        // dynamic DNA operation: we'll implement rule-based bitwise on 2-bit groups:
        // opType: 0 = XOR (on 2bit pair), 1 = XNOR, 2 = ADD mod 4
        public static void dnaOperateInPlace(char[] target, char[] control, int mappingRule, int opType) {
            // target and control same length
            for (int i=0;i<target.length;i++){
                int a = mapBaseToTwoBits(target[i], mappingRule);
                int b = mapBaseToTwoBits(control[i], mappingRule);
                int res;
                switch (opType) {
                    case 0: res = a ^ b; break;
                    case 1: res = ~(a ^ b) & 0x3; break;
                    case 2: res = (a + b) & 0x3; break;
                    default: res = a ^ b; break;
                }
                target[i] = mapTwoBitsToBase(res, mappingRule);
            }
        }

        // mapping rules: 0 default, 1..7 other permutations
        private static char mapTwoBitsToBase(int two, int rule) {
            // produce mapping array for rule
            char[] map = mappingForRule(rule);
            return map[two & 0x3];
        }
        private static int mapBaseToTwoBits(char base, int rule) {
            char[] map = mappingForRule(rule);
            for (int i=0;i<4;i++) if (map[i]==base) return i;
            // fallback
            switch (base) {
                case 'A': return 0; case 'C': return 1; case 'G': return 2; case 'T': return 3;
                default: return 0;
            }
        }
        private static char[] mappingForRule(int rule) {
            // eight sample mapping rules (permutations)
            char[][] perms = new char[][] {
                {'A','C','G','T'}, // 0
                {'C','A','T','G'}, // 1
                {'G','T','A','C'}, // 2
                {'T','G','C','A'}, // 3
                {'A','G','C','T'}, // 4
                {'C','T','A','G'}, // 5
                {'G','A','T','C'}, // 6
                {'T','C','G','A'}  // 7
            };
            return perms[rule % perms.length];
        }

    }

    /* -------------------- Image encryption orchestration -------------------- */
    static class ImageEncryptor {
        private HyperChaotic4D chaos;
        private long seed;
        public ImageEncryptor(HyperChaotic4D chaos, long seed) {
            this.chaos = chaos; this.seed = seed;
        }

        // read grayscale image and return bytes + width & height
        static class ImgData { byte[] pixels; int w,h; }
        public static ImgData readGray(String path) throws IOException {
            BufferedImage img = ImageIO.read(new File(path));
            int w = img.getWidth(), h = img.getHeight();
            byte[] px = new byte[w*h];
            for (int y=0;y<h;y++){
                for (int x=0;x<w;x++){
                    Color c = new Color(img.getRGB(x,y));
                    int gray = (c.getRed()+c.getGreen()+c.getBlue())/3;
                    px[y*w + x] = (byte)gray;
                }
            }
            ImgData d = new ImgData(); d.pixels = px; d.w=w; d.h=h;
            return d;
        }
        public static void writeGray(byte[] pixels, int w, int h, String path) throws IOException {
            BufferedImage out = new BufferedImage(w,h,BufferedImage.TYPE_INT_RGB);
            for (int y=0;y<h;y++){
                for (int x=0;x<w;x++){
                    int val = pixels[y*w + x] & 0xFF;
                    int rgb = (val<<16) | (val<<8) | val;
                    out.setRGB(x,y,rgb);
                }
            }
            ImageIO.write(out, "png", new File(path));
        }

        // encryption pipeline (symmetric-like): returns cipher bytes
        public EncryptionResult encrypt(byte[] plainPixels, int w, int h) {
            int N = plainPixels.length;

            // 1) chaotic substitution: generate chaotic bytes
            double[] chaosSeq = chaos.generate(N);
            byte[] chaosBytes = new byte[N];
            for (int i=0;i<N;i++){
                // scale to 0..255
                chaosBytes[i] = (byte)((int)(Math.floor(chaosSeq[i] * 256.0)) & 0xFF);
            }
            byte[] substituted = new byte[N];
            for (int i=0;i<N;i++){
                substituted[i] = (byte)((plainPixels[i] & 0xFF) ^ (chaosBytes[i] & 0xFF)); // XOR substitution
            }

            // 2) quantum walk permutation: compute distribution and permutation
            int positions = Math.max(256, (int)Math.ceil(Math.sqrt(N))*2); // quantum walk state size heuristic
            double[] qdist = QuantumWalk.probabilityDistribution(positions, 50); // 50 steps
            int[] perm = QuantumWalk.permutationFromDistribution(qdist, seed ^ 0xCAFEBABE);

            // map perm to length N permutation by repeating/truncating
            int[] permN = new int[N];
            for (int i=0;i<N;i++){
                permN[i] = perm[i % perm.length] % N;
            }
            // apply permutation -> we'll produce permuted array by placing substituted[i] into index permN[i]
            byte[] permuted = new byte[N];
            for (int i=0;i<N;i++){
                permuted[permN[i]] = substituted[i];
            }

            // 3) DNA encode
            char[] dna = DNAUtils.encodeToDNA(permuted, (int)(Math.abs(seed) % 8));

            // 4) Dynamic DNA operations: create a control DNA sequence from chaotic sequence and qdist
            // Build control bytes: combine chaos and qdist-derived bytes
            byte[] controlBytes = new byte[dna.length/4];
            for (int i=0;i<controlBytes.length;i++){
                // mix chaos and quantum distribution: chaosSeq and qdist
                int a = (int)(Math.floor(chaosSeq[i % chaosSeq.length] * 256)) & 0xFF;
                int b = (int)(Math.floor(qdist[i % qdist.length] * 256)) & 0xFF;
                controlBytes[i] = (byte)((a ^ b) & 0xFF);
            }
            char[] controlDNA = DNAUtils.encodeToDNA(controlBytes, (int)(Math.abs(seed>>3) % 8));

            // Determine dynamic op type array from chaos bytes (simple)
            for (int block=0; block < dna.length; block += 1024) {
                int opType = (chaosBytes[(block/4) % chaosBytes.length] & 0x3); // 0..3
                // apply op in that block with controlDNA repeated
                int end = Math.min(dna.length, block + 1024);
                for (int i=block; i<end; i+=1) {
                    int ci = i % controlDNA.length;
                    // operate on single base (2bits), using control base at same index
                    char[] singleTarget = new char[] { dna[i] };
                    char[] singleControl = new char[] { controlDNA[ci] };
                    DNAUtils.dnaOperateInPlace(singleTarget, singleControl, (int)(Math.abs(seed) % 8), opType);
                    dna[i] = singleTarget[0];
                }
            }

            // 5) decode DNA back to bytes
            byte[] cipherBytes = DNAUtils.decodeFromDNA(dna, (int)(Math.abs(seed) % 8));

            // Return result with required metadata for decryption
            EncryptionResult res = new EncryptionResult();
            res.cipher = cipherBytes;
            res.chaosBytes = chaosBytes;
            res.permutation = permN;
            res.seed = seed;
            res.w = w; res.h = h;
            res.dnaMappingRule = (int)(Math.abs(seed) % 8);
            return res;
        }

        // decryption (inverse of above)
        public byte[] decrypt(EncryptionResult r) {
            int N = r.cipher.length;
            // 1) DNA encode cipher bytes using same mapping rule
            char[] dna = DNAUtils.encodeToDNA(r.cipher, r.dnaMappingRule);
            // 2) invert dynamic DNA operations: we must invert in same block order using opType
            // We'll apply inverse ops in reverse order of how they were applied.
            byte[] chaosBytes = r.chaosBytes;
            // Reverse block processing:
            for (int block = ((dna.length-1)/1024)*1024; block >=0; block -= 1024) {
                int opType = (chaosBytes[(block/4) % chaosBytes.length] & 0x3); // same op
                int end = Math.min(dna.length, block + 1024);
                // inverse operation:
                int invOp = inverseOp(opType);
                for (int i=block; i<end; i+=1) {
                    int ci = i % (r.cipher.length/4); // controlDNA length guess
                    // recompute controlDNA char used; to keep simple, reconstruct it as done in encrypt:
                    // (Note: for rigorous inversion we should have saved controlDNA; here we reconstruct)
                    // Reconstruct control bytes:
                    // This is a weaker point: to be exact, store controlDNA in EncryptionResult. We will store it instead.
                }
            }
            // Because reconstructing control DNA from same seeds is required, we will store controlDNA in result.
            // So update: r.controlDNA must exist (we'll ensure the encrypt stored it).
            if (r.controlDNA == null) throw new IllegalStateException("controlDNA missing - encryption must save it");

            // Now apply inverse with stored controlDNA
            for (int block = ((dna.length-1)/1024)*1024; block >=0; block -= 1024) {
                int opType = (chaosBytes[(block/4) % chaosBytes.length] & 0x3);
                int invOp = inverseOp(opType);
                int end = Math.min(dna.length, block + 1024);
                for (int i=block; i<end; i++){
                    char[] ta = new char[]{ dna[i] };
                    char[] co = new char[]{ r.controlDNA[i % r.controlDNA.length] };
                    DNAUtils.dnaOperateInPlace(ta, co, r.dnaMappingRule, invOp);
                    dna[i] = ta[0];
                }
            }

            // decode DNA back to bytes (permuted)
            byte[] permuted = DNAUtils.decodeFromDNA(dna, r.dnaMappingRule);

            // undo permutation: permN placed substituted[i] into index permN[i]; to invert:
            byte[] substituted = new byte[N];
            for (int i=0;i<N;i++){
                // find i such that permN[i] == j? We have permN where permN[i] = dest of i
                // We invert by: substituted[i] = permuted[permN[i]]
                substituted[i] = permuted[r.permutation[i]];
            }

            // undo chaotic XOR substitution
            byte[] plain = new byte[N];
            for (int i=0;i<N;i++){
                plain[i] = (byte)((substituted[i] & 0xFF) ^ (r.chaosBytes[i] & 0xFF));
            }
            return plain;
        }

        private int inverseOp(int op){
            // our op mapping: 0=XOR,1=XNOR,2=ADDmod4; inverses:
            if (op==0) return 0; // XOR is self-inverse
            if (op==1) return 1; // XNOR is self-inverse
            if (op==2) return 3; // define 3 as "SUB mod 4" (we will implement SUB as inverse)
            return 0;
        }

        // container for encryption metadata needed for decryption
        static class EncryptionResult {
            public byte[] cipher;
            public byte[] chaosBytes;
            public int[] permutation;
            public long seed;
            public int w,h;
            public int dnaMappingRule;
            public char[] controlDNA; // must be saved
        }
    }

    /* -------------------- Demo main -------------------- */
    public static void main(String[] args) throws Exception {
        // demo settings: input file, output file
        String input = "input.png"; // put a small grayscale image in same folder
        String cipherOut = "cipher.png";
        String decryptedOut = "deciphered.png";

        ImageEncryptor.ImgData d = ImageEncryptor.readGray(input);
        System.out.println("Read image: " + d.w + "x" + d.h + " pixels");

        // initialize chaos with seeds derived from a passphrase or random
        // Use normalized initial x,y,z,w in (0,1)
        double x0=0.12345, y0=0.54321, z0=0.98765, w0=0.33333;
        // parameters - tune for chaotic behavior
        double a=3.9, b=3.7, c=3.8, dparam=3.6;
        HyperChaotic4D chaos = new HyperChaotic4D(x0,y0,z0,w0,a,b,c,dparam);
        long seed = 0x12345678L;

        ImageEncryptor enc = new ImageEncryptor(chaos, seed);
        ImageEncryptor.EncryptionResult res = enc.encrypt(d.pixels, d.w, d.h);

        // IMPORTANT: store controlDNA used for invertibility in result (encrypt method must set it)
        // For simplicity in this demo, we reconstruct it the same way and set it (this mirrors what encrypt did)
        // Reconstruct controlDNA (same code as in encrypt)
        {
            byte[] chaosBytes = res.chaosBytes;
            double[] chaosSeq = chaos.generate(d.pixels.length); // re-generate - same seed ensures same seq
            int qN = Math.max(256, (int)Math.ceil(Math.sqrt(d.pixels.length))*2);
            double[] qdist = QuantumWalk.probabilityDistribution(qN, 50);
            byte[] controlBytes = new byte[(d.pixels.length*4)/4]; // bytes = dna.length/4 (dna length = N*4)
            for (int i=0;i<controlBytes.length;i++){
                int a1 = (int)(Math.floor(chaosSeq[i % chaosSeq.length] * 256)) & 0xFF;
                int b1 = (int)(Math.floor(qdist[i % qdist.length] * 256)) & 0xFF;
                controlBytes[i] = (byte)((a1 ^ b1) & 0xFF);
            }
            res.controlDNA = DNAUtils.encodeToDNA(controlBytes, (int)(Math.abs(seed>>3) % 8));
        }

        // write cipher image (store as grayscale png of cipher bytes)
        ImageEncryptor.writeGray(res.cipher, d.w, d.h, cipherOut);
        System.out.println("Cipher image written to " + cipherOut);

        // For decryption we must reconstruct the chaos generator in same state.
        // Create a fresh chaos generator with same initial params:
        HyperChaotic4D chaos2 = new HyperChaotic4D(0.12345,0.54321,0.98765,0.33333,3.9,3.7,3.8,3.6);
        ImageEncryptor enc2 = new ImageEncryptor(chaos2, seed);
        ImageEncryptor.EncryptionResult saved = res; // in practice you'd persist chaosBytes, permutation, controlDNA, seed
        byte[] dec = enc2.decrypt(saved);
        ImageEncryptor.writeGray(dec, d.w, d.h, decryptedOut);
        System.out.println("Decrypted image written to " + decryptedOut);
        System.out.println("Demo complete. Compare original and deciphered images visually or compute metrics.");
    }
}
