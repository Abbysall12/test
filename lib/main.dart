// lib/main.dart
// Main program to demonstrate base and derived classes
// Shows encapsulation and inheritance behavior

import 'bank_account.dart';
import 'derived_savings_account.dart';
import 'derived_checking_account.dart';
import 'derived_credit_account.dart';

void main() {
  print('\n===== BANKING SYSTEM DEMONSTRATION =====\n');
  
  // Demonstrate base class (BankAccount)
  print('\n----- BASE CLASS: BANK ACCOUNT -----');
  var baseAccount = BankAccount(
    owner: 'Jack Cyrus',
    initialBalance: 1000.0,
    accountNumber: 12345678,
  );
  
  print('\nInitial state:');
  baseAccount.displayInfo();
  
  print('\nDemonstrating encapsulation with getters/setters:');
  print('Balance via getter: \$${baseAccount.balance.toStringAsFixed(2)}');
  print('Account number via getter: ${baseAccount.accountNumber}');
  
  print('\nTrying to set valid account number:');
  try {
    baseAccount.accountNumber = 87654321;
    print('Account number changed successfully to: ${baseAccount.accountNumber}');
  } catch (e) {
    print('Error: $e');
  }
  
  print('\nTrying to set invalid account number:');
  try {
    baseAccount.accountNumber = 123; // Invalid: not 8 digits
    print('Account number changed successfully to: ${baseAccount.accountNumber}');
  } catch (e) {
    print('Error: $e');
  }
  
  print('\nDemonstrating methods with validation:');
  baseAccount.deposit(500.0);
  baseAccount.withdraw(200.0);
  baseAccount.withdraw(2000.0); // Should fail: insufficient funds
  baseAccount.deposit(-100.0);  // Should fail: negative amount
  
  // Demonstrate first derived class (SavingsAccount)
  print('\n\n----- DERIVED CLASS: SAVINGS ACCOUNT -----');
  var savingsAccount = SavingsAccount(
    owner: 'Diobert atiluna',
    initialBalance: 2000.0,
    accountNumber: 23456789,
    interestRate: 0.03, // 3% interest
  );
  
  print('\nInitial state:');
  savingsAccount.displayInfo();
  
  print('\nDemonstrating unique method:');
  savingsAccount.applyInterest();
  
  print('\nDemonstrating overridden method:');
  savingsAccount.withdraw(500.0); // 1st withdrawal
  savingsAccount.withdraw(300.0); // 2nd withdrawal
  savingsAccount.withdraw(200.0); // 3rd withdrawal
  savingsAccount.withdraw(100.0); // 4th withdrawal - should fail due to limit
  
  print('\nResetting monthly withdrawals:');
  savingsAccount.resetMonthlyWithdrawals();
  savingsAccount.withdraw(100.0); // Should work now
  
  // Demonstrate second derived class (CheckingAccount)
  print('\n\n----- DERIVED CLASS: CHECKING ACCOUNT -----');
  var checkingAccount = CheckingAccount(
    owner: 'Abraham Sablada',
    initialBalance: 500.0,
    accountNumber: 34567890,
    overdraftLimit: 200.0,
  );
  
  print('\nInitial state:');
  checkingAccount.displayInfo();
  
  print('\nDemonstrating unique method:');
  checkingAccount.processCheck(300.0, '1001');
  
  print('\nDemonstrating overridden method with overdraft:');
  checkingAccount.withdraw(400.0); // Should use overdraft
  checkingAccount.withdraw(500.0); // Should fail: exceeds overdraft limit
  
  // Demonstrate third derived class (CreditAccount)
  print('\n\n----- DERIVED CLASS: CREDIT ACCOUNT -----');
  var creditAccount = CreditAccount(
    owner: 'Yancy bien',
    accountNumber: 45678901,
    creditLimit: 1000.0,
    interestRate: 0.015, // 1.5% monthly interest
  );
  
  print('\nInitial state:');
  creditAccount.displayInfo();
  
  print('\nDemonstrating unique methods:');
  creditAccount.chargePurchase(500.0, 'Electronics Store');
  creditAccount.chargePurchase(300.0, 'Grocery Store');
  creditAccount.applyInterest();
  
  print('\nMaking a payment:');
  creditAccount.deposit(200.0); // In credit accounts, deposits are payments
  
  print('\nAttempting withdrawal with no positive balance:');
  creditAccount.withdraw(50.0); // Should fail
  
  print('\nFinal state:');
  creditAccount.displayInfo();
  
  print('\n===== END OF DEMONSTRATION =====');
}