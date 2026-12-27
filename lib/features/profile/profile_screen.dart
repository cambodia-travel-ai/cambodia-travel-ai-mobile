import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cambodia_travel_ai_mobile/core/localization/app_localizations.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_colors.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_spacing.dart';
import 'package:cambodia_travel_ai_mobile/features/authentication/providers/auth_provider.dart';
import 'package:cambodia_travel_ai_mobile/features/profile/providers/user_provider.dart';
import 'package:cambodia_travel_ai_mobile/routes/app_routes.dart';
import 'package:cambodia_travel_ai_mobile/widgets/app_card.dart';
import 'package:cambodia_travel_ai_mobile/widgets/custom_button.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'CT';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        ),
        title: Text(l10n.logoutConfirmTitle),
        content: Text(l10n.logoutConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              minimumSize: const Size(96, 44),
            ),
            child: Text(l10n.logout),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(authProvider.notifier).logout();
      if (context.mounted) {
        context.go(AppRoutes.login);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final authState = ref.watch(authProvider);
    final user = ref.watch(userProvider);
    final isGuest = authState.isGuest || user == null;

    final displayName = isGuest ? l10n.guestUser : user.name;
    final displayEmail = isGuest ? l10n.guestSubtitle : user.email;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(l10n.profileTitle),
        actions: [
          IconButton(
            tooltip: l10n.settingsTitle,
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push(AppRoutes.settings),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppCard(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      children: [
                        Container(
                          width: 88,
                          height: 88,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primaryTint,
                            border: Border.all(
                              color: AppColors.goldenSand,
                              width: 2.5,
                            ),
                            image: (!isGuest &&
                                    user.avatarUrl != null &&
                                    user.avatarUrl!.isNotEmpty)
                                ? DecorationImage(
                                    image: NetworkImage(user.avatarUrl!),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                          ),
                          child: (isGuest ||
                                  user.avatarUrl == null ||
                                  user.avatarUrl!.isEmpty)
                              ? Center(
                                  child: Text(
                                    isGuest ? 'G' : _initials(user.name),
                                    style: theme.textTheme.headlineMedium
                                        ?.copyWith(color: AppColors.primary),
                                  ),
                                )
                              : null,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          displayName,
                          style: theme.textTheme.titleLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          displayEmail,
                          style: theme.textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.xs + 2,
                          ),
                          decoration: BoxDecoration(
                            color: isGuest
                                ? AppColors.tealTint
                                : AppColors.goldenSandTint,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusXl),
                          ),
                          child: Text(
                            isGuest ? l10n.guestUser : l10n.memberBadge,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: isGuest
                                  ? AppColors.tropicalTeal
                                  : AppColors.primaryText,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        if (isGuest)
                          CustomButton(
                            text: l10n.loginButton,
                            icon: Icons.login_rounded,
                            onPressed: () => context.go(AppRoutes.login),
                          )
                        else
                          CustomButton(
                            text: l10n.editProfile,
                            icon: Icons.edit_outlined,
                            onPressed: () => context.push(AppRoutes.editProfile),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  if (isGuest) ...[
                    AppCard(
                      color: AppColors.primaryTint,
                      child: Row(
                        children: [
                          const Icon(
                            Icons.auto_awesome_rounded,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Text(
                              l10n.signInToUnlock,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: AppColors.primaryText,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                  Text(
                    l10n.accountSection,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  AppCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        if (!isGuest) ...[
                          _ProfileMenuTile(
                            icon: Icons.person_outline_rounded,
                            title: l10n.editProfile,
                            onTap: () => context.push(AppRoutes.editProfile),
                          ),
                          const Divider(),
                        ],
                        _ProfileMenuTile(
                          icon: Icons.settings_outlined,
                          title: l10n.settingsTitle,
                          onTap: () => context.push(AppRoutes.settings),
                        ),
                      ],
                    ),
                  ),
                  if (!isGuest) ...[
                    const SizedBox(height: AppSpacing.xl),
                    CustomButton(
                      text: l10n.logout,
                      variant: CustomButtonVariant.secondary,
                      icon: Icons.logout_rounded,
                      isLoading: authState.isLoading,
                      onPressed: () => _confirmLogout(context, ref),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ProfileMenuTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      leading: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: AppColors.primaryTint,
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        ),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: AppColors.secondary,
      ),
      onTap: onTap,
    );
  }
}
