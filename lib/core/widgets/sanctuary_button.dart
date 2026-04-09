import 'package:flutter/material.dart';
import '../theme/sanctuary_colors.dart';

enum SanctuaryButtonStyle { primary, secondary, tertiary }

class SanctuaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final SanctuaryButtonStyle style;
  final bool isLoading;

  const SanctuaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.style = SanctuaryButtonStyle.primary,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    switch (style) {
      case SanctuaryButtonStyle.primary:
        return _buildPrimarySubtle();
      case SanctuaryButtonStyle.secondary:
        return _buildSecondarySubtle();
      case SanctuaryButtonStyle.tertiary:
        return _buildTertiarySubtle();
    }
  }

  Widget _buildPrimarySubtle() {
    return Container(
      decoration: BoxDecoration(
        gradient: SanctuaryColors.primaryGradient,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: SanctuaryColors.primary.withValues(alpha: 0.2),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(16.0),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 16.0,
              horizontal: 24.0,
            ),
            child: Center(
              child: isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      text,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSecondarySubtle() {
    return OutlinedButton(
      onPressed: isLoading ? null : onPressed,
      style: OutlinedButton.styleFrom(
        side: const BorderSide(
          color: SanctuaryColors.outlineVariant,
          width: 1.5,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 24.0),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: SanctuaryColors.onSurface,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _buildTertiarySubtle() {
    return TextButton(
      onPressed: isLoading ? null : onPressed,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: SanctuaryColors.primary,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
    );
  }
}
