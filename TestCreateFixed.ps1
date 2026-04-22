$target = Join-Path $Home "Documents\ritika"
$javaDir = Join-Path $target "sixthsem"

if (-not (Test-Path $target)) {
    New-Item -Path $target -ItemType Directory -Force
}
if (-not (Test-Path $javaDir)) {
    New-Item -Path $javaDir -ItemType Directory -Force
}

$files = @(
    # --- Markdown Files ---
    @{ Path = "p1.md"; Content = @"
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
    }
    @{ Path = "p2.md"; Content = @"
# P2 - Calculator Using Switch Case

## Algorithm

1. Start
2. Read two numbers, `num1` and `num2`.
3. Read the operation symbol `op`.
4. Switch based on `op`:
   - If `+`: `result = num1 + num2`
   - If `-`: `result = num1 - num2`
   - If `*`: `result = num1 * num2`
   - If `/`: 
     - If `num2` is not 0: `result = num1 / num2`
     - Else: Print "Error: Division by zero"
   - Default: Print "Invalid operation"
5. Display the `result` (if valid).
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
    }
    @{ Path = "p3.md"; Content = @"
# P3 - Factorial of a Number

## Algorithm

1. Start
2. Input a number `n`.
3. Initialize `factorial = 1`.
4. Run a loop from `i = 1` to `n`:
   - `factorial = factorial * i`
5. Print the value of `factorial`.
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
    }
    @{ Path = "p4.md"; Content = @"
# P4 - Star Pattern Printing

## Algorithm

1. Start
2. Set `rows = 5`.
3. For `i` from 1 to `rows`:
   - For `j` from 1 to `rows - i`:
     - Print a space " "
   - For `k` from 1 to `i`:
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
    }
    @{ Path = "p5.md"; Content = @"
# P5 - Decimal to Binary Conversion

## Algorithm

1. Start
2. Input a decimal number `decimal`.
3. Set `temp = decimal` and `binary = ""`.
4. If `temp` is 0:
   - `binary = "0"`
5. Else, while `temp > 0`:
   - `remainder = temp % 2`
   - `binary = remainder + binary`
   - `temp = temp / 2`
6. Print the value of `binary`.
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
    }
    @{ Path = "p6.md"; Content = @"
# P6 - Area of Rectangle Using Constructor

## Main Algorithm

1. Start
2. Input `length` and `breadth`.
3. Create a `Rectangle` object by calling the **Constructor** with `length` and `breadth`.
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

---

### Constructor: Rectangle(l, b)
**Algorithm:**
1. Receive `l` and `b` as parameters.
2. Set `this.length = l`.
3. Set `this.breadth = b`.

**Flowchart:**
```mermaid
flowchart TD
    A([Start Constructor]) --> B[Set length = l]
    B --> C[Set breadth = b]
    C --> D([End Constructor])
```

---

### Method: area()
**Algorithm:**
1. Calculate `length * breadth`.
2. Return the result.

**Flowchart:**
```mermaid
flowchart TD
    A([Start area]) --> B[Return length * breadth]
    B --> C([End area])
```
"@
    }
    @{ Path = "p7.md"; Content = @"
# P7 - Method Overloading Demonstration

## Main Algorithm

1. Start
2. Create a `Calculator` object.
3. Call `add(5, 3)` (Parameters: int, int).
4. Call `add(5.5, 3.2)` (Parameters: double, double).
5. Call `add(1, 2, 3)` (Parameters: int, int, int).
6. Print the results for each call.
7. End

## Flowcharts

### Main Flow
```mermaid
flowchart TD
    A([Start]) --> B[Create Calculator object]
    B --> C[Call add int, int]
    C --> D[Call add double, double]
    D --> E[Call add int, int, int]
    E --> F[Display Results]
    F --> G([End])
```

---

### Method: add(int a, int b)
**Algorithm:** Return `a + b`.

**Flowchart:**
```mermaid
flowchart TD
    A([Start]) --> B[Return a + b]
    B --> C([End])
```

---

### Method: add(double a, double b)
**Algorithm:** Return `a + b`.

**Flowchart:**
```mermaid
flowchart TD
    A([Start]) --> B[Return a + b]
    B --> C([End])
```

---

### Method: add(int a, int b, int c)
**Algorithm:** Return `a + b + c`.

**Flowchart:**
```mermaid
flowchart TD
    A([Start]) --> B[Return a + b + c]
    B --> C([End])
```
"@
    }
    @{ Path = "p8.md"; Content = @"
# P8 - Inheritance (Even, Odd, Factorial)

## Main Algorithm

1. Start
2. Input a number `n`.
3. Create an object of `Factorial` class.
4. Call **input(n)** to store the number.
5. Call **check()** to verify if the number is even or odd.
6. Call **calculate()** to compute the factorial.
7. End

## Flowcharts

### Main Flow
```mermaid
flowchart TD
    A([Start]) --> B[/Input n/]
    B --> C[Create Factorial object]
    C --> D[Call input n]
    D --> E[Call check]
    E --> F[Call calculate]
    F --> G([End])
```

---

### Method: input(int n)
**Algorithm:**
1. Receive `n` as parameter.
2. Set `this.num = n`.

**Flowchart:**
```mermaid
flowchart TD
    A([Start]) --> B[Set num = n]
    B --> C([End])
```

---

### Method: check()
**Algorithm:**
1. If `num % 2 == 0`:
   - Print "num is EVEN"
2. Else:
   - Print "num is ODD"

**Flowchart:**
```mermaid
flowchart TD
    A([Start]) --> B{num % 2 == 0?}
    B -->|Yes| C[/Print EVEN/]
    B -->|No| D[/Print ODD/]
    C --> E([End])
    D --> E
```

---

### Method: calculate()
**Algorithm:**
1. Initialize `fact = 1`.
2. For `i = 1` to `num`:
   - `fact = fact * i`
3. Print "Factorial = fact".

**Flowchart:**
```mermaid
flowchart TD
    A([Start]) --> B[fact = 1, i = 1]
    B --> C{i <= num?}
    C -->|Yes| D[fact = fact * i]
    D --> E[i = i + 1]
    E --> C
    C -->|No| F[/Print fact/]
    F --> G([End])
```
"@
    }
    @{ Path = "p9.md"; Content = @"
# P9 - Interface Demonstration

## Main Algorithm

1. Start
2. Create a `Circle` object with radius 5.
3. Create a `Rectangle` object with length 4 and breadth 6.
4. Call `display()` for the `Circle` object.
5. Call `display()` for the `Rectangle` object.
6. End

## Flowcharts

### Main Flow
```mermaid
flowchart TD
    A([Start]) --> B[Create Circle object]
    B --> C[Create Rectangle object]
    C --> D[Call circle.display]
    D --> E[Call rect.display]
    E --> F([End])
```

---

### Class: Circle
#### Method: area()
**Algorithm:** Return `Math.PI * radius * radius`.

**Flowchart:**
```mermaid
flowchart TD
    A([Start]) --> B[Return PI * r * r]
    B --> C([End])
```

#### Method: display()
**Algorithm:** Print "Circle - Area: " + `area()`.

**Flowchart:**
```mermaid
flowchart TD
    A([Start]) --> B[Call area]
    B --> C[/Print Circle Area/]
    C --> D([End])
```

---

### Class: Rectangle
#### Method: area()
**Algorithm:** Return `length * breadth`.

**Flowchart:**
```mermaid
flowchart TD
    A([Start]) --> B[Return length * breadth]
    B --> C([End])
```

#### Method: display()
**Algorithm:** Print "Rectangle - Area: " + `area()`.

**Flowchart:**
```mermaid
flowchart TD
    A([Start]) --> B[Call area]
    B --> C[/Print Rectangle Area/]
    C --> D([End])
```
"@
    }
    @{ Path = "p10.md"; Content = @"
# P10 - Array Average and Sum

## Algorithm

1. Start
2. Create an array of integers `arr`.
3. Initialize `sum = 0`.
4. Run a loop through `arr`:
   - Add current element to `sum`.
5. Calculate `average = sum / arr.length`.
6. Print `sum` and `average`.
7. End

## Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[Initialize arr, sum=0]
    B --> C[i = 0]
    C --> D{i < arr.length?}
    D -->|Yes| E[sum = sum + arr[i]]
    E --> F[i = i + 1]
    F --> D
    D -->|No| G[average = sum / arr.length]
    G --> H[/Print sum, average/]
    H --> I([End])
```
"@
    }
    @{ Path = "p11.md"; Content = @"
# P11 - Custom Exception Handling

## Main Algorithm

1. Start
2. Define a custom exception `InvalidAgeException`.
3. Create a method `validateAge(age)`:
   - If `age < 18` or `age > 60`, **throw** `InvalidAgeException`.
   - Else, print "Age is valid".
4. In main:
   - Call `validateAge` inside a **try-catch** block.
   - If caught, print the exception message.
5. End

## Flowcharts

### Main Flow
```mermaid
flowchart TD
    A([Start]) --> B[Call validateAge 15]
    B --> C{Exception?}
    C -->|Yes| D[/Catch and Print/]
    C -->|No| E[Continue]
    E --> F[Call validateAge 25]
    F --> G([End])
```

---

### Method: validateAge(age)
**Algorithm:**
1. If `age < 18` OR `age > 60`:
   - Throw `InvalidAgeException("Age must be between 18 and 60")`.
2. Else:
   - Print "Age is valid!".

**Flowchart:**
```mermaid
flowchart TD
    A([Start validateAge]) --> B{age < 18 or age > 60?}
    B -->|Yes| C[Throw InvalidAgeException]
    B -->|No| D[/Print Valid/]
    C --> E([End])
    D --> E
```
"@
    }
    @{ Path = "p12.md"; Content = @"
# P12 - URL Components and Connection Info

## Algorithm

1. Start
2. Create a `URL` object with a specific address (`https://www.example.com`).
3. Extract and print:
   - Protocol
   - Host
   - Port
   - Path
4. Open a connection using `url.openConnection()`.
5. Connect and print:
   - Content Type
   - Content Length
6. Handle exceptions using `try-catch`.
7. End

## Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[Create URL object]
    B --> C[/Print components: protocol, host, etc./]
    C --> D[Open Connection]
    D --> E[Connect]
    E --> F[/Print content type, length/]
    F --> G([End])
    B -- Exception --> H[/Print Error/]
    H --> G
```
"@
    }
    @{ Path = "p13.md"; Content = @"
# P13 - Producer-Consumer Problem (Threads)

## Main Algorithm

1. Start
2. Create a shared `Buffer` object.
3. Create a **Producer** thread that calls `produce()` 5 times.
4. Create a **Consumer** thread that calls `consume()` 5 times.
5. Start both threads.
6. End

## Flowcharts

### Class: Buffer
#### Method: produce(value)
**Algorithm:**
1. While `empty` is false (buffer is full):
   - **wait()** for consumer to clear space.
2. Store `value` in `data`.
3. Set `empty = false`.
4. Print "Produced: value".
5. **notify()** waiting consumer.

**Flowchart:**
```mermaid
flowchart TD
    A([Start produce]) --> B{empty == false?}
    B -->|Yes| C[wait]
    C --> B
    B -->|No| D[data = value]
    D --> E[empty = false]
    E --> F[/Print Produced/]
    F --> G[notify]
    G --> H([End produce])
```

---

### Method: consume()
**Algorithm:**
1. While `empty` is true (buffer is empty):
   - **wait()** for producer to add data.
2. Retrieve `data`.
3. Set `empty = true`.
4. Print "Consumed: value".
5. **notify()** waiting producer.
6. Return the value.

**Flowchart:**
```mermaid
flowchart TD
    A([Start consume]) --> B{empty == true?}
    B -->|Yes| C[wait]
    C --> B
    B -->|No| D[value = data]
    D --> E[empty = true]
    E --> F[/Print Consumed/]
    F --> G[notify]
    G --> H[Return value]
    H --> I([End consume])
```
"@
    }

    # --- Java Files ---
    @{ Path = "sixthsem\p1.java"; Content = @"
package sixthsem;

public class p1 {
    public static void main(String[] args) {
        System.out.println("Hello, World!");
    }
}
"@
    }
    @{ Path = "sixthsem\p2.java"; Content = @"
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
            case '+':
                result = num1 + num2;
                System.out.println("Addition: " + result);
                break;
            case '-':
                result = num1 - num2;
                System.out.println("Subtraction: " + result);
                break;
            case '*':
                result = num1 * num2;
                System.out.println("Multiplication: " + result);
                break;
            case '/':
                if (num2 != 0) {
                    result = num1 / num2;
                    System.out.println("Division: " + result);
                } else {
                    System.out.println("Error: Division by zero");
                }
                break;
            default:
                System.out.println("Invalid operation");
        }
        sc.close();
    }
}
"@
    }
    @{ Path = "sixthsem\p3.java"; Content = @"
package sixthsem;

import java.util.Scanner;

public class p3 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        System.out.print("Enter a number: ");
        int n = sc.nextInt();

        long factorial = 1;
        for (int i = 1; i <= n; i++) {
            factorial *= i;
        }

        System.out.println("Factorial of " + n + " = " + factorial);
        sc.close();
    }
}
"@
    }
    @{ Path = "sixthsem\p4.java"; Content = @"
package sixthsem;

public class p4 {
    public static void main(String[] args) {
        int rows = 5;

        for (int i = 1; i <= rows; i++) {
            // Print spaces
            for (int j = 1; j <= rows - i; j++) {
                System.out.print(" ");
            }
            // Print stars
            for (int k = 1; k <= i; k++) {
                System.out.print("*");
            }
            System.out.println();
        }
    }
}
"@
    }
    @{ Path = "sixthsem\p5.java"; Content = @"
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
"@
    }
    @{ Path = "sixthsem\p6.java"; Content = @"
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
"@
    }
    @{ Path = "sixthsem\p7.java"; Content = @"
package sixthsem;

class Calculator {
    // Method overloading - same name, different parameters

    int add(int a, int b) {
        return a + b;
    }

    double add(double a, double b) {
        return a + b;
    }

    int add(int a, int b, int c) {
        return a + b + c;
    }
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
    }
    @{ Path = "sixthsem\p8.java"; Content = @"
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
"@
    }
    @{ Path = "sixthsem\p9.java"; Content = @"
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
"@
    }
    @{ Path = "sixthsem\p10.java"; Content = @"
package sixthsem;

import java.util.Scanner;

public class p10 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        System.out.print("Enter number of elements: ");
        int n = sc.nextInt();

        int[] arr = new int[n];
        System.out.println("Enter array elements:");
        for (int i = 0; i < n; i++) {
            arr[i] = sc.nextInt();
        }

        int sum = 0;
        for (int num : arr) {
            sum += num;
        }

        double avg = (double) sum / n;

        System.out.println("Sum = " + sum);
        System.out.println("Average = " + avg);

        sc.close();
    }
}
"@
    }
    @{ Path = "sixthsem\p11.java"; Content = @"
package sixthsem;

// Custom exception class
class InvalidAgeException extends Exception {
    InvalidAgeException(String msg) {
        super(msg);
    }
}

public class p11 {
    static void validateAge(int age) throws InvalidAgeException {
        if (age < 18 || age > 60) {
            throw new InvalidAgeException("Age must be between 18 and 60");
        }
        System.out.println("Age is valid!");
    }

    public static void main(String[] args) {
        try {
            validateAge(15);
        } catch (InvalidAgeException e) {
            System.out.println("Exception caught: " + e.getMessage());
        }

        try {
            validateAge(25);
        } catch (InvalidAgeException e) {
            System.out.println("Exception caught: " + e.getMessage());
        }
    }
}
"@
    }
    @{ Path = "sixthsem\p12.java"; Content = @"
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
"@
    }
    @{ Path = "sixthsem\p13.java"; Content = @"
package sixthsem;

class Buffer {
    private int data;
    private boolean empty = true;

    synchronized void produce(int value) {
        while (!empty) {
            try { wait(); } catch (InterruptedException e) {}
        }
        data = value;
        empty = false;
        System.out.println("Produced: " + value);
        notify();
    }

    synchronized int consume() {
        while (empty) {
            try { wait(); } catch (InterruptedException e) {}
        }
        int value = data;
        empty = true;
        System.out.println("Consumed: " + value);
        notify();
        return value;
    }
}

public class p13 {
    public static void main(String[] args) {
        Buffer buffer = new Buffer();

        Thread producer = new Thread(() -> {
            for (int i = 1; i <= 5; i++) {
                buffer.produce(i);
            }
        });

        Thread consumer = new Thread(() -> {
            for (int i = 1; i <= 5; i++) {
                buffer.consume();
            }
        });

        producer.start();
        consumer.start();
    }
}
"@
    }
)

foreach ($file in $files) {
    $fullPath = Join-Path $target $file.Path
    $parentDir = Split-Path $fullPath -Parent
    if (-not (Test-Path $parentDir)) {
        New-Item -Path $parentDir -ItemType Directory -Force | Out-Null
    }
    try {
        Set-Content -Path $fullPath -Value $file.Content -Encoding UTF8 -ErrorAction Stop
    } catch {
        Write-Error "Failed to write $fullPath : $($_.Exception.Message)"
    }
}

Write-Host "`nSuccess! All 26 files have been created in: $target" -ForegroundColor Green
$fileCount = (Get-ChildItem $target -Recurse | Where-Object { -not $_.PSIsContainer }).Count
Write-Host "Total Files Created: $fileCount" -ForegroundColor Cyan
Write-Host "`nPress any key to exit..."


