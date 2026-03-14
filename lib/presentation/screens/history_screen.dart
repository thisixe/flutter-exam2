import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/core/localization/app_localizations.dart';
import '../theme/app_theme.dart';
import '../widgets/medication_card.dart';
import '../blocs/history/history_cubit.dart';
import '../blocs/history/history_state.dart';
import '../../core/router/app_router.dart';

@RoutePage()
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HistoryCubit>().loadMedications();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(t.translate('scanned_medications')),
      ),
      body: Column(
        children: [
          // Filter Chips
          BlocBuilder<HistoryCubit, HistoryState>(
            builder: (context, state) {
              final activeFilter = (state is HistoryLoaded) ? state.filterType : 'all';
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      _FilterChip(
                        label: t.translate('all'),
                        isSelected: activeFilter == 'all',
                        onSelected: () => context.read<HistoryCubit>().filterMedications('all'),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: t.translate('with_allergies'),
                        isSelected: activeFilter == 'allergy',
                        onSelected: () => context.read<HistoryCubit>().filterMedications('allergy'),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: t.translate('safe'),
                        isSelected: activeFilter == 'safe',
                        onSelected: () => context.read<HistoryCubit>().filterMedications('safe'),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          // List
          Expanded(
            child: BlocBuilder<HistoryCubit, HistoryState>(
              builder: (context, state) {
                if (state is HistoryLoading) {
                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: 5,
                    itemBuilder: (context, index) => const _ShimmerMedicationCard(),
                  );
                }

                if (state is HistoryEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.medication_rounded,
                          size: 64,
                          color: AppTheme.textSecondaryColor.withValues(alpha: 0.3),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          t.translate('no_history'),
                          style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                color: AppTheme.textSecondaryColor,
                              ),
                        ),
                      ],
                    ),
                  );
                }

                if (state is HistoryLoaded) {
                  final medications = state.filtered;

                  if (medications.isEmpty) {
                    return Center(child: Text(t.translate('no_results_found')));
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: medications.length,
                    itemBuilder: (context, index) {
                      final med = medications[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: MedicationCard(
                          medicationName: med.name,
                          dosage: med.dosage,
                          frequency: med.frequency,
                          scannedDate: med.scannedDate,
                          hasAllergy: med.hasAllergy,
                          onTap: () => context.router.push(MedicationDetailRoute(medicationId: med.id!)),
                          onDelete: () => _confirmDelete(context, med.id!, med.name),
                        ),
                      );
                    },
                  );
                }

                if (state is HistoryError) {
                  return Center(child: Text(state.message));
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, int id, String name) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Delete $name?'),
        content: const Text('This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<HistoryCubit>().deleteMedication(id);
              Navigator.pop(dialogContext);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onSelected;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onSelected(),
      selectedColor: AppTheme.primaryColor.withValues(alpha: 0.2),
      labelStyle: TextStyle(
        color: isSelected ? AppTheme.primaryColor : AppTheme.textSecondaryColor,
        fontWeight: isSelected ? FontWeight.w700 : FontWeight.normal,
      ),
    );
  }
}

class _ShimmerMedicationCard extends StatelessWidget {
  const _ShimmerMedicationCard();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Container(
          height: 90,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
