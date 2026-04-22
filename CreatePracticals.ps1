$target = Join-Path $Home "Documents\ritika"
$javaDir = Join-Path $target "sixthsem"

if (-not (Test-Path $target)) { New-Item -Path $target -ItemType Directory -Force | Out-Null }
if (-not (Test-Path $javaDir)) { New-Item -Path $javaDir -ItemType Directory -Force | Out-Null }

# --- File Contents ---

$c_p1_md = @"
# P1 - Hello World in Java
## Algorithm
1. Start
2. Print "Hello, World!"
3. End
## Flowchart
```mermaid
flowchart TD
    A([Start]) --> B[/Print "Hello, World!"/]
    B --> C([End])
```
"@

$c_p2_md = @"
# P2 - Calculator Using Switch Case
## Algorithm
1. Start
2. Read two numbers, ``num1`` and ``num2``.
3. Read the operation symbol ``op``.
4. Switch based on ``op``:
   - If ``+``: ``result = num1 + num2``
   - If ``-``: ``result = num1 - num2``
   - If ``*``: ``result = num1 * num2``
   - If ``/``: 
     - If ``num2`` is not 0: ``result = num1 / num2``
     - Else: Print "Error: Division by zero"
   - Default: Print "Invalid operation"
5. Display the ``result`` (if valid).
6. End
## Flowchart
```mermaid
flowchart TD
    A([Start]) --> B[/Input num1, num2, op/]
    B --> C{op?}
    C -->|"+"| D[result = num1 + num2]
    C -->|"-"| E[result = num1 - num2]
    C -->|"*"| F[result = num1 * num2]
    C -->|"/"| G{num2 == 0?}
    G -->|Yes| H[/Print "Division by zero"/]
    G -->|No| I[result = num1 / num2]
    C -->|Default| J[/Print "Invalid operation"/]
    D --> K[/Display result/]
    E --> K
    F --> K
    I --> K
    H --> L([End])
    J --> L
    K --> L
```
"@

$c_p3_md = @"
# P3 - Factorial of a Number
## Algorithm
1. Start
2. Input a number ``n``.
3. Initialize ``factorial = 1``.
4. Run a loop from ``i = 1`` to ``n``:
   - ``factorial = factorial * i``
5. Print the value of ``factorial``.
6. End
## Flowchart
```mermaid
flowchart TD
    A([Start]) --> B[/Input n/]
    B --> C[factorial = 1]
    C --> D[i = 1]
    D --> E{i <= n?}
    E -->|Yes| F[factorial = factorial * i]
    F --> G[i = i + 1]
    G --> E
    E -->|No| H[/Print factorial/]
    H --> I([End])
```
"@

$c_p4_md = @"
# P4 - Star Pattern Printing
## Algorithm
1. Start
2. Set ``rows = 5``.
3. For ``i`` from 1 to ``rows``:
   - For ``j`` from 1 to ``rows - i``:
     - Print a space " "
   - For ``k`` from 1 to ``i``:
     - Print a star "*"
   - Move to a new line
4. End
## Flowchart
```mermaid
flowchart TD
    A([Start]) --> B[rows = 5]
    B --> C[i = 1]
    C --> D{i <= rows?}
    D -->|No| E([End])
    D -->|Yes| F[j = 1]
    F --> G{j <= rows - i?}
    G -->|Yes| H[/Print " "/]
    H --> I[j = j + 1]
    I --> G
    G -->|No| J[k = 1]
    J --> K{k <= i?}
    K -->|Yes| L[/Print "*"/]
    L --> M[k = k + 1]
    M --> K
    K -->|No| N[/Print Newline/]
    N --> O[i = i + 1]
    O --> D
```
"@

$c_p5_md = @"
# P5 - Decimal to Binary Conversion
## Algorithm
1. Start
2. Input a decimal number ``decimal``.
3. Set ``temp = decimal`` and ``binary = ""``.
4. If ``temp`` is 0:
   - ``binary = "0"``
5. Else, while ``temp > 0``:
   - ``remainder = temp % 2``
   - ``binary = remainder + binary``
   - ``temp = temp / 2``
