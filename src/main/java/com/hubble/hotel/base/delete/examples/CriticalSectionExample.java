package com.hubble.hotel.base.delete.examples;

public class CriticalSectionExample {
    public static void main(String[] args) {
        BankAccount sharedAccount = new BankAccount();

        Thread t1 = new Thread(new WithdrawTask(sharedAccount, "Thread-1", 700));
        Thread t2 = new Thread(new WithdrawTask(sharedAccount, "Thread-2",500));

        t1.start();
        t2.start();
    }
}