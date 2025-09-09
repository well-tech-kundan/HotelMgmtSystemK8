package com.hubble.hotel.base.delete.examples;

public class ThreadExample {

    // A task that counts numbers
    static class CounterTask implements Runnable {
        private String name;

        public CounterTask(String name) {
            this.name = name;
        }

        @Override
        public void run() {
            for (int i = 1; i <= 5; i++) {
                System.out.println(name + " - Count: " + i);
                try {
                    Thread.sleep(100); // pause for 500 milliseconds
                } catch (InterruptedException e) {
                    System.out.println(name + " interrupted");
                }
            }
            System.out.println(name + " finished");
        }
    }

    public static void main(String[] args) {
        // Create two tasks
        Runnable task1 = new CounterTask("Thread-A");
        Runnable task2 = new CounterTask("Thread-B");

        // Create threads from the tasks
        Thread thread1 = new Thread(task1);
        Thread thread2 = new Thread(task2);

        // Start the threads
        thread1.start();
        thread2.start();

        // Main thread message
        System.out.println("Main thread finished launching both threads.");
    }
}