6. Print the value of ``binary``.
7. End
## Flowchart
```mermaid
flowchart TD
    A([Start]) --> B[/Input decimal/]
    B --> C[temp = decimal, binary = empty]
    C --> D{temp == 0?}
    D -->|Yes| E[binary = 0]
    D -->|No| F{temp > 0?}
    F -->|Yes| G[remainder = temp % 2]
    G --> H[binary = remainder + binary]
    H --> I[temp = temp / 2]
    I --> F
    F -->|No| J[/Print binary/]
    E --> J
    J --> K([End])
```
"@

$c_p6_md = @"
# P6 - Area of Rectangle Using Constructor
## Main Algorithm
1. Start
2. Input ``length`` and ``breadth``.
3. Create a ``Rectangle`` object by calling the **Constructor** with ``length`` and ``breadth``.
4. Call the **area()** method of the object.
5. Print the returned area.
6. End
## Flowcharts
### Main Flow
```mermaid
flowchart TD
    A([Start]) --> B[/Input length, breadth/]
    B --> C[Call Rectangle Constructor]
    C --> D[Call area method]
    D --> E[/Print area/]
    E --> F([End])
```
### Constructor: Rectangle(l, b)
1. Receive ``l`` and ``b`` as parameters.
2. Set ``this.length = l``.
3. Set ``this.breadth = b``.
### Method: area()
1. Calculate ``length * breadth``.
2. Return the result.
"@

$c_p7_md = @"
# P7 - Method Overloading Demonstration
## Main Algorithm
1. Start
2. Create a ``Calculator`` object.
3. Call ``add(5, 3)`` (Parameters: int, int).
4. Call ``add(5.5, 3.2)`` (Parameters: double, double).
5. Call ``add(1, 2, 3)`` (Parameters: int, int, int).
6. Print the results for each call.
7. End
"@

$c_p8_md = @"
# P8 - Inheritance (Even, Odd, Factorial)
## Main Algorithm
1. Start
2. Input a number ``n``.
3. Create an object of ``Factorial`` class.
4. Call **input(n)** to store the number.
5. Call **check()** to verify if the number is even or odd.
6. Call **calculate()** to compute the factorial.
7. End
"@

$c_p9_md = @"
# P9 - Interface Demonstration
## Main Algorithm
1. Start
2. Create a ``Circle`` object with radius 5.
3. Create a ``Rectangle`` object with length 4 and breadth 6.
4. Call ``display()`` for the ``Circle`` object.
5. Call ``display()`` for the ``Rectangle`` object.
6. End
"@

$c_p10_md = @"
# P10 - Array Average and Sum
## Algorithm
1. Start
2. Create an array of integers ``arr``.
3. Initialize ``sum = 0``.
4. Run a loop through ``arr``:
   - Add current element to ``sum``.
5. Calculate ``average = sum / arr.length``.
6. Print ``sum`` and ``average``.
7. End
"@

$c_p11_md = @"
# P11 - Custom Exception Handling
## Algorithm
1. Start
2. Define custom exception ``InvalidAgeException``.
3. Create method ``validateAge(age)`` that throws if age < 18 or > 60.
4. Call method in try-catch block and handle exception.
5. End
"@

$c_p12_md = @"
# P12 - URL Components and Connection Info
## Algorithm
1. Start
2. Create ``URL`` object.
3. Print protocol, host, port, path.
4. Open connection and print content type/length.
5. End
"@

$c_p13_md = @"
# P13 - Producer-Consumer Problem (Threads)
## Algorithm
1. Start
2. Create shared ``Buffer`` object.
3. Start Producer and Consumer threads.
4. End
"@

$c_p1_java = @"
package sixthsem;
public class p1 {
    public static void main(String[] args) {
        System.out.println("Hello, World!");
    }
}
"@

$c_p2_java = @"
package sixthsem;
import java.util.Scanner;
public class p2 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter first number: ");
        double num1 = sc.nextDouble();
        System.out.print("Enter second number: ");
        double num2 = sc.nextDouble();
        System.out.print("Enter operation (+, -, *, /): ");
        char op = sc.next().charAt(0);
        double result;
        switch (op) {
            case '+': result = num1 + num2; System.out.println("Addition: " + result); break;
            case '-': result = num1 - num2; System.out.println("Subtraction: " + result); break;
            case '*': result = num1 * num2; System.out.println("Multiplication: " + result); break;
            case '/': if (num2 != 0) { result = num1 / num2; System.out.println("Division: " + result); } else { System.out.println("Error: Division by zero"); } break;
            default: System.out.println("Invalid operation");
        }
        sc.close();
    }
}
"@

