// lib/derived_checking_account.dart
// Derived class: CheckingAccount extends BankAccount
// - Adds unique property: overdraftLimit
// - Adds unique method: processCheck()
// - Overrides withdraw() to allow overdraft up to limit

import 'bank_account.dart';

class CheckingAccount extends BankAccount {
  // Unique property for CheckingAccount
  double overdraftLimit;
  double _overdraftFee = 25.0;

  // Constructor
  CheckingAccount({
    required String owner,
    required double initialBalance,
    required int accountNumber,
    required this.overdraftLimit,
  }) : super(
          owner: owner,
          initialBalance: initialBalance,
          accountNumber: accountNumber,
        );

  // Unique method: process a check with a fee
  bool processCheck(double amount, String checkNumber) {
    print('Processing check #$checkNumber for \$${amount.toStringAsFixed(2)}');
    // Small fee for processing a check
    double processingFee = 0.50;
    
    // First withdraw the check amount
    bool success = withdraw(amount);
    
    // If successful, also deduct the processing fee
    if (success) {
      super.withdraw(processingFee); // Use super to avoid overdraft logic for the fee
      print('Check processing fee: \$${processingFee.toStringAsFixed(2)}');
      return true;
    }
    
    return false;
  }

  // Helper method to modify balance directly for overdraft
  void _applyOverdraft(double amount) {
    // This is a workaround since we can't access _balance directly
    // We'll use a trick with deposit and withdraw to achieve the same effect
    
    // First deposit the amount (temporarily increases balance)
    super.deposit(amount);
    
    // Then withdraw double the amount to get negative balance
    super.withdraw(amount * 2);
  }

  // Override withdraw method to allow overdraft up to limit
  @override
  bool withdraw(double amount) {
    // If withdrawal amount is within regular balance, use normal withdrawal
    if (amount <= balance) {
      return super.withdraw(amount);
    }
    
    // If withdrawal would exceed balance but is within overdraft limit
    double potentialOverdraft = amount - balance;
    if (potentialOverdraft <= overdraftLimit) {
      // First zero out the balance
      double remainingBalance = balance;
      super.withdraw(remainingBalance);
      
      // Then handle the overdraft portion
      double overdraftAmount = amount - remainingBalance;
      _applyOverdraft(overdraftAmount); // Use helper method instead of direct access
      
      // Apply overdraft fee
      _applyOverdraft(_overdraftFee);
      
      print('Overdraft used: \$${overdraftAmount.toStringAsFixed(2)}');
      print('Overdraft fee applied: \$${_overdraftFee.toStringAsFixed(2)}');
      print('New balance: \$${balance.toStringAsFixed(2)}');
      return true;
    } else {
      print('Withdrawal failed: Amount exceeds balance plus overdraft limit');
      return false;
    }
  }

  // Getter for available funds (including overdraft)
  double get availableFunds => balance + overdraftLimit;

  // Override displayInfo to include checking-specific information
  @override
  void displayInfo() {
    super.displayInfo();
    print('Account Type: Checking');
    print('Overdraft Limit: \$${overdraftLimit.toStringAsFixed(2)}');
    print('Available Funds: \$${availableFunds.toStringAsFixed(2)}');
  }
}