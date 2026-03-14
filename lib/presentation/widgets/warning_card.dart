import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum WarningLevel { info, warning, danger }

class WarningCard extends StatelessWidget {
  final String title;
  final String message;
  final WarningLevel level;

  const WarningCard({
    super.key,
    required this.title,
    required this.message,
    this.level = WarningLevel.warning,
  });

  @override
  Widget build(BuildContext context) {
    Color color;
    IconData icon;

    switch (level) {
      case WarningLevel.info:
        color = Colors.blue;
        icon = Icons.info_outline_rounded;
        break;
      case WarningLevel.warning:
        color = AppTheme.warningColor;
        icon = Icons.warning_amber_rounded;
        break;
      case WarningLevel.danger:
        color = AppTheme.dangerColor;
        icon = Icons.error_outline_rounded;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.05),
            blurRadius: 15,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                        color: color,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  message,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        height: 1.5,
                        color: AppTheme.textPrimaryColor.withValues(alpha: 0.9),
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
