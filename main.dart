import 'dart:io';
import 'lib/bank_account.dart';
import 'lib/savings_bank_account.dart';
import 'lib/client.dart';

void main() {
  List<Client> clients = [];
  bool running = true;

  while (running) {
    print('\n===== Banking System =====');
    print('1. Create account');
    print('2. Show all accounts');
    print('3. Show account details');
    print('4. Deposit');
    print('5. Withdraw');
    print('0. Exit');

    String choice = readText('Your choice: ');

    if (choice == '1') {
      createAccount(clients);
    } else if (choice == '2') {
      showAllAccounts(clients);
    } else if (choice == '3') {
      showAccount(clients);
    } else if (choice == '4') {
      makeTransaction(clients, true);
    } else if (choice == '5') {
      makeTransaction(clients, false);
    } else if (choice == '0') {
      running = false;
      print('Goodbye.');
    } else {
      print('Invalid choice.');
    }
  }
}

int nextAccountId = 1;

String readText(String message) {
  stdout.write(message);
  return stdin.readLineSync() ?? '';
}

double readNumber(String message) {
  stdout.write(message);
  return double.parse(stdin.readLineSync() ?? '0');
}

void createAccount(List<Client> clients) {
  print('\n--- Create account ---');
  String name = readText('Client name: ');
  String address = readText('Address: ');
  String phone = readText('Phone number: ');

  print('1. Basic account');
  print('2. Savings account');
  String choice = readText('Choose account type: ');
  double balance = readNumber('Initial balance: ');

  BankAccount account;

  if (choice == '1') {
    account = BankAccount(nextAccountId, balance);
  } else if (choice == '2') {
    if (balance < 1000) {
      print('A savings account needs at least 1000 EGP to open.');
      return;
    }
    account = SavingsBankAccount(nextAccountId, balance);
  } else {
    print('Invalid account type.');
    return;
  }

  nextAccountId = nextAccountId + 1;
  Client client = Client(name, address, phone, account);
  account.owner = client;
  clients.add(client);
  print('Account created. ID: ${account.accountId}');
}

void showAllAccounts(List<Client> clients) {
  if (clients.isEmpty) {
    print('There are no accounts.');
    return;
  }

  for (Client client in clients) {
    print('ID: ${client.account.accountId} - ${client.name}');
  }
}

Client? findClient(List<Client> clients, int accountId) {
  for (Client client in clients) {
    if (client.account.accountId == accountId) {
      return client;
    }
  }
  return null;
}

void showAccount(List<Client> clients) {
  int id = readNumber('Enter account ID: ').toInt();
  Client? client = findClient(clients, id);

  if (client == null) {
    print('Account not found.');
    return;
  }

  print('Name: ${client.name}');
  print('Address: ${client.address}');
  print('Phone: ${client.phoneNumber}');
  client.account.showDetails();
}

void makeTransaction(List<Client> clients, bool isDeposit) {
  int id = readNumber('Enter account ID: ').toInt();
  Client? client = findClient(clients, id);

  if (client == null) {
    print('Account not found.');
    return;
  }

  double amount = readNumber('Enter amount: ');
  bool completed;

  if (isDeposit) {
    completed = client.account.deposit(amount);
  } else {
    completed = client.account.withdraw(amount);
  }

  if (completed) {
    print('New balance: ${client.account.balance.toStringAsFixed(2)} EGP');
  }
}
