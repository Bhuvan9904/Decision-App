import 'package:flutter/material.dart';

enum InvestmentType { sip, lumpSum }

class ThemeProvider extends ChangeNotifier {
  // --- Theme Settings ---
  bool _isDarkMode = false;

  // --- Investment Settings ---
  InvestmentType _investmentType = InvestmentType.sip;
  int _duration = 5; // Default value
  final List<int> _availableDurations = [3, 5, 7, 8, 10];
  
  // --- Financial Data ---
  double _loanRate = 10.5;    // Default loan interest rate (%)
  double _returnRate = 14.0;  // Default expected return (%)
  double _amount = 5000.0;    // For SIP: monthly amount, for Lump Sum: one-time amount

  // --- Getters ---
  bool get isDarkMode => _isDarkMode;
  int get duration => _duration;
  List<int> get availableDurations => _availableDurations;
  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;
  
  // Financial getters
  double get loanRate => _loanRate;
  double get returnRate => _returnRate;
  double get amount => _amount;
  InvestmentType get investmentType => _investmentType;

  // --- Setters ---
  void toggleTheme(bool isOn) {
    _isDarkMode = isOn;
    notifyListeners();
  }

  void setInvestmentType(InvestmentType type) {
    _investmentType = type;
    notifyListeners();
  }

  void setDuration(int years) {
    _duration = years.clamp(
      _availableDurations.first, 
      _availableDurations.last
    );
    notifyListeners();
  }

  /// Updates all financial parameters
  void updateFinancials({
    required double newLoanRate,
    required double newReturnRate,
    required double newAmount,
    required int newDuration,
  }) {
    _loanRate = newLoanRate;
    _returnRate = newReturnRate;
    _amount = newAmount;
    _duration = newDuration;
    notifyListeners();
  }

  // Helper method to get appropriate amount label
  String get amountLabel => _investmentType == InvestmentType.sip
      ? 'Monthly Investment Amount'
      : 'Lump Sum Amount';

  // For backward compatibility (if any widgets still use surplus)
  double get surplus => _amount;
  int get sipDuration => _duration;

  void setSipDuration(int years) => setDuration(years);
}