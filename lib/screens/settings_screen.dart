import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Constants for app information
  static const String appVersion = "1.0.0";
  static const String appName = "F² Decision App";
  static const String supportEmail = "chbhuvi111@gmail.com";

  Future<void> _sendFeedbackEmail() async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: supportEmail,
      queryParameters: {
        'subject': 'Feedback for $appName v$appVersion',
        'body': '\n\n(Please write your feedback above this line)\n\n---\n'
                'App Details:\nVersion: $appVersion\n',
      },
    );

    try {
      if (await canLaunchUrl(emailLaunchUri)) {
        await launchUrl(emailLaunchUri);
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Couldn't find an email app")),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to launch email")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Appearance Settings
            _buildSettingCard(
              context,
              icon: Icons.color_lens_outlined,
              title: "Appearance",
              children: [
                _buildSettingItem(
                  context,
                  leading: Icons.dark_mode_outlined,
                  title: "Dark Mode",
                  trailing: Switch(
                    value: isDark,
                    onChanged: themeProvider.toggleTheme,
                    activeColor: theme.colorScheme.secondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Default Settings
            _buildSettingCard(
              context,
              icon: Icons.settings_outlined,
              title: "Defaults",
              children: [
                _buildSettingItem(
                  context,
                  leading: Icons.calendar_today_outlined,
                  title: "SIP Duration",
                  trailing: DropdownButton<int>(
                    value: themeProvider.sipDuration,
                    underline: const SizedBox(),
                    items: themeProvider.availableDurations.map((years) {
                      return DropdownMenuItem(
                        value: years,
                        child: Text("$years years"),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        themeProvider.setSipDuration(value);
                      }
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // About & Support
            _buildSettingCard(
              context,
              icon: Icons.info_outline,
              title: "About & Support",
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    "Helps you decide whether to invest surplus funds or "
                    "repay loans using the F² Rule by comparing returns.",
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem(
    BuildContext context, {
    required IconData leading,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(leading, size: 22),
      title: Text(title),
      trailing: trailing,
      onTap: onTap,
      visualDensity: VisualDensity.compact,
      minLeadingWidth: 24,
    );
  }
}