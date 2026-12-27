import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cambodia_travel_ai_mobile/core/localization/app_localizations.dart';
import 'package:cambodia_travel_ai_mobile/core/localization/locale_provider.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_colors.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_spacing.dart';
import 'package:cambodia_travel_ai_mobile/features/authentication/providers/auth_provider.dart';
import 'package:cambodia_travel_ai_mobile/routes/app_routes.dart';
import 'package:cambodia_travel_ai_mobile/widgets/app_card.dart';
import 'package:cambodia_travel_ai_mobile/widgets/custom_button.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finishOnboarding() async {
    await ref.read(authProvider.notifier).completeOnboarding();
    if (!mounted) return;
    context.go(AppRoutes.login);
  }

  void _nextPage() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finishOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentLocale = ref.watch(localeProvider);
    final isKhmer = currentLocale.languageCode == 'km';

    final slides = [
      _OnboardingSlideData(
        stepLabel: '01',
        icon: Icons.temple_buddhist_rounded,
        secondaryIcon: Icons.wb_sunny_outlined,
        tintColor: AppColors.goldenSandTint,
        primaryColor: AppColors.primary,
        accentColor: AppColors.goldenSand,
        title: l10n.onboardingTitle1,
        subtitle: l10n.onboardingSubtitle1,
        highlights: isKhmer
            ? const ['អង្គរវត្ត', 'កោះរ៉ុង', 'កំពត']
            : const ['Angkor Wat', 'Koh Rong', 'Kampot'],
      ),
      _OnboardingSlideData(
        stepLabel: '02',
        icon: Icons.auto_awesome_rounded,
        secondaryIcon: Icons.route_rounded,
        tintColor: AppColors.tealTint,
        primaryColor: AppColors.tropicalTeal,
        accentColor: AppColors.primary,
        title: l10n.onboardingTitle2,
        subtitle: l10n.onboardingSubtitle2,
        highlights: isKhmer
            ? const ['គម្រោង AI', 'ម្ហូបក្នុងស្រុក', 'ផ្លូវធ្វើដំណើរ']
            : const ['AI Itinerary', 'Local Dining', 'Smart Routes'],
      ),
      _OnboardingSlideData(
        stepLabel: '03',
        icon: Icons.explore_rounded,
        secondaryIcon: Icons.translate_rounded,
        tintColor: AppColors.primaryTint,
        primaryColor: AppColors.primary,
        accentColor: AppColors.tropicalTeal,
        title: l10n.onboardingTitle3,
        subtitle: l10n.onboardingSubtitle3,
        highlights: isKhmer
            ? const ['ទីកន្លែងពេញនិយម', 'ភាសាខ្មែរ / EN', 'ងាយស្រួល']
            : const ['Saved Places', 'EN / ខ្មែរ', 'Seamless'],
      ),
    ];

    final isLastPage = _currentPage == slides.length - 1;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar: Language segmented toggle + Skip
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _LanguageSegmentedToggle(
                    isKhmer: isKhmer,
                    onSelect: (code) {
                      ref
                          .read(localeProvider.notifier)
                          .setLocale(Locale(code));
                    },
                  ),
                  AnimatedOpacity(
                    opacity: isLastPage ? 0.0 : 1.0,
                    duration: const Duration(milliseconds: 200),
                    child: IgnorePointer(
                      ignoring: isLastPage,
                      child: TextButton(
                        onPressed: _finishOnboarding,
                        child: Text(l10n.skip),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Slides
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: slides.length,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemBuilder: (context, index) {
                  return _OnboardingSlideView(slide: slides[index]);
                },
              ),
            ),
            // Bottom indicators & CTA
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.md,
                AppSpacing.xl,
                AppSpacing.xl,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(slides.length, (index) {
                        final isActive = index == _currentPage;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOutCubic,
                          margin: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs,
                          ),
                          width: isActive ? 32 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: isActive
                                ? AppColors.primary
                                : AppColors.goldenSand.withValues(alpha: 0.4),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusSm),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    CustomButton(
                      text: isLastPage ? l10n.getStarted : l10n.next,
                      onPressed: _nextPage,
                      icon: isLastPage
                          ? Icons.arrow_forward_rounded
                          : null,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageSegmentedToggle extends StatelessWidget {
  final bool isKhmer;
  final ValueChanged<String> onSelect;

  const _LanguageSegmentedToggle({
    required this.isKhmer,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _SegmentChip(
            label: 'EN',
            isSelected: !isKhmer,
            onTap: () => onSelect('en'),
          ),
          _SegmentChip(
            label: 'ខ្មែរ',
            isSelected: isKhmer,
            onTap: () => onSelect('km'),
          ),
        ],
      ),
    );
  }
}

class _SegmentChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SegmentChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs + 2,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isSelected
                    ? AppColors.onPrimary
                    : AppColors.accessibleSecondaryText,
                fontWeight: FontWeight.w600,
              ),
        ),
      ),
    );
  }
}

class _OnboardingSlideData {
  final String stepLabel;
  final IconData icon;
  final IconData secondaryIcon;
  final Color tintColor;
  final Color primaryColor;
  final Color accentColor;
  final String title;
  final String subtitle;
  final List<String> highlights;

  const _OnboardingSlideData({
    required this.stepLabel,
    required this.icon,
    required this.secondaryIcon,
    required this.tintColor,
    required this.primaryColor,
    required this.accentColor,
    required this.title,
    required this.subtitle,
    required this.highlights,
  });
}

class _OnboardingSlideView extends StatelessWidget {
  final _OnboardingSlideData slide;

  const _OnboardingSlideView({required this.slide});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xl,
          vertical: AppSpacing.md,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Editorial illustration card
              AppCard(
                borderRadius: AppSpacing.radiusXl,
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.xs,
                          ),
                          decoration: BoxDecoration(
                            color: slide.tintColor,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusXl),
                          ),
                          child: Text(
                            slide.stepLabel,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: slide.primaryColor,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Icon(
                          slide.secondaryIcon,
                          size: 20,
                          color: slide.accentColor,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 132,
                          height: 132,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: slide.accentColor.withValues(alpha: 0.25),
                              width: 1.5,
                            ),
                          ),
                        ),
                        Container(
                          width: 104,
                          height: 104,
                          decoration: BoxDecoration(
                            color: slide.tintColor,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: slide.accentColor.withValues(alpha: 0.5),
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            slide.icon,
                            size: 48,
                            color: slide.primaryColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      alignment: WrapAlignment.center,
                      children: slide.highlights.map((label) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.xs + 1,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusXl),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Text(
                            label,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: AppColors.primaryText,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                slide.title,
                style: theme.textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                slide.subtitle,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: AppColors.accessibleSecondaryText,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
