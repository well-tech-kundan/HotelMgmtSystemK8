package com.hubble.hotel.base.delete.examples;

class BankAccount {
    private int balance = 1000;

    // Critical section: withdrawing money
    public synchronized void withdraw(int amount, String threadName) {
        if (balance >= amount) {
            System.out.println(threadName + " is going to withdraw $" + amount);
            try {
                Thread.sleep(100); // simulate processing time
                synchronized (this){

                }
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
            balance -= amount;
            System.out.println(threadName + " completed withdrawal. Remaining balance: $" + balance);
        } else {
            System.out.println(threadName + " tried to withdraw $" + amount + " but insufficient funds. Balance: $" + balance);
        }
    }
}
