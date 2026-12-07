import 'bank_account.dart';

class SavingsBankAccount extends BankAccount {
  double minimumBalance;

  SavingsBankAccount(
    super.accountId,
    super.balance, [
    this.minimumBalance = 1000,
  ]);

  @override
  bool deposit(double amount) {
    if (amount < 100) {
      print('A savings deposit must be at least 100 EGP.');
      return false;
    }

    return super.deposit(amount);
  }

  @override
  bool withdraw(double amount) {
    if (amount <= 0) {
      print('Amount must be greater than zero.');
      return false;
    }

    if (balance - amount < minimumBalance) {
      print('The minimum balance must stay in the account.');
      return false;
    }

    balance = balance - amount;
    return true;
  }

  @override
  void showDetails() {
    print('Account ID: $accountId');
    print('Account type: Savings');
    print('Balance: ${balance.toStringAsFixed(2)} EGP');
    print('Minimum balance: ${minimumBalance.toStringAsFixed(2)} EGP');
    if (owner != null) {
      print('Owner: ${owner!.name}');
    }
  }
}
