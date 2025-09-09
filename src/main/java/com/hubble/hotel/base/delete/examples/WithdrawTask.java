package com.hubble.hotel.base.delete.examples;

class WithdrawTask implements Runnable {
    private BankAccount account;
    private String threadName;
    private int withdrawAmount;

    public WithdrawTask(BankAccount account, String threadName, int withdrawAmount) {
        this.account = account;
        this.threadName = threadName;
        this.withdrawAmount = withdrawAmount;
    }

    @Override
    public void run() {
        account.withdraw(this.withdrawAmount, threadName);
    }
}
