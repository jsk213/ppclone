import 'package:flutter/material.dart';

enum TransactionType { send, receive, recharge }

class TransactionModel {
  final String title;
  final String subtitle;
  final double amount;
  final TransactionType type;
  final IconData icon;

  TransactionModel({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.type,
    required this.icon,
  });
}

class TransactionProvider extends ChangeNotifier {
  final List<TransactionModel> _transactions = [];

  List<TransactionModel> get transactions => _transactions.reversed.toList();

  void addTransaction(TransactionModel tx) {
    _transactions.add(tx);
    notifyListeners();
  }

  void clear() {
    _transactions.clear();
    notifyListeners();
  }
}
