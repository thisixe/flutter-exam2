import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/core/localization/app_localizations.dart';
import '../blocs/auth/auth_cubit.dart';
import '../theme/app_theme.dart';
import '../blocs/profile/profile_cubit.dart';
import '../blocs/profile/profile_state.dart';
import '../../core/di/injection.dart';
import '../../core/services/language_provider.dart';
import '../../core/router/app_router.dart';

@RoutePage()
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  final _allergyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().loadProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _allergyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(t.translate('user_profile')),
      ),
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileLoaded && _nameController.text.isEmpty) {
            _nameController.text = state.profile.name;
          }
        },
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ProfileLoaded) {
            final profile = state.profile;
            final isEditing = state.isEditing;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Header
                  Center(
                    child: Column(
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.person_rounded,
                            size: 64,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (isEditing)
                          SizedBox(
                            width: 250,
                            child: TextField(
                              controller: _nameController,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.headlineSmall,
                              decoration: InputDecoration(
                                hintText: t.translate('enter_your_name'),
                                border: const UnderlineInputBorder(),
                              ),
                            ),
                          )
                        else
                          Text(
                            profile.name.isEmpty ? t.translate('no_name_set') : profile.name,
                            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        const SizedBox(height: 8),
                        TextButton.icon(
                          onPressed: () {
                            if (isEditing) {
                              context.read<ProfileCubit>().updateName(_nameController.text);
                            }
                            context.read<ProfileCubit>().toggleEditing();
                          },
                          icon: Icon(isEditing ? Icons.check_rounded : Icons.edit_rounded, size: 18),
                          label: Text(isEditing ? t.translate('save') : t.translate('edit_profile')),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Allergies Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        t.translate('my_allergies'),
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const Icon(Icons.warning_amber_rounded, color: AppTheme.dangerColor),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    t.translate('allergy_info_desc'),
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppTheme.textSecondaryColor,
                        ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Add Allergy
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _allergyController,
                          decoration: InputDecoration(
                            hintText: t.translate('add_allergy_hint'),
                            isDense: true,
                          ),
                          onSubmitted: (value) {
                            context.read<ProfileCubit>().addAllergy(value);
                            _allergyController.clear();
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      IconButton.filled(
                        onPressed: () {
                          context.read<ProfileCubit>().addAllergy(_allergyController.text);
                          _allergyController.clear();
                        },
                        icon: const Icon(Icons.add_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Allergy List
                  if (profile.allergies.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Text(
                          t.translate('no_allergies_listed'),
                          style: TextStyle(color: AppTheme.textSecondaryColor),
                        ),
                      ),
                    )
                  else
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: profile.allergies.map((allergy) {
                        return Chip(
                          label: Text(allergy),
                          deleteIcon: const Icon(Icons.close_rounded, size: 16),
                          onDeleted: () => context.read<ProfileCubit>().removeAllergy(allergy),
                          backgroundColor: AppTheme.dangerColor.withValues(alpha: 0.1),
                          labelStyle: const TextStyle(color: AppTheme.dangerColor),
                        );
                      }).toList(),
                    ),
                  
                  const SizedBox(height: 40),

                  // Settings Section
                  Text(
                    'Settings',
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 16),
                  _buildSettingItem(
                    icon: Icons.language_rounded,
                    title: t.translate('language'),
                    trailing: Text(
                      sl<LanguageProvider>().isEnglish ? 'English' : 'ไทย',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    onTap: () => sl<LanguageProvider>().toggleLanguage(),
                  ),
                  _buildSettingItem(
                    icon: Icons.notifications_none_rounded,
                    title: t.translate('notifications'),
                    onTap: () => context.router.push(const NotificationSettingsRoute()),
                  ),
                  _buildSettingItem(
                    icon: Icons.security_rounded,
                    title: t.translate('privacy_security'),
                    onTap: () => context.router.push(const PrivacySecurityRoute()),
                  ),
                  _buildSettingItem(
                    icon: Icons.info_outline_rounded,
                    title: t.translate('about_app'),
                    onTap: () => context.router.push(const AboutAppRoute()),
                  ),
                  const SizedBox(height: 24),
                  _buildSettingItem(
                    icon: Icons.logout_rounded,
                    title: t.translate('logout'),
                    onTap: () {
                      context.read<AuthCubit>().logout();
                    },
                  ),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.grey.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 20, color: AppTheme.textPrimaryColor),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: trailing ?? const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    );
  }
}
