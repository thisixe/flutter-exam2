import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:my_app/core/localization/app_localizations.dart';
import '../../domain/entities/medication.dart';
import '../theme/app_theme.dart';
import '../widgets/warning_card.dart';
import '../blocs/history/history_cubit.dart';
import '../blocs/history/history_state.dart';
import '../../core/router/app_router.dart';

@RoutePage()
class MedicationDetailScreen extends StatelessWidget {
  final int medicationId;

  const MedicationDetailScreen({super.key, required this.medicationId});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return BlocBuilder<HistoryCubit, HistoryState>(
      builder: (context, state) {
        if (state is! HistoryLoaded) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        final medication = state.medications.firstWhere(
          (m) => m.id == medicationId,
          orElse: () => throw Exception('Medication not found'),
        );

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              // Dynamic Header
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                backgroundColor: medication.hasAllergy ? AppTheme.dangerColor : AppTheme.primaryColor,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    padding: const EdgeInsets.only(top: 80),
                    child: Column(
                      children: [
                        Hero(
                          tag: 'med_icon_${medication.name}',
                          child: const Icon(Icons.medication_rounded, size: 48, color: Colors.white),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          medication.name,
                          style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.edit_rounded, color: Colors.white),
                    onPressed: () => context.router.push(MedicationFormRoute(medication: medication)),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline_rounded, color: Colors.white),
                    onPressed: () => _confirmDelete(context, medication),
                  ),
                ],
              ),

              // Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Status & Info
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(t.translate('scanned_on'), style: Theme.of(context).textTheme.labelSmall),
                              Text(
                                DateFormat('MMM d, yyyy • HH:mm').format(medication.scannedDate),
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: medication.hasAllergy 
                                  ? AppTheme.dangerColor.withValues(alpha: 0.1) 
                                  : AppTheme.primaryColor.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: medication.hasAllergy ? AppTheme.dangerColor : AppTheme.primaryColor,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  medication.hasAllergy ? Icons.warning_rounded : Icons.check_circle_rounded,
                                  size: 14,
                                  color: medication.hasAllergy ? AppTheme.dangerColor : AppTheme.primaryColor,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  medication.hasAllergy ? 'At Risk' : 'Safe',
                                  style: TextStyle(
                                    color: medication.hasAllergy ? AppTheme.dangerColor : AppTheme.primaryColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),

                      // Allergy Warning
                      if (medication.hasAllergy) ...[
                        WarningCard(
                          title: t.translate('allergy_alert'),
                          message: medication.allergyReason ?? '',
                          level: WarningLevel.danger,
                        ),
                        const SizedBox(height: 32),
                      ],

                      // Details
                      _buildInfoBlock(context, t.translate('dosage'), medication.dosage, Icons.scale_rounded),
                      const SizedBox(height: 24),
                      _buildInfoBlock(context, t.translate('frequency'), medication.frequency, Icons.access_time_rounded),
                      const SizedBox(height: 24),
                      _buildInfoBlock(context, t.translate('instructions'), medication.instructions, Icons.description_outlined),
                      const SizedBox(height: 32),

                      // AI Analysis Box
                      if (medication.aiAnalysis != null) ...[
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppTheme.primaryColor.withValues(alpha: 0.1)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.psychology_outlined, color: AppTheme.primaryColor),
                                  SizedBox(width: 12),
                                  Text('Gemini AI Analysis', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(medication.aiAnalysis!, style: const TextStyle(height: 1.5)),
                            ],
                          ),
                        ),
                      ],
                      
                      const SizedBox(height: 48),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInfoBlock(BuildContext context, String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: AppTheme.textSecondaryColor),
            const SizedBox(width: 8),
            Text(label, style: Theme.of(context).textTheme.labelLarge!.copyWith(color: AppTheme.textSecondaryColor)),
          ],
        ),
        const SizedBox(height: 8),
        Text(value, style: Theme.of(context).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.w500, height: 1.5)),
      ],
    );
  }

  void _confirmDelete(BuildContext context, Medication med) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Delete ${med.name}?'),
        content: const Text('This will remove the medication from your history permanentely.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              context.read<HistoryCubit>().deleteMedication(med.id!);
              context.router.back();
              Navigator.pop(dialogContext);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
