import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cambodia_travel_ai_mobile/core/localization/app_localizations.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_colors.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_spacing.dart';
import 'package:cambodia_travel_ai_mobile/features/authentication/providers/auth_provider.dart';
import 'package:cambodia_travel_ai_mobile/routes/app_routes.dart';

class SplashScreen extends ConsumerStatefulWidget {
  final Duration splashDelay;

  const SplashScreen({
    super.key,
    this.splashDelay = const Duration(milliseconds: 1200),
  });

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _scaleAnimation = Tween<double>(
      begin: 0.92,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bootstrap();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _bootstrap() async {
    await Future.wait([
      ref.read(authProvider.notifier).initialize(),
      Future<void>.delayed(widget.splashDelay),
    ]);

    if (!mounted) return;
    final authState = ref.read(authProvider);

    if (authState.isAuthenticated) {
      context.go(AppRoutes.home);
    } else {
      context.go(AppRoutes.onboarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Subtle architectural backdrop rings
          Positioned(
            top: -90,
            right: -70,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.goldenSand.withValues(alpha: 0.18),
                  width: 1.5,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -110,
            left: -80,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.04),
              ),
            ),
          ),
          SafeArea(
            child: SizedBox.expand(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Center(
                        child: FadeTransition(
                          opacity: _fadeAnimation,
                          child: ScaleTransition(
                            scale: _scaleAnimation,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Bespoke Cambodia Travel AI emblem
                                Container(
                                  width: 108,
                                  height: 108,
                                  padding: const EdgeInsets.all(AppSpacing.xs + 2),
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: BorderRadius.circular(
                                      AppSpacing.radiusXl,
                                    ),
                                    border: Border.all(
                                      color: AppColors.goldenSand.withValues(
                                        alpha: 0.65,
                                      ),
                                      width: 1.5,
                                    ),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: AppColors.cardShadow,
                                        blurRadius: 24,
                                        offset: Offset(0, 10),
                                      ),
                                    ],
                                  ),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      borderRadius: BorderRadius.circular(
                                        AppSpacing.radiusLg + 2,
                                      ),
                                    ),
                                    child: CustomPaint(
                                      painter: _AngkorLotusPainter(),
                                      child: const SizedBox.expand(),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.xl),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.md,
                                    vertical: AppSpacing.xs + 1,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.goldenSandTint,
                                    borderRadius: BorderRadius.circular(
                                      AppSpacing.radiusXl,
                                    ),
                                    border: Border.all(
                                      color: AppColors.goldenSand.withValues(
                                        alpha: 0.45,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    'KINGDOM OF WONDER',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.md),
                                Text(
                                  l10n.appName,
                                  style: theme.textTheme.displaySmall?.copyWith(
                                    color: AppColors.primary,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                ConstrainedBox(
                                  constraints:
                                      const BoxConstraints(maxWidth: 300),
                                  child: Text(
                                    l10n.appTagline,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: AppColors.accessibleSecondaryText,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 120,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                        child: const LinearProgressIndicator(
                          minHeight: 3.5,
                          backgroundColor: AppColors.border,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Minimal geometric Angkor spire & lotus emblem painted cleanly in Golden Sand.
class _AngkorLotusPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final goldPaint = Paint()
      ..color = AppColors.goldenSand
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final goldFill = Paint()
      ..color = AppColors.goldenSand.withValues(alpha: 0.16)
      ..style = PaintingStyle.fill;

    // Central temple tower silhouette
    final tower = Path()
      ..moveTo(w * 0.50, h * 0.22)
      ..lineTo(w * 0.59, h * 0.42)
      ..lineTo(w * 0.64, h * 0.42)
      ..lineTo(w * 0.68, h * 0.64)
      ..lineTo(w * 0.32, h * 0.64)
      ..lineTo(w * 0.36, h * 0.42)
      ..lineTo(w * 0.41, h * 0.42)
      ..close();

    canvas.drawPath(tower, goldFill);
    canvas.drawPath(tower, goldPaint);

    // Side sanctuaries
    final leftWing = Path()
      ..moveTo(w * 0.24, h * 0.64)
      ..lineTo(w * 0.27, h * 0.48)
      ..lineTo(w * 0.33, h * 0.48);
    final rightWing = Path()
      ..moveTo(w * 0.76, h * 0.64)
      ..lineTo(w * 0.73, h * 0.48)
      ..lineTo(w * 0.67, h * 0.48);

    canvas.drawPath(leftWing, goldPaint);
    canvas.drawPath(rightWing, goldPaint);

    // Horizon / terrace line
    canvas.drawLine(
      Offset(w * 0.20, h * 0.69),
      Offset(w * 0.80, h * 0.69),
      goldPaint,
    );

    // Subtle compass star above spire
    final starCenter = Offset(w * 0.50, h * 0.15);
    canvas.drawCircle(starCenter, 2.2, Paint()..color = AppColors.goldenSand);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
