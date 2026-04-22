package sixthsem;

import java.util.Scanner;

class Rectangle {
    double length, breadth;

    // Constructor
    Rectangle(double l, double b) {
        length = l;
        breadth = b;
    }

    double area() {
        return length * breadth;
    }
}

public class p6 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        System.out.print("Enter length: ");
        double l = sc.nextDouble();

        System.out.print("Enter breadth: ");
        double b = sc.nextDouble();

        Rectangle rect = new Rectangle(l, b);
        System.out.println("Area = " + rect.area());

        sc.close();
    }
}
