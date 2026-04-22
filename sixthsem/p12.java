package sixthsem;

import java.net.*;

public class p12 {
    public static void main(String[] args) {
        try {
            URL url = new URL("https://www.example.com");

            System.out.println("URL Components:");
            System.out.println("Protocol: " + url.getProtocol());
            System.out.println("Host: " + url.getHost());
            System.out.println("Port: " + url.getPort());
            System.out.println("Path: " + url.getPath());

            URLConnection conn = url.openConnection();
            conn.connect();

            System.out.println("\nConnection Info:");
            System.out.println("Content Type: " + conn.getContentType());
            System.out.println("Content Length: " + conn.getContentLength());

        } catch (Exception e) {
            System.out.println("Error: " + e.getMessage());
        }
    }
}
