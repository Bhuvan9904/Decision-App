import 'package:decision_app/providers/history_provider.dart';
import 'package:decision_app/utils/decision_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:decision_app/providers/theme_provider.dart';
import 'nav_screen.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController loanRateController = TextEditingController();
  final TextEditingController returnRateController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController durationController = TextEditingController();

  @override
  void dispose() {
    loanRateController.dispose();
    returnRateController.dispose();
    amountController.dispose();
    durationController.dispose();
    super.dispose();
  }

void _calculateAndNavigate() {
  if (_formKey.currentState!.validate()) {
    // Parse input values
    final returnRate = double.parse(returnRateController.text);
    final loanRate = double.parse(loanRateController.text);
    final amount = double.parse(amountController.text);
    final duration = int.parse(durationController.text);
    
    // Get providers
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final historyProvider = Provider.of<HistoryProvider>(context, listen: false);

    // Update theme provider with new values
    themeProvider.updateFinancials(
      newLoanRate: loanRate,
      newReturnRate: returnRate,
      newAmount: amount,
      newDuration: duration,
    );

    // Calculate decision using shared utils
    final decision = getDecision(returnRate, loanRate);
    final explanation = getExplanation(returnRate, loanRate);

    // Add to history
    historyProvider.addItem(
      HistoryItem(
        loanRate: loanRate,
        returnRate: returnRate,
        amount: amount,
        duration: duration,
        investmentType: themeProvider.investmentType,
        decision: decision,
        explanation: explanation,
      ),
    );

    // Navigate to results
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const NavScreen(initialIndex: 1),
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final themeProvider = Provider.of<ThemeProvider>(context);
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Enter Your Inputs"),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Investment Type Dropdown
              _buildDropdownField(
                value: themeProvider.investmentType.toString().split('.').last,
                items: ['sip', 'lumpSum'],
                label: 'Investment Type',
                icon: Icons.money,
                onChanged: (value) {
                  Provider.of<ThemeProvider>(context, listen: false)
                      .setInvestmentType(
                        value == 'sip' 
                            ? InvestmentType.sip 
                            : InvestmentType.lumpSum,
                      );
                },
              ),

              const SizedBox(height: 20),

              // Amount Field (Label changes based on investment type)
              _buildInputField(
                controller: amountController,
                label: themeProvider.investmentType == InvestmentType.sip
                    ? 'Monthly Investment Amount (\$)'
                    : 'Lump Sum Amount (\$)',
                icon: Icons.attach_money,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Required';
                  final numValue = double.tryParse(value);
                  if (numValue == null || numValue <= 0) {
                    return 'Enter valid amount';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Duration Field
              _buildInputField(
                controller: durationController,
                label: 'Investment Duration (years)',
                icon: Icons.calendar_today,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Required';
                  final intValue = int.tryParse(value);
                  if (intValue == null || intValue <= 0) {
                    return 'Enter valid years';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Loan Rate Field
              _buildInputField(
                controller: loanRateController,
                label: 'Loan Interest Rate (%)',
                icon: Icons.percent,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Required';
                  final numValue = double.tryParse(value);
                  if (numValue == null || numValue < 0) {
                    return 'Enter valid rate';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Expected Return Field
              _buildInputField(
                controller: returnRateController,
                label: 'Expected Investment Return (%)',
                icon: Icons.trending_up,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Required';
                  final numValue = double.tryParse(value);
                  if (numValue == null || numValue < 0) {
                    return 'Enter valid rate';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 32),

              // Calculate Button
              Center(
                child: SizedBox(
                  width: 300,
                  child: ElevatedButton(
                    onPressed: _calculateAndNavigate,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.colorScheme.secondary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 16),
                      textStyle: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w600),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.calculate),
                        SizedBox(width: 8),
                        Center(child: Text("Calculate My Decision")),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(14),
        color: isDark ? Colors.grey[900] : Colors.white,
        child: TextFormField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: TextStyle(fontSize: screenWidth < 360 ? 13 : 15),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: theme.colorScheme.secondary),
            labelText: label,
            labelStyle: TextStyle(
              fontSize: screenWidth < 360 ? 13 : 15,
              overflow: TextOverflow.visible,
            ),
            floatingLabelBehavior: FloatingLabelBehavior.auto,
            filled: true,
            isDense: true,
            fillColor: isDark ? Colors.grey[900] : Colors.grey[50],
            contentPadding: const EdgeInsets.symmetric(
              vertical: 18,
              horizontal: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
          validator: validator,
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required String value,
    required List<String> items,
    required String label,
    required IconData icon,
    required Function(String?) onChanged,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(14),
        color: isDark ? Colors.grey[900] : Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: DropdownButtonFormField<String>(
            value: value,
            items: items.map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(
                  value == 'sip' ? 'SIP (Monthly)' : 'Lump Sum (One-time)',
                  style: TextStyle(
                    fontSize: 14,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              );
            }).toList(),
            onChanged: onChanged,
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: theme.colorScheme.secondary),
              labelText: label,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 16),
            ),
            icon: Icon(Icons.arrow_drop_down,
                color: theme.colorScheme.secondary),
            dropdownColor: isDark ? Colors.grey[800] : Colors.white,
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black87,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}