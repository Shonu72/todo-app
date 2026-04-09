import 'package:flutter/material.dart';
import '../../../core/theme/sanctuary_colors.dart';
import '../../../core/constants/sanctuary_spacing.dart';

class OnboardingSlide extends StatelessWidget {
  final String title;
  final String description;
  final String? imagePath;
  final Widget? illustration;

  const OnboardingSlide({
    super.key,
    required this.title,
    required this.description,
    this.imagePath,
    this.illustration,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: SanctuarySpacing.l),
      child: Column(
        children: [
          const Spacer(flex: 2),
          // Illustration Area
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              color: SanctuaryColors.surfaceContainerHighest.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(32),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(32),
              child: illustration ?? (imagePath != null 
                  ? Image.asset(imagePath!, fit: BoxFit.cover)
                  : const Center(
                      child: Icon(
                        Icons.auto_awesome,
                        size: 64,
                        color: SanctuaryColors.primary,
                      ),
                    )),
            ),
          ),
          const Spacer(),
          // Content Area
          Text(
            title,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: SanctuaryColors.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: SanctuarySpacing.m),
          Text(
            description,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: SanctuaryColors.onSurfaceVariant,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}
