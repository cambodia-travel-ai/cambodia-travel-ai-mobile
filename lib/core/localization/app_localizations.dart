import 'package:flutter/material.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  bool get isKhmer => locale.languageCode == 'km';

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        AppLocalizations(const Locale('en'));
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('km'),
  ];

  String _t(String key) {
    final lang = locale.languageCode == 'km' ? 'km' : 'en';
    return _localizedValues[lang]?[key] ?? _localizedValues['en']?[key] ?? key;
  }

  // App & Splash
  String get appName => _t('appName');
  String get appTagline => _t('appTagline');
  String get welcome => _t('welcome');
  String get explore => _t('explore');
  String get planTrip => _t('planTrip');
  String get aiAssistant => _t('aiAssistant');

  // Onboarding
  String get onboardingTitle1 => _t('onboardingTitle1');
  String get onboardingSubtitle1 => _t('onboardingSubtitle1');
  String get onboardingTitle2 => _t('onboardingTitle2');
  String get onboardingSubtitle2 => _t('onboardingSubtitle2');
  String get onboardingTitle3 => _t('onboardingTitle3');
  String get onboardingSubtitle3 => _t('onboardingSubtitle3');
  String get skip => _t('skip');
  String get next => _t('next');
  String get getStarted => _t('getStarted');

  // Auth Common
  String get emailLabel => _t('emailLabel');
  String get emailHint => _t('emailHint');
  String get passwordLabel => _t('passwordLabel');
  String get passwordHint => _t('passwordHint');
  String get confirmPasswordLabel => _t('confirmPasswordLabel');
  String get confirmPasswordHint => _t('confirmPasswordHint');
  String get fullNameLabel => _t('fullNameLabel');
  String get fullNameHint => _t('fullNameHint');

  // Login
  String get loginTitle => _t('loginTitle');
  String get loginSubtitle => _t('loginSubtitle');
  String get loginButton => _t('loginButton');
  String get forgotPasswordLink => _t('forgotPasswordLink');
  String get noAccountPrompt => _t('noAccountPrompt');
  String get registerLink => _t('registerLink');
  String get continueAsGuest => _t('continueAsGuest');
  String get orDivider => _t('orDivider');

  // Register
  String get registerTitle => _t('registerTitle');
  String get registerSubtitle => _t('registerSubtitle');
  String get registerButton => _t('registerButton');
  String get haveAccountPrompt => _t('haveAccountPrompt');
  String get loginLink => _t('loginLink');

  // Forgot Password
  String get forgotPasswordTitle => _t('forgotPasswordTitle');
  String get forgotPasswordSubtitle => _t('forgotPasswordSubtitle');
  String get resetPasswordButton => _t('resetPasswordButton');
  String get resetPasswordSuccess => _t('resetPasswordSuccess');
  String get backToLogin => _t('backToLogin');

  // Validation
  String get emailRequired => _t('emailRequired');
  String get emailInvalid => _t('emailInvalid');
  String get passwordRequired => _t('passwordRequired');
  String get passwordTooShort => _t('passwordTooShort');
  String get confirmPasswordRequired => _t('confirmPasswordRequired');
  String get passwordsDoNotMatch => _t('passwordsDoNotMatch');
  String get fullNameRequired => _t('fullNameRequired');
  String get fullNameTooShort => _t('fullNameTooShort');

  // Profile
  String get profileTitle => _t('profileTitle');
  String get editProfile => _t('editProfile');
  String get settings => _t('settings');
  String get logout => _t('logout');
  String get logoutConfirmTitle => _t('logoutConfirmTitle');
  String get logoutConfirmMessage => _t('logoutConfirmMessage');
  String get cancel => _t('cancel');
  String get guestUser => _t('guestUser');
  String get guestSubtitle => _t('guestSubtitle');
  String get signInToUnlock => _t('signInToUnlock');
  String get memberBadge => _t('memberBadge');
  String get accountSection => _t('accountSection');
  String get preferencesSection => _t('preferencesSection');
  String get savedTrips => _t('savedTrips');
  String get favoritesLabel => _t('favoritesLabel');
  String get reviewsLabel => _t('reviewsLabel');

  // Edit Profile
  String get editProfileTitle => _t('editProfileTitle');
  String get saveChanges => _t('saveChanges');
  String get profileUpdatedSuccess => _t('profileUpdatedSuccess');
  String get emailUpdateNote => _t('emailUpdateNote');
  String get changePhoto => _t('changePhoto');

  // Settings
  String get settingsTitle => _t('settingsTitle');
  String get language => _t('language');
  String get languageSubtitle => _t('languageSubtitle');
  String get english => _t('english');
  String get khmer => _t('khmer');
  String get accountSettings => _t('accountSettings');
  String get notifications => _t('notifications');
  String get notificationsSubtitle => _t('notificationsSubtitle');
  String get privacyPolicy => _t('privacyPolicy');
  String get aboutApp => _t('aboutApp');
  String get versionLabel => _t('versionLabel');

  // States
  String get loading => _t('loading');
  String get retry => _t('retry');
  String get somethingWentWrong => _t('somethingWentWrong');
  String get emptyStateTitle => _t('emptyStateTitle');

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appName': 'Cambodia Travel AI',
      'appTagline': 'Your intelligent companion across the Kingdom of Wonder',
      'welcome': 'Welcome to Cambodia',
      'explore': 'Explore',
      'planTrip': 'Plan Your Trip',
      'aiAssistant': 'AI Assistant',
      'onboardingTitle1': 'Discover Hidden Wonders',
      'onboardingSubtitle1':
          'Explore Angkor temples, coastal islands, and vibrant cultural heritage tailored to your pace.',
      'onboardingTitle2': 'Plan Smarter with AI',
      'onboardingSubtitle2':
          'Get personalized day-by-day itineraries, local food tips, and real-time travel advice.',
      'onboardingTitle3': 'Travel with Confidence',
      'onboardingSubtitle3':
          'Save favorite places, navigate easily, and switch seamlessly between English and Khmer.',
      'skip': 'Skip',
      'next': 'Next',
      'getStarted': 'Get Started',
      'emailLabel': 'Email Address',
      'emailHint': 'you@example.com',
      'passwordLabel': 'Password',
      'passwordHint': 'Enter your password',
      'confirmPasswordLabel': 'Confirm Password',
      'confirmPasswordHint': 'Re-enter your password',
      'fullNameLabel': 'Full Name',
      'fullNameHint': 'Enter your full name',
      'loginTitle': 'Welcome Back',
      'loginSubtitle': 'Sign in to continue your Cambodian journey',
      'loginButton': 'Sign In',
      'forgotPasswordLink': 'Forgot password?',
      'noAccountPrompt': 'Don\'t have an account?',
      'registerLink': 'Create Account',
      'continueAsGuest': 'Continue as Guest',
      'orDivider': 'OR',
      'registerTitle': 'Create Account',
      'registerSubtitle': 'Join Cambodia Travel AI to save trips and get tailored recommendations',
      'registerButton': 'Create Account',
      'haveAccountPrompt': 'Already have an account?',
      'loginLink': 'Sign In',
      'forgotPasswordTitle': 'Reset Password',
      'forgotPasswordSubtitle':
          'Enter the email linked to your account and we will send password reset instructions.',
      'resetPasswordButton': 'Send Reset Link',
      'resetPasswordSuccess':
          'Password reset instructions have been sent to your email address.',
      'backToLogin': 'Back to Sign In',
      'emailRequired': 'Please enter your email address',
      'emailInvalid': 'Please enter a valid email address',
      'passwordRequired': 'Please enter your password',
      'passwordTooShort': 'Password must be at least 8 characters',
      'confirmPasswordRequired': 'Please confirm your password',
      'passwordsDoNotMatch': 'Passwords do not match',
      'fullNameRequired': 'Please enter your full name',
      'fullNameTooShort': 'Full name must be at least 2 characters',
      'profileTitle': 'Profile',
      'editProfile': 'Edit Profile',
      'settings': 'Settings',
      'logout': 'Log Out',
      'logoutConfirmTitle': 'Log Out',
      'logoutConfirmMessage': 'Are you sure you want to log out of your account?',
      'cancel': 'Cancel',
      'guestUser': 'Guest Traveler',
      'guestSubtitle': 'Browsing in guest mode',
      'signInToUnlock': 'Sign in to sync trips & favorites',
      'memberBadge': 'Traveler',
      'accountSection': 'Account',
      'preferencesSection': 'Preferences',
      'savedTrips': 'Trips',
      'favoritesLabel': 'Saved',
      'reviewsLabel': 'Reviews',
      'editProfileTitle': 'Edit Profile',
      'saveChanges': 'Save Changes',
      'profileUpdatedSuccess': 'Your profile has been updated.',
      'emailUpdateNote': 'Email changes require backend verification if supported.',
      'changePhoto': 'Change Profile Photo',
      'settingsTitle': 'Settings',
      'language': 'Language',
      'languageSubtitle': 'Choose your preferred app language',
      'english': 'English',
      'khmer': 'ភាសាខ្មែរ (Khmer)',
      'accountSettings': 'Account Settings',
      'notifications': 'Travel Notifications',
      'notificationsSubtitle': 'Trip reminders and AI travel updates',
      'privacyPolicy': 'Privacy & Terms',
      'aboutApp': 'About Cambodia Travel AI',
      'versionLabel': 'Version',
      'loading': 'Loading...',
      'retry': 'Try Again',
      'somethingWentWrong': 'Something went wrong. Please try again.',
      'emptyStateTitle': 'Nothing here yet',
    },
    'km': {
      'appName': 'កម្ពុជា Travel AI',
      'appTagline': 'ដៃគូធ្វើដំណើរឆ្លាតវៃរបស់អ្នកនៅព្រះរាជាណាចក្រអច្ឆរិយៈ',
      'welcome': 'សូមស្វាគមន៍មកកាន់កម្ពុជា',
      'explore': 'ស្វែងយល់',
      'planTrip': 'រៀបចំដំណើរកម្សាន្ត',
      'aiAssistant': 'ជំនួយការ AI',
      'onboardingTitle1': 'ស្វែងរកសម្រស់អច្ឆរិយៈ',
      'onboardingSubtitle1':
          'ទស្សនាប្រាសាទអង្គរ កោះសមុទ្រដ៏ស្រស់ស្អាត និងវប្បធម៌ដ៏សម្បូរបែបតាមចំណង់ចំណូលចិត្តរបស់អ្នក។',
      'onboardingTitle2': 'រៀបចំដំណើរជាមួយ AI',
      'onboardingSubtitle2':
          'ទទួលបានគម្រោងធ្វើដំណើរប្រចាំថ្ងៃ ការណែនាំម្ហូបអាហារក្នុងស្រុក និងដំបូន្មានភ្លាមៗ។',
      'onboardingTitle3': 'ធ្វើដំណើរដោយទំនុកចិត្ត',
      'onboardingSubtitle3':
          'រក្សាទុកទីកន្លែងដែលអ្នកចូលចិត្ត និងប្តូរភាសាខ្មែរ ឬអង់គ្លេសបានយ៉ាងងាយស្រួល។',
      'skip': 'រំលង',
      'next': 'បន្ទាប់',
      'getStarted': 'ចាប់ផ្តើម',
      'emailLabel': 'អាសយដ្ឋានអ៊ីមែល',
      'emailHint': 'you@example.com',
      'passwordLabel': 'ពាក្យសម្ងាត់',
      'passwordHint': 'បញ្ចូលពាក្យសម្ងាត់របស់អ្នក',
      'confirmPasswordLabel': 'បញ្ជាក់ពាក្យសម្ងាត់',
      'confirmPasswordHint': 'បញ្ចូលពាក្យសម្ងាត់ម្តងទៀត',
      'fullNameLabel': 'ឈ្មោះពេញ',
      'fullNameHint': 'បញ្ចូលឈ្មោះពេញរបស់អ្នក',
      'loginTitle': 'សូមស្វាគមន៍ត្រឡប់មកវិញ',
      'loginSubtitle': 'ចូលគណនីដើម្បីបន្តដំណើរកម្សាន្តរបស់អ្នកនៅកម្ពុជា',
      'loginButton': 'ចូលគណនី',
      'forgotPasswordLink': 'ភ្លេចពាក្យសម្ងាត់?',
      'noAccountPrompt': 'មិនទាន់មានគណនីមែនទេ?',
      'registerLink': 'បង្កើតគណនី',
      'continueAsGuest': 'បន្តក្នុងនាមជាភ្ញៀវ',
      'orDivider': 'ឬ',
      'registerTitle': 'បង្កើតគណនីថ្មី',
      'registerSubtitle': 'ចូលរួមជាមួយ Cambodia Travel AI ដើម្បីរក្សាទុកគម្រោងធ្វើដំណើរ',
      'registerButton': 'បង្កើតគណនី',
      'haveAccountPrompt': 'មានគណនីរួចហើយមែនទេ?',
      'loginLink': 'ចូលគណនី',
      'forgotPasswordTitle': 'កំណត់ពាក្យសម្ងាត់ឡើងវិញ',
      'forgotPasswordSubtitle':
          'បញ្ចូលអ៊ីមែលដែលភ្ជាប់ជាមួយគណនីរបស់អ្នក ដើម្បីទទួលបានការណែនាំកំណត់ពាក្យសម្ងាត់ឡើងវិញ។',
      'resetPasswordButton': 'ផ្ញើតំណកំណត់ឡើងវិញ',
      'resetPasswordSuccess':
          'ការណែនាំសម្រាប់កំណត់ពាក្យសម្ងាត់ឡើងវិញត្រូវបានផ្ញើទៅកាន់អ៊ីមែលរបស់អ្នក។',
      'backToLogin': 'ត្រឡប់ទៅការចូលគណនី',
      'emailRequired': 'សូមបញ្ចូលអាសយដ្ឋានអ៊ីមែលរបស់អ្នក',
      'emailInvalid': 'សូមបញ្ចូលអ៊ីមែលឱ្យបានត្រឹមត្រូវ',
      'passwordRequired': 'សូមបញ្ចូលពាក្យសម្ងាត់របស់អ្នក',
      'passwordTooShort': 'ពាក្យសម្ងាត់ត្រូវមានយ៉ាងតិច ៨ តួអក្សរ',
      'confirmPasswordRequired': 'សូមបញ្ជាក់ពាក្យសម្ងាត់របស់អ្នក',
      'passwordsDoNotMatch': 'ពាក្យសម្ងាត់មិនដូចគ្នាទេ',
      'fullNameRequired': 'សូមបញ្ចូលឈ្មោះពេញរបស់អ្នក',
      'fullNameTooShort': 'ឈ្មោះពេញត្រូវមានយ៉ាងតិច ២ តួអក្សរ',
      'profileTitle': 'គណនីផ្ទាល់ខ្លួន',
      'editProfile': 'កែសម្រួលគណនី',
      'settings': 'ការកំណត់',
      'logout': 'ចាកចេញ',
      'logoutConfirmTitle': 'ចាកចេញពីគណនី',
      'logoutConfirmMessage': 'តើអ្នកប្រាកដថាចង់ចាកចេញពីគណនីរបស់អ្នកមែនទេ?',
      'cancel': 'បោះបង់',
      'guestUser': 'ភ្ញៀវទេសចរ',
      'guestSubtitle': 'កំពុងប្រើប្រាស់ក្នុងនាមជាភ្ញៀវ',
      'signInToUnlock': 'ចូលគណនីដើម្បីរក្សាទុកដំណើរកម្សាន្ត',
      'memberBadge': 'អ្នកដំណើរ',
      'accountSection': 'គណនី',
      'preferencesSection': 'ចំណូលចិត្ត',
      'savedTrips': 'ដំណើរកម្សាន្ត',
      'favoritesLabel': 'បានរក្សាទុក',
      'reviewsLabel': 'មតិវាយតម្លៃ',
      'editProfileTitle': 'កែសម្រួលគណនី',
      'saveChanges': 'រក្សាទុកការផ្លាស់ប្តូរ',
      'profileUpdatedSuccess': 'ព័ត៌មានគណនីរបស់អ្នកត្រូវបានធ្វើបច្ចុប្បន្នភាព។',
      'emailUpdateNote': 'ការផ្លាស់ប្តូរអ៊ីមែលអាចត្រូវការការផ្ទៀងផ្ទាត់ពីប្រព័ន្ធមេ។',
      'changePhoto': 'ប្តូររូបភាពគណនី',
      'settingsTitle': 'ការកំណត់',
      'language': 'ភាសា',
      'languageSubtitle': 'ជ្រើសរើសភាសាដែលអ្នកពេញចិត្ត',
      'english': 'English (អង់គ្លេស)',
      'khmer': 'ភាសាខ្មែរ',
      'accountSettings': 'ការកំណត់គណនី',
      'notifications': 'ការជូនដំណឹងដំណើរកម្សាន្ត',
      'notificationsSubtitle': 'ការរំលឹកដំណើរកម្សាន្ត និងព័ត៌មាន AI',
      'privacyPolicy': 'ឯកជនភាព និងលក្ខខណ្ឌ',
      'aboutApp': 'អំពី Cambodia Travel AI',
      'versionLabel': 'កំណែ',
      'loading': 'កំពុងផ្ទុក...',
      'retry': 'ព្យាយាមម្តងទៀត',
      'somethingWentWrong': 'មានបញ្ហាកើតឡើង។ សូមព្យាយាមម្តងទៀត។',
      'emptyStateTitle': 'មិនទាន់មានទិន្នន័យនៅឡើយទេ',
    },
  };
}

extension LocalizationExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => AppLocalizations.supportedLocales
      .any((supported) => supported.languageCode == locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