$c_p3_java = @"
package sixthsem;
import java.util.Scanner;
public class p3 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter a number: ");
        int n = sc.nextInt();
        long factorial = 1;
        for (int i = 1; i <= n; i++) factorial *= i;
        System.out.println("Factorial of " + n + " = " + factorial);
        sc.close();
    }
}
"@

$c_p4_java = @"
package sixthsem;
public class p4 {
    public static void main(String[] args) {
        int rows = 5;
        for (int i = 1; i <= rows; i++) {
            for (int j = 1; j <= rows - i; j++) System.out.print(" ");
            for (int k = 1; k <= i; k++) System.out.print("*");
            System.out.println();
        }
    }
}
"@

$c_p5_java = @"
package sixthsem;
import java.util.Scanner;
public class p5 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter decimal number: ");
        int decimal = sc.nextInt();
        String binary = "";
        int temp = decimal;
        if (temp == 0) binary = "0";
        else while (temp > 0) { binary = (temp % 2) + binary; temp = temp / 2; }
        System.out.println("Binary of " + decimal + " = " + binary);
        sc.close();
    }
}
"@

$c_p6_java = @"
package sixthsem;
import java.util.Scanner;
class Rectangle {
    double length, breadth;
    Rectangle(double l, double b) { length = l; breadth = b; }
    double area() { return length * breadth; }
}
public class p6 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter length: "); double l = sc.nextDouble();
        System.out.print("Enter breadth: "); double b = sc.nextDouble();
        Rectangle rect = new Rectangle(l, b);
        System.out.println("Area = " + rect.area());
        sc.close();
    }
}
"@

$c_p7_java = @"
package sixthsem;
class Calculator {
    int add(int a, int b) { return a + b; }
    double add(double a, double b) { return a + b; }
    int add(int a, int b, int c) { return a + b + c; }
}
public class p7 {
    public static void main(String[] args) {
        Calculator calc = new Calculator();
        System.out.println("add(5, 3) = " + calc.add(5, 3));
        System.out.println("add(5.5, 3.2) = " + calc.add(5.5, 3.2));
        System.out.println("add(1, 2, 3) = " + calc.add(1, 2, 3));
    }
}
"@

$c_p8_java = @"
package sixthsem;
import java.util.Scanner;
class Number { int num; void input(int n) { num = n; } }
class CheckEvenOdd extends Number { void check() { if (num % 2 == 0) System.out.println(num + " is EVEN"); else System.out.println(num + " is ODD"); } }
class Factorial extends CheckEvenOdd { void calculate() { long fact = 1; for (int i = 1; i <= num; i++) fact *= i; System.out.println("Factorial of " + num + " = " + fact); } }
public class p8 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter a number: "); int n = sc.nextInt();
        Factorial obj = new Factorial(); obj.input(n); obj.check(); obj.calculate();
        sc.close();
    }
}
"@

$c_p9_java = @"
package sixthsem;
interface Shape { double area(); void display(); }
class Circle implements Shape {
    double radius; Circle(double r) { radius = r; }
    public double area() { return Math.PI * radius * radius; }
    public void display() { System.out.println("Circle - Area: " + area()); }
}
class Rectangle implements Shape {
    double length, breadth; Rectangle(double l, double b) { length = l; breadth = b; }
    public double area() { return length * breadth; }
    public void display() { System.out.println("Rectangle - Area: " + area()); }
}
public class p9 {
    public static void main(String[] args) {
        Shape circle = new Circle(5); Shape rect = new Rectangle(4, 6);
        circle.display(); rect.display();
    }
}
"@

$c_p10_java = @"
package sixthsem;
import java.util.Scanner;
public class p10 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter number of elements: "); int n = sc.nextInt();
        int[] arr = new int[n];
        System.out.println("Enter array elements:");
        for (int i = 0; i < n; i++) arr[i] = sc.nextInt();
        int sum = 0; for (int num : arr) sum += num;
        double avg = (double) sum / n;
        System.out.println("Sum = " + sum); System.out.println("Average = " + avg);
        sc.close();
    }
}
"@

