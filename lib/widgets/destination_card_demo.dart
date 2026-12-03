import 'package:flutter/material.dart';

import 'package:cambodia_travel_ai_mobile/core/theme/app_colors.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_radius.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_spacing.dart';

/// A reusable example that shows how [AppRadius] tokens shape a
/// destination card. It follows the card, media and button radii
/// defined by the design system instead of hard-coded values.
class DestinationCardDemo extends StatelessWidget {
  const DestinationCardDemo({super.key});

  static const String _imageUrl =
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/'
      'Angkor_Wat_at_sunrise%2C_Siem_Reap%2C_Cambodia.jpg/'
      '1280px-Angkor_Wat_at_sunrise%2C_Siem_Reap%2C_Cambodia.jpg';
  static const String _destinationName = 'Angkor Wat';
  static const String _location = 'Siem Reap, Cambodia';

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Material(
            color: AppColors.surface,
            elevation: 2,
            clipBehavior: Clip.antiAlias,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildImage(),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    _destinationName,
                    style: textTheme.titleLarge?.copyWith(
                      color: AppColors.primaryText,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: AppSpacing.lg,
                        color: AppColors.secondary,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Flexible(
                        child: Text(
                          _location,
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.secondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.surface,
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.md,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                      ),
                      child: const Text('Explore Now'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Image.network(
          _imageUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, progress) {
            if (progress == null) {
              return child;
            }
            return const ColoredBox(
              color: AppColors.background,
              child: Center(child: CircularProgressIndicator()),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return const ColoredBox(
              color: AppColors.background,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.image_not_supported_outlined,
                      size: 40,
                      color: AppColors.secondary,
                    ),
                    SizedBox(height: AppSpacing.xs),
                    Text(
                      'Image unavailable',
                      style: TextStyle(color: AppColors.secondary),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
