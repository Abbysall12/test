// lib/derived_credit_account.dart
// Derived class: CreditAccount extends BankAccount
// - Adds unique property: creditLimit and interestRate
// - Adds unique method: chargePurchase() and applyInterest()
// - Overrides deposit() to handle payments

import 'bank_account.dart';

class CreditAccount extends BankAccount {
  // Unique properties for CreditAccount
  double creditLimit;
  double interestRate;
  
  // Constructor
  CreditAccount({
    required String owner,
    required int accountNumber,
    required this.creditLimit,
    required this.interestRate,
  }) : super(
          owner: owner,
          initialBalance: 0, // Credit accounts start with zero balance
          accountNumber: accountNumber,
        );
  
  // In credit accounts, negative balance means you owe money
  // and positive balance means you have credit (overpaid)
  
  // Get current amount owed
  double get amountOwed => balance < 0 ? -balance : 0;
  
  // Get available credit
  double get availableCredit => creditLimit - amountOwed;
  
  // Unique method: charge a purchase to the credit account
  bool chargePurchase(double amount, String merchant) {
    if (amount <= 0) {
      print('Purchase failed: Amount must be positive');
      return false;
    }
    
    if (amount > availableCredit) {
      print('Purchase declined: Exceeds available credit');
      return false;
    }
    
    // Credit purchases reduce the balance (make it more negative)
    _modifyBalance(-amount); // Use our helper method instead of direct access
    print('Charged \$${amount.toStringAsFixed(2)} at $merchant');
    print('Available credit: \$${availableCredit.toStringAsFixed(2)}');
    return true;
  }
  
  // Unique method: apply monthly interest to outstanding balance
  void applyInterest() {
    if (amountOwed > 0) {
      double interestAmount = amountOwed * interestRate;
      // Use a protected method to modify the balance instead of accessing _balance directly
      _modifyBalance(-interestAmount); // Reduce balance by interest amount (more debt)
      print('Interest charged: \$${interestAmount.toStringAsFixed(2)} at rate of ${(interestRate * 100).toStringAsFixed(2)}%');
      print('New balance: \$${balance.toStringAsFixed(2)}');
    } else {
      print('No interest charged: No outstanding balance');
    }
  }
  
  // Protected method to modify balance directly
  void _modifyBalance(double amount) {
    // This is a workaround since we can't access _balance directly in derived class
    // We'll use the public balance getter and then set it through deposit/withdraw
    double currentBalance = balance;
    double newBalance = currentBalance + amount;
    
    // Use super.withdraw or super.deposit to bypass our overridden versions
    if (amount < 0) {
      // For negative amounts, we need to withdraw the absolute value
      if (currentBalance > 0) {
        // If we have positive balance, withdraw what we can
        double toWithdraw = currentBalance > -amount ? -amount : currentBalance;
        super.withdraw(toWithdraw);
        amount += toWithdraw; // Reduce the amount by what we withdrew
      }
      
      if (amount < 0) {
        // For the remaining negative amount, we need to make balance more negative
        // We'll use a trick: deposit a positive amount and then negate the balance
        super.deposit(-amount); // Deposit the absolute value
        // Then withdraw twice that amount to get the correct negative balance
        super.withdraw(-amount * 2);
      }
    } else {
      // For positive amounts, just deposit
      super.deposit(amount);
    }
  }
  
  // Override deposit to handle payments
  @override
  bool deposit(double amount) {
    if (amount <= 0) {
      print('Payment failed: Amount must be positive');
      return false;
    }
    
    // Use super.deposit to access the parent's implementation
    bool success = super.deposit(amount);
    if (success) {
      print('Payment of \$${amount.toStringAsFixed(2)} received');
      print('New balance: \$${balance.toStringAsFixed(2)}');
      print('Available credit: \$${availableCredit.toStringAsFixed(2)}');
    }
    return success;
  }
  
  // Override withdraw to prevent withdrawals unless there's a positive balance
  @override
  bool withdraw(double amount) {
    if (balance <= 0) {
      print('Withdrawal failed: No positive balance available');
      return false;
    }
    return super.withdraw(amount);
  }
  
  // Override displayInfo to include credit-specific information
  @override
  void displayInfo() {
    print('Account Owner: $owner');
    print('Account Number: $accountNumber');
    print('Account Type: Credit');
    print('Current Balance: \$${balance.toStringAsFixed(2)}');
    print('Amount Owed: \$${amountOwed.toStringAsFixed(2)}');
    print('Credit Limit: \$${creditLimit.toStringAsFixed(2)}');
    print('Available Credit: \$${availableCredit.toStringAsFixed(2)}');
    print('Interest Rate: ${(interestRate * 100).toStringAsFixed(2)}%');
  }
}