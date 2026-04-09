import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/sanctuary_colors.dart';
import '../../core/constants/sanctuary_spacing.dart';
import '../../core/widgets/sanctuary_app_bar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _zenMode = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SanctuaryColors.surface,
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
            _buildSettingsGroup([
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
                onPressed: () {},
                icon: const Icon(LucideIcons.logOut, size: 18, color: SanctuaryColors.error),
                label: const Text(
                  'SIGN OUT',
                  style: TextStyle(
                    color: SanctuaryColors.error,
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
                  border: Border.all(color: SanctuaryColors.primary, width: 2),
                  image: const DecorationImage(
                    image: NetworkImage('https://api.dicebear.com/7.x/avataaars/svg?seed=Julian'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: SanctuaryColors.onSurface,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(LucideIcons.edit2, size: 14, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: SanctuarySpacing.m),
          const Text(
            'Julian Thorne',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Product Designer',
            style: TextStyle(fontSize: 14, color: SanctuaryColors.onSurfaceVariant),
          ),
          const SizedBox(height: SanctuarySpacing.m),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildProfileChip('Pro Member', SanctuaryColors.primary),
              const SizedBox(width: 8),
              _buildProfileChip('Focus Master', SanctuaryColors.onSurface),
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
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: color),
      ),
    );
  }

  Widget _buildWeeklyVelocityCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: SanctuarySpacing.l),
      padding: const EdgeInsets.all(SanctuarySpacing.l),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'WEEKLY VELOCITY',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                  color: SanctuaryColors.onSurfaceVariant,
                ),
              ),
              Icon(LucideIcons.info, size: 16, color: SanctuaryColors.outline),
            ],
          ),
          const SizedBox(height: SanctuarySpacing.l),
          SizedBox(
            height: 150,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildBar('MON', 0.6, false),
                _buildBar('TUE', 0.8, false),
                _buildBar('WED', 1.0, true),
                _buildBar('THU', 0.7, false),
                _buildBar('FRI', 0.4, false),
                _buildBar('SAT', 0.5, false),
                _buildBar('SUN', 0.3, false),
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
            color: isActive ? SanctuaryColors.chartBarActive : SanctuaryColors.chartBarInactive,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: isActive ? SanctuaryColors.onSurface : SanctuaryColors.outline,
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
        color: SanctuaryColors.peakBannerBackground,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: SanctuaryColors.peakBannerBackground.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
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
          const Icon(LucideIcons.arrowRightCircle, size: 32, color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildSettingsGroup(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: SanctuarySpacing.l),
      decoration: BoxDecoration(
        color: SanctuaryColors.surfaceContainerLow.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        children: [
          _buildZenModeToggle(),
          ...children,
        ],
      ),
    );
  }

  Widget _buildZenModeToggle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: SanctuarySpacing.l, vertical: SanctuarySpacing.m),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            child: const Icon(LucideIcons.moon, size: 20, color: SanctuaryColors.primary),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Zen Mode',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Focus only on what matters',
                  style: TextStyle(fontSize: 12, color: SanctuaryColors.onSurfaceVariant),
                ),
              ],
            ),
          ),
          Switch(
            value: _zenMode,
            onChanged: (v) => setState(() => _zenMode = v),
            activeThumbColor: Colors.white,
            activeTrackColor: SanctuaryColors.primary,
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
      contentPadding: const EdgeInsets.symmetric(horizontal: SanctuarySpacing.l, vertical: SanctuarySpacing.xs),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        child: Icon(icon, size: 20, color: SanctuaryColors.onSurface),
      ),
      title: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: SanctuaryColors.onSurfaceVariant)),
      trailing: const Icon(LucideIcons.chevronRight, size: 18, color: SanctuaryColors.outline),
      onTap: () {},
    );
  }
}
