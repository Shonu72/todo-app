import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../core/constants/sanctuary_spacing.dart';
import '../../core/loading/presentation/cubit/loading_cubit.dart';
import '../../core/widgets/sanctuary_auth_banner.dart';
import '../../core/widgets/sanctuary_button.dart';
import '../auth/data/auth_repository.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _designationController = TextEditingController();
  bool _isLogin = true;
  final bool _showSuccess = false;
  bool _showError = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _designationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
                  color: Theme.of(context).colorScheme.primary,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: 0.3),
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
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: SanctuarySpacing.xl),

              // Login/Signup Toggle
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    _buildToggleButton(
                      'LOGIN',
                      _isLogin,
                      () => setState(() => _isLogin = true),
                    ),
                    _buildToggleButton(
                      'SIGN UP',
                      !_isLogin,
                      () => setState(() => _isLogin = false),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: SanctuarySpacing.xl),

              // Form
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    if (!_isLogin) ...[
                      _buildInputField(
                        'FULL NAME',
                        'Julian Thorne',
                        LucideIcons.user,
                        controller: _nameController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Enter your name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: SanctuarySpacing.l),
                      _buildInputField(
                        'DESIGNATION',
                        'Flow Architect',
                        LucideIcons.briefcase,
                        controller: _designationController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Enter your designation';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: SanctuarySpacing.l),
                    ],
                    _buildInputField(
                      'EMAIL ADDRESS',
                      'name@example.com',
                      LucideIcons.mail,
                      controller: _emailController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter your email';
                        }
                        final emailRegex = RegExp(
                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                        );
                        if (!emailRegex.hasMatch(value)) {
                          return 'Enter a valid email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: SanctuarySpacing.l),
                    _buildInputField(
                      'PASSWORD',
                      '••••••••',
                      LucideIcons.lock,
                      isPassword: true,
                      controller: _passwordController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter your password';
                        }
                        if (value.length < 6) return 'Password too short';
                        return null;
                      },
                    ),
                  ],
                ),
              ),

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
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: SanctuarySpacing.xl),

              // Action Button
              SanctuaryButton(
                text: _isLogin ? 'Sign In' : 'Create Account',
                onPressed: () async {
                  if (_formKey.currentState?.validate() ?? false) {
                    context.read<LoadingCubit>().show();

                    // Simulate auth delay
                    await Future.delayed(const Duration(seconds: 2));

                    if (mounted) {
                      context.read<LoadingCubit>().hide();

                      final authRepo = context.read<AuthRepository>();
                      if (!_isLogin) {
                        await authRepo.setUserName(_nameController.text.trim());
                        await authRepo.setUserDesignation(
                          _designationController.text.trim(),
                        );
                        await authRepo.setUserEmail(
                          _emailController.text.trim(),
                        );
                        await authRepo.setUserPassword(
                          _passwordController.text,
                        );
                        await authRepo.setOnboarded(true);
                        if (mounted) context.go('/dashboard');
                      } else {
                        // For login, check against repo
                        if (_emailController.text.trim() ==
                                authRepo.userEmail &&
                            _passwordController.text == authRepo.userPassword) {
                          await authRepo.setOnboarded(true);
                          if (mounted) context.go('/dashboard');
                        } else {
                          setState(() => _showError = true);
                        }
                      }
                    }
                  }
                },
              ),

              const SizedBox(height: SanctuarySpacing.l),

              // Divider
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.1),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'OR CONTINUE WITH',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.1),
                    ),
                  ),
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
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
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
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isSelected
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).colorScheme.onSurfaceVariant,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField(
    String label,
    String hint,
    IconData icon, {
    bool isPassword = false,
    required TextEditingController controller,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Theme.of(
              context,
            ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextFormField(
            controller: controller,
            obscureText: isPassword,
            validator: validator,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                color: Theme.of(
                  context,
                ).colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
              ),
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
