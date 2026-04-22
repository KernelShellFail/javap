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
