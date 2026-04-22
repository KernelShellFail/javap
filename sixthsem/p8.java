package sixthsem;

import java.util.Scanner;

class Number {
    int num;

    void input(int n) {
        num = n;
    }
}

class CheckEvenOdd extends Number {
    void check() {
        if (num % 2 == 0)
            System.out.println(num + " is EVEN");
        else
            System.out.println(num + " is ODD");
    }
}

class Factorial extends CheckEvenOdd {
    void calculate() {
        long fact = 1;
        for (int i = 1; i <= num; i++) {
            fact *= i;
        }
        System.out.println("Factorial of " + num + " = " + fact);
    }
}

public class p8 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        System.out.print("Enter a number: ");
        int n = sc.nextInt();

        Factorial obj = new Factorial();
        obj.input(n);
        obj.check();
        obj.calculate();

        sc.close();
    }
}
