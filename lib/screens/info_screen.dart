import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Keep provider if you use it for theme
import '../providers/theme_provider.dart'; // Keep provider if you use it for theme

class InfoScreen extends StatelessWidget {
  // The constructor is now simple and requires no arguments.
  // This will fix the error in your NavScreen file.
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text('What is F² Rule?'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: ListView(
          children: [
            // Your informational content remains the same.
            Text(
              "📘 F² Rule = Finance × Focus",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
            const SizedBox(height: 12),
            Text(
              "This rule helps you decide whether to INVEST your extra money or use it to REPAY your loans.",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: isDark ? Colors.grey[300] : Colors.grey[800],
                  ),
            ),
            const SizedBox(height: 28),
            Text(
              "🔍 Concepts",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 12),
            _buildCard(
              context,
              title: "📈 Invest",
              content:
                  "If your expected return on investment is higher than your loan interest rate, it's financially smarter to invest and grow your money.",
              color: Colors.teal.shade100,
            ),
            const SizedBox(height: 16),
            _buildCard(
              context,
              title: "🏦 Repay Loan",
              content:
                  "If your loan interest rate is higher than your investment return, it's better to repay your loan to reduce financial burden.",
              color: Colors.orangeAccent.shade100,
            ),
            const SizedBox(height: 16),
            _buildCard(
              context,
              title: "⚖️ Equal Rates?",
              content:
                  "If both rates are the same, choose based on your comfort, risk appetite, and liquidity.",
              color: Colors.grey.shade300,
            ),
            const SizedBox(height: 16),
            _buildCard(
              context,
              title: "📚 What is SIP?",
              content:
                  "A Systematic Investment Plan (SIP) is a disciplined way to invest small amounts regularly in mutual funds. It leverages compounding and rupee-cost averaging to grow wealth.",
              color: Colors.cyan.shade100,
            ),
            const SizedBox(height: 32),
            Divider(thickness: 1, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              "🧠 About This App",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              "The F² Decision App helps you make smarter financial decisions by comparing your investment return vs loan interest. It gives clear advice, projections, and visual support.",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            // The custom ElevatedButton for "Back" has been removed, as it's no longer needed.
            // Navigation is handled by the main BottomNavigationBar.
          ],
        ),
      ),
    );
  }

  // Your helper method for building cards remains unchanged.
  Widget _buildCard(
    BuildContext context, {
    required String title,
    required String content,
    required Color color,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? color.withOpacity(0.2) : color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: color.withOpacity(0.4),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(content, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}