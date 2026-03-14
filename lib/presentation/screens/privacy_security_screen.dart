import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:my_app/core/localization/app_localizations.dart';
import '../theme/app_theme.dart';

@RoutePage()
class PrivacySecurityScreen extends StatelessWidget {
  const PrivacySecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(t.translate('privacy_security')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildActionItem(
            icon: Icons.lock_outline_rounded,
            title: t.translate('change_password'),
            onTap: () {
              // Implementation for future
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Feature coming soon')),
              );
            },
          ),
          const Divider(height: 32),
          _buildActionItem(
            icon: Icons.delete_forever_rounded,
            title: t.translate('clear_data'),
            color: AppTheme.dangerColor,
            onTap: () => _showClearDataDialog(context, t),
          ),
          const Divider(height: 32),
          _buildActionItem(
            icon: Icons.description_rounded,
            title: t.translate('privacy_policy'),
            onTap: () {},
          ),
          _buildActionItem(
            icon: Icons.gavel_rounded,
            title: t.translate('terms_of_service'),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildActionItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? color,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (color ?? AppTheme.textPrimaryColor).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 20, color: color ?? AppTheme.textPrimaryColor),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w500, color: color)),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    );
  }

  void _showClearDataDialog(BuildContext context, AppLocalizations t) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t.translate('clear_data')),
        content: Text(t.translate('clear_data_warning')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // Implementation for clearing data
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: AppTheme.dangerColor),
            child: Text(t.translate('clear_data')),
          ),
        ],
      ),
    );
  }
}
