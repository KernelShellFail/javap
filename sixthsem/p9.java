package sixthsem;

interface Shape {
    double area();
    void display();
}

class Circle implements Shape {
    double radius;

    Circle(double r) {
        radius = r;
    }

    public double area() {
        return Math.PI * radius * radius;
    }

    public void display() {
        System.out.println("Circle - Area: " + area());
    }
}

class Rectangle implements Shape {
    double length, breadth;

    Rectangle(double l, double b) {
        length = l;
        breadth = b;
    }

    public double area() {
        return length * breadth;
    }

    public void display() {
        System.out.println("Rectangle - Area: " + area());
    }
}

public class p9 {
    public static void main(String[] args) {
        Shape circle = new Circle(5);
        Shape rect = new Rectangle(4, 6);

        circle.display();
        rect.display();
    }
}
