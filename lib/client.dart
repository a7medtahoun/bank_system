import 'bank_account.dart';

class Client {
  String name;
  String address;
  String phoneNumber;
  BankAccount account;

  Client(this.name, this.address, this.phoneNumber, this.account);
}
