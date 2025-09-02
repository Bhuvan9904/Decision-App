import 'package:decision_app/screens/nav_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import '../providers/theme_provider.dart';
import '../providers/history_provider.dart';
import '../utils/calculator_utils.dart';
import '../utils/decision_utils.dart';
import '../widgets/sip_bar_chart.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final historyProvider = Provider.of<HistoryProvider>(context);
    final isSIP = themeProvider.investmentType == InvestmentType.sip;
    final formatter = NumberFormat.currency(locale: 'en_US', symbol: '\$');
    final screenWidth = MediaQuery.of(context).size.width;

    // Current calculation data
    final amount = themeProvider.amount;
    final years = themeProvider.duration;
    final returnRate = themeProvider.returnRate;
    final loanRate = themeProvider.loanRate;

    // Calculations
    final futureValue = isSIP
        ? InvestmentCalculator.calculateSIP(
            monthlyAmount: amount,
            annualReturnRate: returnRate,
            years: years,
          )
        : InvestmentCalculator.calculateLumpSum(
            principal: amount,
            annualReturnRate: returnRate,
            years: years,
          );

    final investedAmount = isSIP ? amount * 12 * years : amount;
    final decision = getDecision(returnRate, loanRate);
    final explanation = getExplanation(returnRate, loanRate);

    // Visual styling
    IconData decisionIcon;
    Color highlightColor;

    switch (decision) {
      case "Invest":
        decisionIcon = Icons.trending_up;
        highlightColor = Colors.green;
        break;
      case "Repay Loan":
        decisionIcon = Icons.account_balance;
        highlightColor = Colors.red;
        break;
      default:
        decisionIcon = Icons.balance;
        highlightColor = Colors.blue;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(isSIP ? "SIP Results" : "Lump Sum Results"),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          if (historyProvider.history.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_forever),
              onPressed: () => _showClearAllDialog(context),
              tooltip: 'Clear all history',
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Current Result Section
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Chip(
                    label: Text(
                      isSIP ? "SYSTEMATIC INVESTMENT PLAN" : "LUMP SUM INVESTMENT",
                      style: const TextStyle(fontSize: 12),
                    ),
                    backgroundColor: Theme.of(context).colorScheme.secondary.withOpacity(0.2),
                  ),
                  const SizedBox(height: 20),
                  Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border(
                          left: BorderSide(
                            color: highlightColor,
                            width: 6,
                          ),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Icon(decisionIcon, size: 30, color: highlightColor),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Recommended Action",
                                    style: Theme.of(context).textTheme.labelLarge,
                                  ),
                                  Text(
                                    decision,
                                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    "💡 Explanation",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(explanation),
                  const SizedBox(height: 24),
                  Text(
                    "📊 Investment Details",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Table(
                    columnWidths: const {
                      0: FlexColumnWidth(2),
                      1: FlexColumnWidth(3),
                    },
                    children: [
                      TableRow(
                        children: [
                          const Text("Type:"),
                          Text(isSIP ? "Monthly SIP" : "One-time Lump Sum"),
                        ],
                      ),
                      TableRow(
                        children: [
                          Text(isSIP ? "Monthly Amount:" : "Invested Amount:"),
                          Text(formatter.format(amount)),
                        ],
                      ),
                      TableRow(
                        children: [
                          const Text("Duration:"),
                          Text("$years years"),
                        ],
                      ),
                      TableRow(
                        children: [
                          const Text("Expected Return:"),
                          Text("${returnRate.toStringAsFixed(1)}% p.a."),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    "📈 Projection",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    isSIP
                        ? "Investing ${formatter.format(amount)} monthly for $years years:"
                        : "Investing ${formatter.format(amount)} for $years years:",
                  ),
                  const SizedBox(height: 8),
                  Text(
                    formatter.format(futureValue),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 280,
                    child: SIPBarChart(
                      isSIP: isSIP,
                      investedAmount: investedAmount,
                      finalAmount: futureValue,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedButton.icon(
                        icon: const Icon(Icons.arrow_back),
                        label: const Text("Go Home"),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const NavScreen(initialIndex: 0),
                            ),
                          );
                        },
                      ),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.share),
                        label: const Text("Share"),
                        onPressed: () {
                          final shareText = '''
💡 F² Decision: $decision

${isSIP ? 'Monthly Investment' : 'Lump Sum'}: ${formatter.format(amount)}
Duration: $years years
Return Rate: ${returnRate.toStringAsFixed(1)}%

📈 Future Value: ${formatter.format(futureValue)}

$explanation
''';
                          Share.share(shareText);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // History Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Divider(thickness: 1),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 24, top: 16, bottom: 8),
              child: Text(
                "Calculation History",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 600 ? 24 : 16,
              ),
              child: historyProvider.history.isEmpty
                  ? _buildEmptyHistory()
                  : _buildResponsiveGrid(historyProvider, screenWidth),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveGrid(HistoryProvider historyProvider, double screenWidth) {
    final crossAxisCount = screenWidth > 600 ? 2 : 1;
    final childAspectRatio = screenWidth > 600 ? 0.9 : 1.2;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: childAspectRatio,
      ),
      itemCount: historyProvider.history.length,
      itemBuilder: (context, index) {
        final item = historyProvider.history[index];
        return _buildHistoryCard(context, item, index);
      },
    );
  }

  Widget _buildHistoryCard(BuildContext context, HistoryItem item, int index) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final formatter = NumberFormat.currency(locale: 'en_US', symbol: '\$');

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              item.decision == "Invest" 
                  ? Colors.green.shade800.withOpacity(0.2)
                  : Colors.red.shade800.withOpacity(0.2),
              isDark ? Colors.grey.shade900 : Colors.white,
            ],
          ),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Decision Row
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: item.decision == "Invest"
                              ? Colors.green.withOpacity(0.2)
                              : Colors.red.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          item.decision == "Invest"
                              ? Icons.trending_up
                              : Icons.money_off,
                          color: item.decision == "Invest"
                              ? Colors.green
                              : Colors.red,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item.decision,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: item.decision == "Invest"
                                ? Colors.green
                                : Colors.red,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Timestamp
                  Text(
                    DateFormat('MMM dd, hh:mm a').format(item.timestamp),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.textTheme.bodySmall?.color?.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Explanation
                  Expanded(
                    child: SingleChildScrollView(
                      child: Text(
                        item.explanation,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Details Chips
                  SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildDetailChip(
                          icon: Icons.attach_money,
                          label: formatter.format(item.amount),
                          color: Colors.blue,
                        ),
                        const SizedBox(width: 8),
                        _buildDetailChip(
                          icon: Icons.calendar_today,
                          label: '${item.duration}yrs',
                          color: Colors.orange,
                        ),
                        const SizedBox(width: 8),
                        _buildDetailChip(
                          icon: Icons.percent,
                          label: 'Loan ${item.loanRate.toStringAsFixed(1)}%',
                          color: Colors.red,
                        ),
                        const SizedBox(width: 8),
                        _buildDetailChip(
                          icon: Icons.trending_up,
                          label: 'Return ${item.returnRate.toStringAsFixed(1)}%',
                          color: Colors.green,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Delete Button
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.error.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.close,
                    size: 18,
                    color: theme.colorScheme.error,
                  ),
                ),
                onPressed: () => _showDeleteDialog(context, index),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailChip({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Chip(
      labelPadding: const EdgeInsets.symmetric(horizontal: 4),
      backgroundColor: color.withOpacity(0.1),
      label: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: color,
        ),
      ),
      avatar: Icon(
        icon,
        size: 16,
        color: color,
      ),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
    );
  }

  Widget _buildEmptyHistory() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Column(
        children: [
          Icon(
            Icons.history_toggle_off,
            size: 64,
            color: Colors.grey.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            "No calculation history yet",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Your past calculations will appear here",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.withOpacity(0.4),
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete this calculation?"),
        content: const Text("This action cannot be undone"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Provider.of<HistoryProvider>(context, listen: false)
                  .removeItem(index);
              Navigator.pop(context);
            },
            child: const Text(
              "Delete",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void _showClearAllDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Clear all history?"),
        content: const Text("This will remove all your calculation records"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Provider.of<HistoryProvider>(context, listen: false)
                  .clearHistory();
              Navigator.pop(context);
            },
            child: const Text(
              "Clear All",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}