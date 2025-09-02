import 'dart:math';

class InvestmentCalculator {
  /// Calculates SIP (Systematic Investment Plan) future value
  /// [monthlyAmount] - Monthly investment amount (must be positive)
  /// [annualReturnRate] - Expected annual return rate (0-100)
  /// [years] - Investment duration in years (minimum 1 year)
  static double calculateSIP({
    required double monthlyAmount,
    required double annualReturnRate,
    required int years,
  }) {
    // Input validation
    assert(monthlyAmount > 0, 'Monthly amount must be positive');
    assert(years >= 1, 'Minimum investment duration is 1 year');
    assert(annualReturnRate >= 0, 'Return rate cannot be negative');

    // Handle zero return rate
    if (annualReturnRate == 0) {
      return monthlyAmount * years * 12;
    }

    final monthlyRate = annualReturnRate / 12 / 100;
    final totalMonths = years * 12;

    // Compound SIP formula:
    // FV = P × [ (1 + r)ⁿ - 1 ] × (1 + r) / r
    return monthlyAmount * 
           ((pow(1 + monthlyRate, totalMonths) - 1) * 
           (1 + monthlyRate)) / 
           monthlyRate;
  }

  /// Calculates Lump Sum investment future value
  /// [principal] - Initial investment amount (must be positive)
  /// [annualReturnRate] - Expected annual return rate (0-100)
  /// [years] - Investment duration in years (minimum 1 year)
  static double calculateLumpSum({
    required double principal,
    required double annualReturnRate,
    required int years,
  }) {
    // Input validation
    assert(principal > 0, 'Principal amount must be positive');
    assert(years >= 1, 'Minimum investment duration is 1 year');
    assert(annualReturnRate >= 0, 'Return rate cannot be negative');

    // Handle zero return rate
    if (annualReturnRate == 0) {
      return principal;
    }

    final decimalRate = annualReturnRate / 100;

    // Compound interest formula:
    // FV = P × (1 + r)ⁿ
    return principal * pow(1 + decimalRate, years);
  }

  /// Calculates inflation-adjusted (real) returns
  static double calculateRealReturn(
    double nominalReturn, 
    double inflationRate
  ) {
    return (((1 + nominalReturn/100) / 
            (1 + inflationRate/100)) - 1) * 100;
  }
}