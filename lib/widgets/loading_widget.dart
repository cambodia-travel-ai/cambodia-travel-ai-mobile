import 'package:flutter/material.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_colors.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_spacing.dart';

class LoadingWidget extends StatelessWidget {
  final String? message;
  final double size;
  final Color? color;
  final bool showMessage;
  final bool fullScreen;

  const LoadingWidget({
    super.key,
    this.message,
    this.size = 48.0,
    this.color,
    this.showMessage = true,
    this.fullScreen = false,
  });

  Color get _indicatorColor => color ?? AppColors.primary;

  @override
  Widget build(BuildContext context) {
    final displayMessage = showMessage && (message ?? '').isNotEmpty
        ? message!
        : '';

    Widget buildIndicator() {
      return Container(
        width: size,
        height: size,
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(_indicatorColor),
        ),
      );
    }

    if (fullScreen) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            buildIndicator(),
            if (displayMessage.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                displayMessage,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: AppColors.secondary),
              ),
            ],
          ],
        ),
      );
    }

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          buildIndicator(),
          if (displayMessage.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              displayMessage,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: AppColors.secondary),
            ),
          ],
        ],
      ),
    );
  }
}
