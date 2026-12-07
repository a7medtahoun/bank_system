import 'client.dart';

class BankAccount {
  int accountId;
  double balance;
  Client? owner;

  BankAccount(this.accountId, [this.balance = 0]);

  bool deposit(double amount) {
    if (amount <= 0) {
      print('Amount must be greater than zero.');
      return false;
    }

    balance = balance + amount;
    return true;
  }

  bool withdraw(double amount) {
    if (amount <= 0) {
      print('Amount must be greater than zero.');
      return false;
    }

    if (amount > balance) {
      print('There is not enough money in the account.');
      return false;
    }

    balance = balance - amount;
    return true;
  }

  void showDetails() {
    print('Account ID: $accountId');
    print('Account type: Basic');
    print('Balance: ${balance.toStringAsFixed(2)} EGP');
    if (owner != null) {
      print('Owner: ${owner!.name}');
    }
  }
}
