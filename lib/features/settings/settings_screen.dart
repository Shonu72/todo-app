import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../core/constants/sanctuary_spacing.dart';
import '../../core/theme/presentation/bloc/theme_bloc.dart';
import '../../core/theme/theme_repository.dart';
import '../../core/widgets/sanctuary_app_bar.dart';
import '../auth/data/auth_repository.dart';
import '../../core/loading/presentation/cubit/loading_cubit.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // We'll use Bloc for this now

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        final isDarkMode = state.theme == SanctuaryTheme.dark;

        return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.background,
          appBar: const SanctuaryAppBar(
            title: 'Your Insights',
            showProfile: false,
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                _buildProfileHeader(),
                const SizedBox(height: SanctuarySpacing.l),
                _buildWeeklyVelocityCard(),
                const SizedBox(height: SanctuarySpacing.l),
                _buildPeakBanner(),
                const SizedBox(height: SanctuarySpacing.l),
                _buildSettingsGroup(context, isDarkMode, [
                  _buildSettingTile(
                    icon: LucideIcons.bell,
                    title: 'Notifications',
                    subtitle: 'Mindfulness reminders & task alerts',
                  ),
                  _buildSettingTile(
                    icon: LucideIcons.user,
                    title: 'Account Private',
                    subtitle: 'Manage your profile & preferences',
                  ),
                  _buildSettingTile(
                    icon: LucideIcons.shield,
                    title: 'Privacy & Security',
                    subtitle: 'Password, Biometrics & Data',
                  ),
                ]),
                Padding(
                  padding: const EdgeInsets.all(SanctuarySpacing.l),
                  child: TextButton.icon(
                    onPressed: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Sign Out'),
                          content: const Text(
                              'Are you sure you want to leave your sanctuary?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('CANCEL'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: Text(
                                'SIGN OUT',
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.error,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );

                      if (confirmed == true && context.mounted) {
                        context.read<LoadingCubit>().show();
                        
                        // Simulate cleanup
                        await Future.delayed(const Duration(seconds: 1));
                        
                        await context.read<AuthRepository>().clearAll();
                        if (context.mounted) {
                          context.read<LoadingCubit>().hide();
                          context.go('/onboarding');
                        }
                      }
                    },
                    icon: Icon(
                      LucideIcons.logOut,
                      size: 18,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    label: Text(
                      'SIGN OUT',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 120),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(SanctuarySpacing.l),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Theme.of(context).colorScheme.primary, width: 2),
                ),
                child: ClipOval(
                  child: SvgPicture.network(
                    'https://api.dicebear.com/7.x/avataaars/svg?seed=${context.read<AuthRepository>().userName}',
                    fit: BoxFit.cover,
                    placeholderBuilder: (context) => const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onSurface,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    LucideIcons.edit2,
                    size: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: SanctuarySpacing.m),
          Text(
            context.read<AuthRepository>().userName,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            context.read<AuthRepository>().userDesignation,
            style: TextStyle(
              fontSize: 14,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: SanctuarySpacing.m),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildProfileChip('Pro Member', Theme.of(context).colorScheme.primary),
              const SizedBox(width: 8),
              _buildProfileChip('Focus Master', Theme.of(context).colorScheme.onSurface),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProfileChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  Widget _buildWeeklyVelocityCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: SanctuarySpacing.l),
      padding: const EdgeInsets.all(SanctuarySpacing.l),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'WEEKLY VELOCITY',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              Icon(LucideIcons.info, size: 16, color: Theme.of(context).colorScheme.outline),
            ],
          ),
          const SizedBox(height: SanctuarySpacing.l),
          SizedBox(
            height: 150,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildBar('MON', 0.6, DateTime.now().weekday == DateTime.monday),
                _buildBar('TUE', 0.8, DateTime.now().weekday == DateTime.tuesday),
                _buildBar('WED', 1.0, DateTime.now().weekday == DateTime.wednesday),
                _buildBar('THU', 0.7, DateTime.now().weekday == DateTime.thursday),
                _buildBar('FRI', 0.4, DateTime.now().weekday == DateTime.friday),
                _buildBar('SAT', 0.5, DateTime.now().weekday == DateTime.saturday),
                _buildBar('SUN', 0.3, DateTime.now().weekday == DateTime.sunday),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBar(String label, double heightFactor, bool isActive) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 32,
          height: 110 * heightFactor,
          decoration: BoxDecoration(
            color: isActive
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.surfaceVariant,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: isActive
                ? Theme.of(context).colorScheme.onSurface
                : Theme.of(context).colorScheme.outline,
          ),
        ),
      ],
    );
  }

  Widget _buildPeakBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: SanctuarySpacing.l),
      padding: const EdgeInsets.all(SanctuarySpacing.xl),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Focus Peak Achieved!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'You maintained focus for 4 hours today. Keep the momentum going.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.8),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          const Icon(
            LucideIcons.arrowRightCircle,
            size: 32,
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsGroup(
    BuildContext context,
    bool isDarkMode,
    List<Widget> children,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: SanctuarySpacing.l),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        children: [_buildDarkModeToggle(context, isDarkMode), ...children],
      ),
    );
  }

  Widget _buildDarkModeToggle(BuildContext context, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: SanctuarySpacing.l,
        vertical: SanctuarySpacing.m,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              shape: BoxShape.circle,
            ),
            child: Icon(
              LucideIcons.moon,
              size: 20,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Dark Mode',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Easier on the eyes',
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: isDarkMode,
            onChanged: (v) {
              context.read<ThemeBloc>().add(
                ChangeTheme(v ? SanctuaryTheme.dark : SanctuaryTheme.light),
              );
            },
            activeThumbColor: Colors.white,
            activeTrackColor: Theme.of(context).colorScheme.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: SanctuarySpacing.l,
        vertical: SanctuarySpacing.xs,
      ),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 20, color: Theme.of(context).colorScheme.onSurface),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: Icon(
        LucideIcons.chevronRight,
        size: 18,
        color: Theme.of(context).colorScheme.outline,
      ),
      onTap: () {},
    );
  }
}
