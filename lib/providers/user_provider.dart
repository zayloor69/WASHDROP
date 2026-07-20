import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class UserProvider with ChangeNotifier {
  String _fullName = 'Fawwaz Murfid';
  String _username = 'fawwaz';
  String _phoneNumber = '';
  String _password = '';
  String _savedAddress = '';
  
  double _balance = 0.0;
  final List<TransactionModel> _transactions = [];

  String get fullName => _fullName;
  String get username => _username;
  String get phoneNumber => _phoneNumber;
  String get password => _password;
  String get savedAddress => _savedAddress;
  double get balance => _balance;
  List<TransactionModel> get transactions => [..._transactions];

  void setUserData({
    required String fullName,
    required String username,
    required String phoneNumber,
    required String password,
  }) {
    _fullName = fullName;
    _username = username;
    _phoneNumber = phoneNumber;
    _password = password;
    notifyListeners();
  }

  void setAddress(String address) {
    _savedAddress = address;
    notifyListeners();
  }

  void updatePassword(String newPassword) {
    _password = newPassword;
    notifyListeners();
  }

  void updatePersonalInfo(String fullName, String username, String phone) {
    _fullName = fullName;
    _username = username;
    _phoneNumber = phone;
    notifyListeners();
  }

  void topUp(double amount) {
    _balance += amount;
    _transactions.insert(
      0,
      TransactionModel(
        id: 'TOP-${DateTime.now().millisecondsSinceEpoch}',
        title: 'Top Up Wallet',
        date: DateTime.now(),
        amount: amount,
        type: TransactionType.topup,
      ),
    );
    notifyListeners();
  }

  bool payWithWallet(double amount, String orderId) {
    if (_balance >= amount) {
      _balance -= amount;
      _transactions.insert(
        0,
        TransactionModel(
          id: 'PAY-${DateTime.now().millisecondsSinceEpoch}',
          title: 'Order $orderId',
          date: DateTime.now(),
          amount: amount,
          type: TransactionType.payment,
        ),
      );
      notifyListeners();
      return true;
    }
    return false;
  }
}
