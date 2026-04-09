import 'package:flutter/material.dart';
import 'dart:ui';
import '../../../core/theme/sanctuary_colors.dart';
import '../../../core/constants/sanctuary_spacing.dart';

class DailyWisdomCard extends StatelessWidget {
  final String quote;
  final String author;

  const DailyWisdomCard({
    super.key,
    required this.quote,
    required this.author,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(SanctuarySpacing.l),
          decoration: BoxDecoration(
            color: SanctuaryColors.primary.withValues(alpha: 0.05),
            border: Border.all(
              color: SanctuaryColors.primary.withValues(alpha: 0.1),
              width: 1,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.format_quote,
                color: SanctuaryColors.primary,
                size: 32,
              ),
              const SizedBox(height: SanctuarySpacing.s),
              Text(
                quote,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w500,
                  color: SanctuaryColors.onSurface,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: SanctuarySpacing.m),
              Row(
                children: [
                  Container(
                    width: 20,
                    height: 1,
                    color: SanctuaryColors.primary,
                  ),
                  const SizedBox(width: SanctuarySpacing.s),
                  Text(
                    author.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      color: SanctuaryColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
