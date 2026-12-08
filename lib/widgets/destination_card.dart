import 'package:flutter/material.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_colors.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_radius.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_spacing.dart';

class DestinationCard extends StatelessWidget {
  final String name;
  final String province;
  final String imageUrl;
  final String description;
  final double? rating;
  final VoidCallback? onTap;

  const DestinationCard({
    super.key,
    required this.name,
    required this.province,
    required this.imageUrl,
    this.description = '',
    this.rating,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(color: AppColors.surface),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImage(context),
              const SizedBox(height: AppSpacing.md),
              _buildInfo(textTheme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(AppRadius.lg),
      ),
      child: Image.network(
        imageUrl,
        fit: BoxFit.cover,
        height: 160,
        width: double.infinity,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) {
            return child;
          }
          return Container(
            width: double.infinity,
            height: 160,
            color: AppColors.background,
            child: Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => _buildErrorPlaceholder(),
      ),
    );
  }

  Widget _buildErrorPlaceholder() {
    return Container(
      width: double.infinity,
      height: 160,
      color: AppColors.background,
      child: Center(
        child: Icon(
          Icons.image_not_supported_outlined,
          size: AppSpacing.lg,
          color: AppColors.secondary,
        ),
      ),
    );
  }

  Widget _buildInfo(TextTheme textTheme) {
    final ratingText = rating != null ? rating!.toStringAsFixed(1) : '';

    return Padding(
      padding: EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: textTheme.titleLarge?.copyWith(
              color: AppColors.primaryText,
              fontWeight: FontWeight.w700,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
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
                  province,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.secondary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          if (description.isNotEmpty)
            Text(
              description,
              style: textTheme.bodySmall?.copyWith(color: AppColors.secondary),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          const SizedBox(height: AppSpacing.xs),
          if (rating != null) ...[
            Row(
              children: [
                Icon(
                  Icons.star,
                  size: AppSpacing.sm,
                  color: AppColors.goldenSand,
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  ratingText,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.secondary,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
