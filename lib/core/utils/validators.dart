import 'package:cambodia_travel_ai_mobile/core/localization/app_localizations.dart';

/// Shared form field validators with localized messages.
class AppValidators {
  AppValidators._();

  static final RegExp _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );

  static String? validateEmail(String? value, AppLocalizations l10n) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return l10n.emailRequired;
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return l10n.emailInvalid;
    }
    return null;
  }

  static String? validatePassword(String? value, AppLocalizations l10n) {
    final text = value ?? '';
    if (text.isEmpty) {
      return l10n.passwordRequired;
    }
    if (text.length < 8) {
      return l10n.passwordTooShort;
    }
    return null;
  }

  static String? validateConfirmPassword(
    String? value,
    String password,
    AppLocalizations l10n,
  ) {
    final text = value ?? '';
    if (text.isEmpty) {
      return l10n.confirmPasswordRequired;
    }
    if (text != password) {
      return l10n.passwordsDoNotMatch;
    }
    return null;
  }

  static String? validateFullName(String? value, AppLocalizations l10n) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return l10n.fullNameRequired;
    }
    if (trimmed.length < 2) {
      return l10n.fullNameTooShort;
    }
    return null;
  }
}
