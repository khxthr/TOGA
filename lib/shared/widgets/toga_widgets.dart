import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Reusable Primary Button for TOGA. 
/// Handles loading states and consistent styling.
class TogaButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isSecondary;

  const TogaButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isSecondary = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: (isLoading) ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isSecondary ? AppColors.surfaceVariant : AppColors.primary,
          foregroundColor: isSecondary ? AppColors.textPrimary : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
        child: isLoading
            ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
            : Text(label, style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.1)),
      ),
    );
  }
}

/// Dynamic View Wrapper for handling Async states
class TogaStateWrapper extends StatelessWidget {
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback? onRetry;
  final Widget child;
  final Widget? emptyWidget;
  final bool isEmpty;

  const TogaStateWrapper({
    super.key,
    required this.isLoading,
    this.errorMessage,
    this.onRetry,
    required this.child,
    this.isEmpty = false,
    this.emptyWidget,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
    if (errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: AppColors.error, size: 48),
              const SizedBox(height: 16),
              Text(errorMessage!, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textSecondary)),
              const SizedBox(height: 24),
              TogaButton(label: 'RETRY', onPressed: onRetry, isSecondary: true),
            ],
          ),
        ),
      );
    }
    if (isEmpty) return emptyWidget ?? const Center(child: Text('Data not found', style: TextStyle(color: AppColors.textSecondary)));
    return child;
  }
}

/// Standardized Badge for Statuses
class TogaBadge extends StatelessWidget {
  final String label;
  final Color color;
  final IconData? icon;

  const TogaBadge({super.key, required this.label, required this.color, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, color: color, size: 12), const SizedBox(width: 4)],
          Text(
            label.toUpperCase(),
            style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 0.5),
          ),
        ],
      ),
    );
  }
}
