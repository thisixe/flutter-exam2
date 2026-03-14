import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/core/localization/app_localizations.dart';
import '../../domain/entities/medication.dart';
import '../theme/app_theme.dart';
import '../widgets/warning_card.dart';
import '../blocs/scanner/scanner_cubit.dart';
import '../blocs/scanner/scanner_state.dart';
import '../blocs/history/history_cubit.dart';
import '../../core/router/app_router.dart';

@RoutePage()
class ResultsScreen extends StatelessWidget {
  final Medication medication;

  const ResultsScreen({super.key, required this.medication});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(t.translate('scan_results')),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () {
            context.read<ScannerCubit>().reset();
            context.router.maybePop();
          },
        ),
      ),
      body: BlocConsumer<ScannerCubit, ScannerState>(
        listener: (context, state) {
          if (state is ScannerSaved) {
            context.read<HistoryCubit>().loadMedications();
            context.router.back(); // Go back to Home
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with Hero animation
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: medication.hasAllergy
                        ? AppTheme.dangerColor.withValues(alpha: 0.1)
                        : AppTheme.primaryColor.withValues(alpha: 0.1),
                  ),
                  child: Column(
                    children: [
                      Hero(
                        tag: 'med_icon_${medication.name}',
                        child: Icon(
                          Icons.medication_rounded,
                          size: 64,
                          color: medication.hasAllergy
                              ? AppTheme.dangerColor
                              : AppTheme.primaryColor,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        medication.name,
                        style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                              fontWeight: FontWeight.w700,
                              color: medication.hasAllergy
                                  ? AppTheme.dangerColor
                                  : AppTheme.primaryColor,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${medication.dosage} • ${medication.frequency}',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Allergy Warning
                      if (medication.hasAllergy) ...[
                        WarningCard(
                          title: t.translate('allergy_alert'),
                          message: medication.allergyReason ??
                              t.translate('allergy_detected'),
                          level: WarningLevel.danger,
                        ),
                        const SizedBox(height: 24),
                      ],

                      // Instructions
                      _buildSection(
                        context,
                        t.translate('instructions'),
                        medication.instructions,
                        Icons.info_outline_rounded,
                      ),
                      const SizedBox(height: 24),

                      // Warnings
                      if (medication.warnings.isNotEmpty) ...[
                        Text(
                          t.translate('warnings'),
                          style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const SizedBox(height: 12),
                        ...medication.warnings.map((w) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(Icons.warning_amber_rounded,
                                      size: 18, color: AppTheme.warningColor),
                                  const SizedBox(width: 12),
                                  Expanded(child: Text(w)),
                                ],
                              ),
                            )),
                        const SizedBox(height: 24),
                      ],

                      // AI Summary
                      if (medication.aiAnalysis != null) ...[
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.psychology_outlined,
                                      size: 20, color: Colors.blue),
                                  const SizedBox(width: 8),
                                  Text(
                                    'AI Analysis Summary',
                                    style: Theme.of(context).textTheme.titleSmall!.copyWith(
                                          fontWeight: FontWeight.w700,
                                          color: Colors.blue,
                                        ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                medication.aiAnalysis!,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),
                      ],

                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => context.router.back(),
                              child: Text(t.translate('discard')),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () =>
                                  context.read<ScannerCubit>().saveMedication(),
                              child: Text(t.translate('save')),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: TextButton(
                          onPressed: () => context.router.push(
                              MedicationFormRoute(medication: medication)),
                          child: Text(t.translate('edit_details')),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSection(
      BuildContext context, String title, String content, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: AppTheme.primaryColor),
            const SizedBox(width: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          content,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(height: 1.5),
        ),
      ],
    );
  }
}
