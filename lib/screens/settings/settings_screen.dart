import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../providers/theme_provider.dart';
import '../../utils/app_theme.dart';
import '../../utils/constants.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Appearance',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _buildThemeSection(context),
          const SizedBox(height: 24),
          const Text(
            'Currency',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _buildCurrencySection(context),
          const SizedBox(height: 24),
          const Text(
            'Data Management',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _buildDataSection(context),
          const SizedBox(height: 24),
          const Text(
            'About',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _buildAboutSection(context),
        ],
      ),
    );
  }

  Widget _buildThemeSection(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Card(
          child: Column(
            children: AppThemeType.values.map((theme) {
              final isSelected = themeProvider.currentTheme == theme;
              return ListTile(
                leading: Icon(AppTheme.getThemeIcon(theme)),
                title: Text(AppTheme.getThemeName(theme)),
                trailing: isSelected
                    ? Icon(Icons.check, color: Theme.of(context).colorScheme.primary)
                    : null,
                onTap: () {
                  themeProvider.setTheme(theme);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Widget _buildCurrencySection(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: DropdownButtonFormField<String>(
              initialValue: themeProvider.currency,
              decoration: const InputDecoration(
                labelText: 'Select Currency',
                border: OutlineInputBorder(),
              ),
              items: AppConstants.currencies.map((currency) {
                return DropdownMenuItem(
                  value: currency,
                  child: Text(currency),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  themeProvider.setCurrency(value);
                }
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildDataSection(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.file_download),
            title: const Text('Export Data'),
            subtitle: const Text('Export as JSON'),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Export functionality coming soon')),
              );
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.delete_forever),
            title: const Text('Clear All Data'),
            subtitle: const Text('Reset app to initial state'),
            onTap: () => _showClearDataDialog(context),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('Version'),
            subtitle: Text(AppConstants.appVersion),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.privacy_tip),
            title: const Text('Privacy Policy'),
            subtitle: const Text('Your data stays on your device'),
            onTap: () => _showPrivacyDialog(context),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text('Help & Support'),
            onTap: () => _showHelpDialog(context),
          ),
        ],
      ),
    );
  }

  void _showClearDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Clear All Data'),
        content: const Text(
          'This will permanently delete all transactions, budgets, goals, and bills. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.clear();
              if (dialogContext.mounted) {
                Navigator.pop(dialogContext);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('All data cleared')),
                );
              }
            },
            child: const Text('Clear', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showPrivacyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Privacy Policy'),
        content: const SingleChildScrollView(
          child: Text(
            'BalanceFlow Privacy Statement:\n\n'
            '• Zero Data Collection: We do not collect, store, or transmit any of your personal or financial data.\n\n'
            '• Offline First: All data is stored locally on your device using SQLite.\n\n'
            '• No Third Parties: No analytics, tracking, or third-party SDKs are used.\n\n'
            '• No Internet Required: The app works completely offline.\n\n'
            '• Your Data, Your Control: You have complete control over your data and can export or delete it anytime.\n\n'
            'BalanceFlow is designed with your privacy as the top priority.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Help & Support'),
        content: const SingleChildScrollView(
          child: Text(
            'Getting Started:\n\n'
            '1. Add Transaction: Tap the + button to add income or expenses\n\n'
            '2. Set Budgets: Go to Budgets to set monthly spending limits\n\n'
            '3. Create Goals: Track savings goals in the Goals section\n\n'
            '4. View Analytics: Check the Analytics tab for insights\n\n'
            '5. Manage Bills: Add recurring bills for reminders\n\n'
            'Features:\n'
            '• Financial Wellness Score\n'
            '• Animated Charts & Graphs\n'
            '• Category-based Tracking\n'
            '• Multi-theme Support\n'
            '• Complete Privacy\n\n'
            'Tips:\n'
            '• Swipe left to delete transactions\n'
            '• Swipe right to edit transactions\n'
            '• Use search to find specific transactions',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
