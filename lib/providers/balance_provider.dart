import 'package:flutter/material.dart';

class BalanceProvider extends ChangeNotifier {
  double _balance = 150.00; // Solde initial simulé

  double get balance => _balance;

  void increaseBalance(double amount) {
    _balance += amount;
    notifyListeners();
  }

  void decreaseBalance(double amount) {
    _balance -= amount;
    notifyListeners();
  }
}
