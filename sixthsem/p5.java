package sixthsem;

import java.util.Scanner;

public class p5 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        System.out.print("Enter decimal number: ");
        int decimal = sc.nextInt();

        String binary = "";
        int temp = decimal;

        if (temp == 0) {
            binary = "0";
        } else {
            while (temp > 0) {
                binary = (temp % 2) + binary;
                temp = temp / 2;
            }
        }

        System.out.println("Binary of " + decimal + " = " + binary);
        sc.close();
    }
}
