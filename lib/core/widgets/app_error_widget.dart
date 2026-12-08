import 'package:flutter/material.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_colors.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_radius.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_spacing.dart';

class AppErrorWidget extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback? onRetry;
  final IconData icon;
  final bool showRetry;

  const AppErrorWidget({
    super.key,
    required this.title,
    required this.message,
    this.onRetry,
    required this.icon,
    this.showRetry = true,
  });

  @override
  Widget build(BuildContext context) {
    final color = AppColors.error;
    final textTheme = Theme.of(context).textTheme;
    final borderRadius = AppRadius.md;

    return SizedBox(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Error icon
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(borderRadius),
              ),
              child: Icon(icon, size: AppSpacing.xl, color: color),
            ),
            const SizedBox(height: AppSpacing.md),
            // Title
            Text(
              title,
              style: textTheme.titleLarge?.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.fade,
            ),
            const SizedBox(height: AppSpacing.xs),
            // Message
            Text(
              message,
              style: textTheme.bodyMedium?.copyWith(color: AppColors.secondary),
              textAlign: TextAlign.center,
              overflow: TextOverflow.fade,
            ),
            if (showRetry && onRetry != null) ...[
              const SizedBox(height: AppSpacing.sm),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.surface,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
