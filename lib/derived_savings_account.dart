// lib/derived_savings_account.dart
// Derived class: SavingsAccount extends BankAccount
// - Adds unique property: interestRate
// - Adds unique method: applyInterest()
// - Overrides withdraw() to add withdrawal limit

import 'bank_account.dart';

class SavingsAccount extends BankAccount {
  // Unique property for SavingsAccount
  double interestRate;
  int _withdrawalsThisMonth = 0;
  final int _maxWithdrawalsPerMonth = 3;

  // Constructor
  SavingsAccount({
    required String owner,
    required double initialBalance,
    required int accountNumber,
    required this.interestRate,
  }) : super(
          owner: owner,
          initialBalance: initialBalance,
          accountNumber: accountNumber,
        );

  // Unique method: apply interest to the account
  void applyInterest() {
    double interestAmount = balance * interestRate;
    deposit(interestAmount);
    print('Interest applied: \$${interestAmount.toStringAsFixed(2)} at rate of ${(interestRate * 100).toStringAsFixed(2)}%');
  }

  // Reset monthly withdrawals counter
  void resetMonthlyWithdrawals() {
    _withdrawalsThisMonth = 0;
    print('Monthly withdrawal count reset to 0');
  }

  // Get remaining withdrawals
  int get remainingWithdrawals => _maxWithdrawalsPerMonth - _withdrawalsThisMonth;

  // Override withdraw method to add withdrawal limit
  @override
  bool withdraw(double amount) {
    if (_withdrawalsThisMonth >= _maxWithdrawalsPerMonth) {
      print('Withdrawal failed: Maximum withdrawals reached for this month');
      return false;
    }
    
    // Call the parent class withdraw method
    bool success = super.withdraw(amount);
    
    if (success) {
      _withdrawalsThisMonth++;
      print('Withdrawals this month: $_withdrawalsThisMonth/$_maxWithdrawalsPerMonth');
    }
    
    return success;
  }

  // Override displayInfo to include savings-specific information
  @override
  void displayInfo() {
    super.displayInfo();
    print('Account Type: Savings');
    print('Interest Rate: ${(interestRate * 100).toStringAsFixed(2)}%');
    print('Remaining Withdrawals: $remainingWithdrawals/$_maxWithdrawalsPerMonth');
  }
}