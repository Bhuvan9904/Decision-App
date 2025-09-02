// utils/decision_utils.dart
import 'package:intl/intl.dart';

String getDecision(double returnRate, double loanRate) {
  if (returnRate > loanRate) return "Invest";
  if (loanRate > returnRate) return "Repay Loan";
  return "Either is Fine";
}

String getExplanation(double returnRate, double loanRate) {
  if (returnRate > loanRate) {
    return "📈 Investing gives a higher return (${returnRate.toStringAsFixed(1)}%) "
        "compared to your loan interest (${loanRate.toStringAsFixed(1)}%).\n"
        "You're better off investing and growing your surplus.";
  } else if (loanRate > returnRate) {
    return "🏦 Your loan interest rate (${loanRate.toStringAsFixed(1)}%) is higher "
        "than the expected return (${returnRate.toStringAsFixed(1)}%).\n"
        "Use your surplus to repay the loan and save on interest.";
  } else {
    return "⚖️ Both your loan rate and investment return are equal (${loanRate.toStringAsFixed(1)}%).\n"
        "You can choose either based on your financial comfort.";
  }
}