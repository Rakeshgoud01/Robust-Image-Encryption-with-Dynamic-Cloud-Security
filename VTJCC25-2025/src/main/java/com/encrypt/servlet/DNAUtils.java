package com.encrypt.servlet;

public class DNAUtils {

    // Encode single byte to DNA sequence
    public static String encode(int value) {
        StringBuilder dna = new StringBuilder();
        String binary = String.format("%8s", Integer.toBinaryString(value & 0xFF)).replace(' ', '0');
        for (int i = 0; i < binary.length(); i += 2) {
            dna.append(bitsToBase(binary.substring(i, i + 2)));
        }
        return dna.toString();
    }

    // Decode DNA back to byte value
    public static int decode(String dna) {
        StringBuilder binary = new StringBuilder();
        for (char base : dna.toCharArray()) {
            binary.append(baseToBits(base));
        }
        return Integer.parseInt(binary.toString(), 2);
    }

    // Convert 2 bits to base
    private static char bitsToBase(String bits) {
        switch (bits) {
            case "00": return 'A';
            case "01": return 'C';
            case "10": return 'G';
            case "11": return 'T';
            default: throw new IllegalArgumentException("Invalid bits: " + bits);
        }
    }

    // Convert base to 2 bits
    private static String baseToBits(char base) {
        switch (base) {
            case 'A': return "00";
            case 'C': return "01";
            case 'G': return "10";
            case 'T': return "11";
            default: throw new IllegalArgumentException("Invalid base: " + base);
        }
    }
}
