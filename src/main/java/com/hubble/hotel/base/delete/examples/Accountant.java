package com.hubble.hotel.base.delete.examples;

public class Accountant {

    public static void payCheque(int amount){
        BankAccount ba = new BankAccount();
        ba.withdraw(amount, "Default Thread");
    }//end of method

    public static void main(String[] args) {
        Accountant.payCheque(10);
    }
}
