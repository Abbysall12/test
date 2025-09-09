// lib/bank_account.dart
// Base class: BankAccount
// - Encapsulation: _balance is private
// - Provides getter for balance and getter+setter for accountNumber with validation
// - Provides at least 2 methods: deposit() and withdraw()

class BankAccount {
  final String owner;
  // Private field — encapsulated (can't be accessed from other files)
  double _balance;
  // Private account number; expose via getter/setter (setter validates)
  int _accountNumber;

  // Constructor with named parameters
  BankAccount({required this.owner, required double initialBalance, required int accountNumber})
      : _balance = initialBalance,
        _accountNumber = accountNumber;

  // Getter for balance
  double get balance => _balance;

  // Getter for account number
  int get accountNumber => _accountNumber;

  // Setter for account number with validation
  set accountNumber(int newAccountNumber) {
    // Validate that account number is positive and has exactly 8 digits
    if (newAccountNumber > 0 && newAccountNumber.toString().length == 8) {
      _accountNumber = newAccountNumber;
    } else {
      throw ArgumentError('Account number must be positive and have exactly 8 digits');
    }
  }

  // Method 1: deposit money with validation
  bool deposit(double amount) {
    if (amount <= 0) {
      print('Deposit failed: Amount must be positive');
      return false;
    }
    _balance += amount;
    print('Deposited \$${amount.toStringAsFixed(2)} -> New balance: \$${_balance.toStringAsFixed(2)}');
    return true;
  }

  // Method 2: withdraw money with validation
  bool withdraw(double amount) {
    if (amount <= 0) {
      print('Withdrawal failed: Amount must be positive');
      return false;
    }
    if (amount > _balance) {
      print('Withdrawal failed: Insufficient funds');
      return false;
    }
    _balance -= amount;
    print('Withdrew \$${amount.toStringAsFixed(2)} -> New balance: \$${_balance.toStringAsFixed(2)}');
    return true;
  }

  // Display account information
  void displayInfo() {
    print('Account Owner: $owner');
    print('Account Number: $_accountNumber');
    print('Current Balance: \$${_balance.toStringAsFixed(2)}');
  }
}