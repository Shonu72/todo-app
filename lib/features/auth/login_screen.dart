import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/widgets/sanctuary_button.dart';
import '../../core/widgets/sanctuary_auth_banner.dart';
import '../../core/theme/sanctuary_colors.dart';
import '../../core/constants/sanctuary_spacing.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLogin = true;
  bool _showSuccess = false;
  // ignore: prefer_final_fields
  bool _showError = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SanctuaryColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(SanctuarySpacing.l),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: SanctuarySpacing.xl),
              // Logo/Icon
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: SanctuaryColors.primary,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: SanctuaryColors.primary.withValues(alpha: 0.3),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(
                  LucideIcons.sparkles,
                  color: Colors.white,
                  size: 32,
                ),
              ),
              const SizedBox(height: SanctuarySpacing.l),
              Text(
                'Digital Sanctuary',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your space for mindful productivity.',
                style: TextStyle(
                  color: SanctuaryColors.onSurfaceVariant,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: SanctuarySpacing.xl),

              // Login/Signup Toggle
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: SanctuaryColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    _buildToggleButton('LOGIN', _isLogin, () => setState(() => _isLogin = true)),
                    _buildToggleButton('SIGN UP', !_isLogin, () => setState(() => _isLogin = false)),
                  ],
                ),
              ),
              const SizedBox(height: SanctuarySpacing.xl),

              // Form Fields
              _buildInputField('EMAIL ADDRESS', 'name@example.com', LucideIcons.mail),
              const SizedBox(height: SanctuarySpacing.l),
              _buildInputField('PASSWORD', '••••••••', LucideIcons.lock, isPassword: true),
              
              if (_isLogin)
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'FORGOT PASSWORD?',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: SanctuaryColors.primary,
                      ),
                    ),
                  ),
                ),
              
              const SizedBox(height: SanctuarySpacing.xl),

              // Action Button
              SanctuaryButton(
                text: _isLogin ? 'Sign In' : 'Create Account',
                onPressed: () {
                  // Simulate auth
                  setState(() => _showSuccess = true);
                  final router = GoRouter.of(context);
                  Future.delayed(const Duration(seconds: 2), () {
                    router.go('/dashboard');
                  });
                },
              ),
              
              const SizedBox(height: SanctuarySpacing.l),
              
              // Divider
              Row(
                children: [
                  Expanded(child: Divider(color: SanctuaryColors.onSurface.withValues(alpha: 0.1))),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'OR CONTINUE WITH',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: SanctuaryColors.onSurfaceVariant,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: SanctuaryColors.onSurface.withValues(alpha: 0.1))),
                ],
              ),
              
              const SizedBox(height: SanctuarySpacing.l),

              // Social Buttons
              Row(
                children: [
                  Expanded(
                    child: _buildSocialButton('GOOGLE', LucideIcons.chrome),
                  ),
                  const SizedBox(width: SanctuarySpacing.m),
                  Expanded(
                    child: _buildSocialButton('APPLE', LucideIcons.apple),
                  ),
                ],
              ),

              const SizedBox(height: SanctuarySpacing.xl),

              // Banners
              if (_showError)
                const SanctuaryAuthBanner(
                  title: 'Authentication Error',
                  message: 'Invalid email or password. Please try again.',
                  type: AuthBannerType.error,
                ),
              if (_showSuccess)
                const SanctuaryAuthBanner(
                  title: 'Success State Visual',
                  message: 'Verification email sent successfully.',
                  type: AuthBannerType.success,
                ),
              
              const SizedBox(height: SanctuarySpacing.l),
              Text(
                'CONTINUING, YOU AGREE TO OUR TERMS OF SERVICE AND PRIVACY POLICY',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: SanctuaryColors.onSurfaceVariant.withValues(alpha: 0.5),
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggleButton(String text, bool isSelected, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected ? [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ] : null,
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isSelected ? SanctuaryColors.primary : SanctuaryColors.onSurfaceVariant,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField(String label, String hint, IconData icon, {bool isPassword = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: SanctuaryColors.onSurfaceVariant,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: SanctuaryColors.surfaceContainerHigh.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            obscureText: isPassword,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: SanctuaryColors.onSurfaceVariant.withValues(alpha: 0.4)),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSocialButton(String label, IconData icon) {
    return SanctuaryButton(
      text: label,
      style: SanctuaryButtonStyle.secondary,
      onPressed: () {},
      // We could add an icon parameter to SanctuaryButton if needed,
      // but for now let's just use the text.
    );
  }
}
