// history_provider.dart
import 'package:decision_app/providers/theme_provider.dart';
import 'package:flutter/material.dart';

class HistoryItem {
  final double loanRate;
  final double returnRate;
  final double amount; // Changed from 'surplus' to more generic 'amount'
  final int duration; // Changed from 'sipYears' to generic 'duration'
  final InvestmentType investmentType; // Add this
  final DateTime timestamp;
  final String decision; // Add this to store Invest/Repay decision
  final String explanation; // Add this to store the reasoning

  HistoryItem({
    required this.loanRate,
    required this.returnRate,
    required this.amount,
    required this.duration,
    required this.investmentType,
    required this.decision,
    required this.explanation,
  }) : timestamp = DateTime.now();
}

class HistoryProvider with ChangeNotifier {
  final List<HistoryItem> _history = [];

  List<HistoryItem> get history => _history;

  void addItem(HistoryItem item) {
    _history.insert(0, item); // Add new items at beginning
    notifyListeners();
  }

  void clearHistory() {
    _history.clear();
    notifyListeners();
  }
  void removeItem(int index) {
  if (index >= 0 && index < _history.length) {
    _history.removeAt(index);
    notifyListeners();
  }
}
}