$c_p11_java = @"
package sixthsem;
class InvalidAgeException extends Exception { InvalidAgeException(String msg) { super(msg); } }
public class p11 {
    static void validateAge(int age) throws InvalidAgeException {
        if (age < 18 || age > 60) throw new InvalidAgeException("Age must be between 18 and 60");
        System.out.println("Age is valid!");
    }
    public static void main(String[] args) {
        try { validateAge(15); } catch (InvalidAgeException e) { System.out.println("Caught: " + e.getMessage()); }
        try { validateAge(25); } catch (InvalidAgeException e) { System.out.println("Caught: " + e.getMessage()); }
    }
}
"@

$c_p12_java = @"
package sixthsem;
import java.net.*;
public class p12 {
    public static void main(String[] args) {
        try {
            URL url = new URL("https://www.example.com");
            System.out.println("URL: " + url.getProtocol() + "://" + url.getHost());
            URLConnection conn = url.openConnection(); conn.connect();
            System.out.println("Content Type: " + conn.getContentType());
        } catch (Exception e) { System.out.println("Error: " + e.getMessage()); }
    }
}
"@

$c_p13_java = @"
package sixthsem;
class Buffer {
    private int data; private boolean empty = true;
    synchronized void produce(int value) {
        while (!empty) try { wait(); } catch (InterruptedException e) {}
        data = value; empty = false; System.out.println("Produced: " + value); notify();
    }
    synchronized int consume() {
        while (empty) try { wait(); } catch (InterruptedException e) {}
        int value = data; empty = true; System.out.println("Consumed: " + value); notify(); return value;
    }
}
public class p13 {
    public static void main(String[] args) {
        Buffer b = new Buffer();
        new Thread(() -> { for (int i=1; i<=5; i++) b.produce(i); }).start();
        new Thread(() -> { for (int i=1; i<=5; i++) b.consume(); }).start();
    }
}
"@

# --- File List ---

$files = @(
    @{ Path = "p1.md"; Content = $c_p1_md }
    @{ Path = "p2.md"; Content = $c_p2_md }
    @{ Path = "p3.md"; Content = $c_p3_md }
    @{ Path = "p4.md"; Content = $c_p4_md }
    @{ Path = "p5.md"; Content = $c_p5_md }
    @{ Path = "p6.md"; Content = $c_p6_md }
    @{ Path = "p7.md"; Content = $c_p7_md }
    @{ Path = "p8.md"; Content = $c_p8_md }
    @{ Path = "p9.md"; Content = $c_p9_md }
    @{ Path = "p10.md"; Content = $c_p10_md }
    @{ Path = "p11.md"; Content = $c_p11_md }
    @{ Path = "p12.md"; Content = $c_p12_md }
    @{ Path = "p13.md"; Content = $c_p13_md }
    @{ Path = "sixthsem\p1.java"; Content = $c_p1_java }
    @{ Path = "sixthsem\p2.java"; Content = $c_p2_java }
    @{ Path = "sixthsem\p3.java"; Content = $c_p3_java }
    @{ Path = "sixthsem\p4.java"; Content = $c_p4_java }
    @{ Path = "sixthsem\p5.java"; Content = $c_p5_java }
    @{ Path = "sixthsem\p6.java"; Content = $c_p6_java }
    @{ Path = "sixthsem\p7.java"; Content = $c_p7_java }
    @{ Path = "sixthsem\p8.java"; Content = $c_p8_java }
    @{ Path = "sixthsem\p9.java"; Content = $c_p9_java }
    @{ Path = "sixthsem\p10.java"; Content = $c_p10_java }
    @{ Path = "sixthsem\p11.java"; Content = $c_p11_java }
    @{ Path = "sixthsem\p12.java"; Content = $c_p12_java }
    @{ Path = "sixthsem\p13.java"; Content = $c_p13_java }
)

foreach ($f in $files) {
    $p = Join-Path $target $f.Path
    $dir = Split-Path $p -Parent
    if (-not (Test-Path $dir)) { New-Item -Path $dir -ItemType Directory -Force | Out-Null }
    $f.Content | Set-Content -Path $p -Encoding UTF8
}

Write-Host "`nSuccess! 26 files created in $target" -ForegroundColor Green
Write-Host "Press any key to exit..."
[void][System.Console]::ReadKey($true)
