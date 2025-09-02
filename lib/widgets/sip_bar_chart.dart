import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SIPBarChart extends StatelessWidget {
  final bool isSIP;
  final double investedAmount;
  final double finalAmount;
  final Color? investedColor;
  final Color? projectedColor;

  const SIPBarChart({
    super.key,
    required this.isSIP,
    required this.investedAmount,
    required this.finalAmount,
    this.investedColor,
    this.projectedColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenHeight = MediaQuery.of(context).size.height;
    final formatter = NumberFormat.compactCurrency(
      symbol: '\$',
      decimalDigits: 1,
    );

    // Dynamic sizing
    final double maxBarHeight = screenHeight * 0.22;
    final double maxValue = max(finalAmount, investedAmount);
    final investedBarHeight = (investedAmount / maxValue) * maxBarHeight;
    final finalBarHeight = (finalAmount / maxValue) * maxBarHeight;

    // Dynamic colors
    final defaultInvestedColor = theme.colorScheme.secondary;
    final defaultProjectedColor = theme.colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _buildBar(
              context: context,
              label: isSIP ? "Total Invested" : "Principal",
              height: investedBarHeight,
              value: investedAmount,
              color: investedColor ?? defaultInvestedColor,
              formatter: formatter,
            ),
            _buildBar(
              context: context,
              label: "Projected Value",
              height: finalBarHeight,
              value: finalAmount,
              color: projectedColor ?? defaultProjectedColor,
              formatter: formatter,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          isSIP
              ? "Monthly investments vs projected growth"
              : "Initial investment vs projected growth",
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.7),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildBar({
    required BuildContext context,
    required String label,
    required double height,
    required double value,
    required Color color,
    required NumberFormat formatter,
  }) {
    final theme = Theme.of(context);
    final formattedValue = formatter.format(value);

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          formattedValue,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: 48,
          height: height.clamp(12, double.infinity), // Minimum height of 12
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.8),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}