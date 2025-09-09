# Dart Inheritance and Encapsulation Project

This project demonstrates object-oriented programming concepts in Dart, specifically focusing on encapsulation and inheritance. It implements a banking system with a base `BankAccount` class and multiple derived account types.

## Project Structure

```
/lib
  ├── bank_account.dart         # Base class with encapsulation features
  ├── derived_savings_account.dart  # Derived class extending base class
  ├── derived_checking_account.dart # Derived class extending base class
  ├── derived_credit_account.dart   # Derived class extending base class
  └── main.dart                 # Main program demonstrating all classes
```

## Class Summaries

### Base Class: BankAccount

- **Attributes**:
  - `owner` (public): Account owner's name
  - `_balance` (private): Current account balance
  - `_accountNumber` (private): Account identification number

- **Getters/Setters**:
  - `balance` (getter): Returns current balance
  - `accountNumber` (getter): Returns account number
  - `accountNumber` (setter): Sets account number with validation

- **Methods**:
  - `deposit(amount)`: Adds money to account with validation
  - `withdraw(amount)`: Removes money from account with validation
  - `displayInfo()`: Prints account information

### Derived Class: SavingsAccount

- **Unique Attributes**:
  - `interestRate` (public): Interest rate for the account
  - `_withdrawalsThisMonth` (private): Tracks monthly withdrawals
  - `_maxWithdrawalsPerMonth` (private): Withdrawal limit

- **Unique Methods**:
  - `applyInterest()`: Applies interest to the account balance
  - `resetMonthlyWithdrawals()`: Resets the withdrawal counter
  - `remainingWithdrawals` (getter): Returns remaining allowed withdrawals

- **Overridden Methods**:
  - `withdraw(amount)`: Adds withdrawal limit check
  - `displayInfo()`: Adds savings-specific information

### Derived Class: CheckingAccount

- **Unique Attributes**:
  - `overdraftLimit` (public): Maximum allowed overdraft
  - `_overdraftFee` (private): Fee charged for overdrafts

- **Unique Methods**:
  - `processCheck(amount, checkNumber)`: Processes a check with fee
  - `availableFunds` (getter): Returns balance plus overdraft limit

- **Overridden Methods**:
  - `withdraw(amount)`: Allows overdrafts up to limit
  - `displayInfo()`: Adds checking-specific information

### Derived Class: CreditAccount

- **Unique Attributes**:
  - `creditLimit` (public): Maximum credit available
  - `interestRate` (public): Interest rate on outstanding balance

- **Unique Methods**:
  - `chargePurchase(amount, merchant)`: Charges a purchase to the account
  - `applyInterest()`: Applies interest to outstanding balance
  - `amountOwed` (getter): Returns current debt
  - `availableCredit` (getter): Returns available credit

- **Overridden Methods**:
  - `deposit(amount)`: Handles payments to credit account
  - `withdraw(amount)`: Prevents withdrawals without positive balance
  - `displayInfo()`: Adds credit-specific information

## How to Run

1. Make sure you have Dart SDK installed on your system.
2. Clone this repository.
3. Navigate to the project directory.
4. Run the main program:

```bash
dart run lib/main.dart
```

## Expected Output

The program will demonstrate:
- Base class functionality with encapsulation
- Getter/setter validation
- Method validation
- Derived class unique properties and methods
- Overridden method behavior

## Contributors

- Member 1: Base class implementation
- Member 2: SavingsAccount implementation
- Member 3: CheckingAccount implementation
- Member 4: CreditAccount implementation