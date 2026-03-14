import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/core/localization/app_localizations.dart';
import '../theme/app_theme.dart';
import '../blocs/history/history_cubit.dart';
import '../blocs/history/history_state.dart';
import '../../core/router/app_router.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HistoryCubit>().loadMedications();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t.translate('welcome_back'),
                          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                                color: AppTheme.textSecondaryColor,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          t.translate('medication_scanner'),
                          style: Theme.of(context).textTheme.displaySmall!.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => context.router.push(const ProfileRoute()),
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.person_rounded,
                          color: AppTheme.primaryColor,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),

                // Scan CTA
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryColor.withValues(alpha: 0.3),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => context.router.push(const ScanningRoute()),
                      borderRadius: BorderRadius.circular(20),
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 40),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              t.translate('scan_medication'),
                              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              t.translate('tap_to_scan'),
                              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    color: Colors.white.withValues(alpha: 0.9),
                                    height: 1.5,
                                  ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Stats
                Text(
                  t.translate('your_activity'),
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                BlocBuilder<HistoryCubit, HistoryState>(
                  builder: (context, state) {
                    int totalScans = 0;
                    int allergies = 0;
                    if (state is HistoryLoaded) {
                      totalScans = state.medications.length;
                      allergies = state.medications.where((m) => m.hasAllergy).length;
                    }
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildStatCard(context, '$totalScans', t.translate('medications_scanned'), Icons.medication_rounded),
                          const SizedBox(width: 12),
                          _buildStatCard(context, '$allergies', t.translate('potential_allergies'), Icons.warning_rounded),
                          const SizedBox(width: 12),
                          _buildStatCard(context, '7', t.translate('days_tracked'), Icons.calendar_today_rounded),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 32),

                // Recent scans
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      t.translate('recent_scans'),
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w700),
                    ),
                    GestureDetector(
                      onTap: () => context.router.push(const HistoryRoute()),
                      child: Text(
                        t.translate('view_all'),
                        style: Theme.of(context).textTheme.labelLarge!.copyWith(color: AppTheme.primaryColor),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                BlocBuilder<HistoryCubit, HistoryState>(
                  builder: (context, state) {
                    if (state is HistoryLoading) {
                      return Column(
                        children: List.generate(3, (index) => const _ShimmerRecentItem()),
                      );
                    }
                    if (state is HistoryLoaded && state.medications.isNotEmpty) {
                      final recent = state.medications.take(3).toList();
                      return Column(
                        children: recent.map((med) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: _buildRecentItem(
                              context,
                              med.name,
                              _formatTimeAgo(med.scannedDate),
                              med.hasAllergy,
                              onTap: () => context.router.push(MedicationDetailRoute(medicationId: med.id!)),
                            ),
                          );
                        }).toList(),
                      );
                    }
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          t.translate('start_scanning'),
                          style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppTheme.textSecondaryColor),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatTimeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 30) return '${diff.inDays}d ago';
    return '${date.day}/${date.month}/${date.year}';
  }

  Widget _buildStatCard(BuildContext context, String value, String label, IconData icon) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        border: Border.all(color: AppTheme.borderColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.primaryColor, size: 24),
          const SizedBox(height: 12),
          Text(value, style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(label, style: Theme.of(context).textTheme.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }

  Widget _buildRecentItem(BuildContext context, String name, String time, bool hasWarning, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          border: Border.all(
            color: hasWarning ? AppTheme.dangerColor : AppTheme.borderColor,
            width: hasWarning ? 1.5 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Hero(
              tag: 'med_icon_$name',
              child: Icon(
                Icons.medication_rounded,
                color: hasWarning ? AppTheme.dangerColor : AppTheme.primaryColor,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w500)),
                  const SizedBox(height: 2),
                  Text(time, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            if (hasWarning)
              const Icon(Icons.warning_rounded, color: AppTheme.dangerColor, size: 18),
          ],
        ),
      ),
    );
  }
}

class _ShimmerRecentItem extends StatelessWidget {
  const _ShimmerRecentItem();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}
