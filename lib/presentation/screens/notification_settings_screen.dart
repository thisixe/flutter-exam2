import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/core/localization/app_localizations.dart';
import '../blocs/settings/settings_cubit.dart';
import '../theme/app_theme.dart';

@RoutePage()
class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(t.translate('notifications')),
      ),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              _buildToggleItem(
                title: t.translate('medication_reminders'),
                description: t.translate('medication_reminders_desc'),
                value: state.medicationReminders,
                onChanged: (val) => context.read<SettingsCubit>().toggleMedicationReminders(val),
              ),
              const Divider(height: 32),
              _buildToggleItem(
                title: t.translate('app_updates'),
                description: t.translate('app_updates_desc'),
                value: state.appUpdates,
                onChanged: (val) => context.read<SettingsCubit>().toggleAppUpdates(val),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildToggleItem({
    required String title,
    required String description,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(description, style: TextStyle(color: AppTheme.textSecondaryColor)),
      value: value,
      onChanged: onChanged,
      activeThumbColor: AppTheme.primaryColor,
    );
  }
}
