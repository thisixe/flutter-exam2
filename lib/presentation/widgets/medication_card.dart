import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';

class MedicationCard extends StatelessWidget {
  final String medicationName;
  final String dosage;
  final String frequency;
  final DateTime scannedDate;
  final bool hasAllergy;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const MedicationCard({
    super.key,
    required this.medicationName,
    required this.dosage,
    required this.frequency,
    required this.scannedDate,
    required this.hasAllergy,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: hasAllergy ? AppTheme.dangerColor.withValues(alpha: 0.5) : AppTheme.borderColor,
          width: hasAllergy ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Medication Icon with Hero
                Hero(
                  tag: 'med_icon_$medicationName',
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: hasAllergy 
                          ? AppTheme.dangerColor.withValues(alpha: 0.1) 
                          : AppTheme.primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.medication_rounded,
                      color: hasAllergy ? AppTheme.dangerColor : AppTheme.primaryColor,
                      size: 28,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                
                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        medicationName,
                        style: Theme.of(context).textTheme.titleMedium!.copyWith(
                              fontWeight: FontWeight.w700,
                              color: hasAllergy ? AppTheme.dangerColor : AppTheme.textPrimaryColor,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$dosage • $frequency',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.calendar_today_rounded, size: 12, color: AppTheme.textSecondaryColor),
                          const SizedBox(width: 4),
                          Text(
                            DateFormat('MMM d, yyyy').format(scannedDate),
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Trailing actions
                Column(
                  children: [
                    if (hasAllergy)
                      const Tooltip(
                        message: 'Potential Allergy Risk',
                        child: Icon(Icons.warning_rounded, color: AppTheme.dangerColor, size: 20),
                      ),
                    IconButton(
                      onPressed: onDelete,
                      icon: Icon(Icons.delete_outline_rounded, size: 20, color: AppTheme.textSecondaryColor),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
