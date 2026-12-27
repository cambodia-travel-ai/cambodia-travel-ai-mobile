import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cambodia_travel_ai_mobile/core/localization/app_localizations.dart';
import 'package:cambodia_travel_ai_mobile/core/network/api_client.dart';
import 'package:cambodia_travel_ai_mobile/core/utils/validators.dart';
import 'package:cambodia_travel_ai_mobile/features/authentication/forgot_password_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/authentication/login_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/authentication/register_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/authentication/splash_screen.dart';
import 'package:cambodia_travel_ai_mobile/main.dart';
import 'package:cambodia_travel_ai_mobile/models/user.dart';

class _MockBackendState {
  String? lastAuthHeader;
  String storedName = 'Bopha';
  String storedEmail = 'bopha@cambodia.ai';
  bool failNextLoginWith401 = false;
  bool failRegisterDuplicateEmail = false;
  bool failUserWith401 = false;

  MockClient createClient() {
    return MockClient((http.Request request) async {
      lastAuthHeader = request.headers['Authorization'];
      final path = request.url.path;

      if (path.endsWith('/login')) {
        if (failNextLoginWith401) {
          return http.Response(
            '\n{"message": "Invalid email or password"}',
            200,
          );
        }
        return http.Response(
          jsonEncode({
            'token': 'sanctum_test_token_abc',
            'user': {
              'id': 1,
              'name': storedName,
              'email': storedEmail,
            },
          }),
          200,
        );
      }

      if (path.endsWith('/register')) {
        if (failRegisterDuplicateEmail) {
          return http.Response(
            jsonEncode({
              'message': 'The given data was invalid.',
              'errors': {
                'email': ['The email has already been taken.'],
              },
            }),
            422,
          );
        }
        return http.Response(
          jsonEncode({
            'token': 'sanctum_new_user_token',
            'user': {
              'id': 2,
              'name': 'Dara Sok',
              'email': 'dara@cambodia.ai',
            },
          }),
          201,
        );
      }

      if (path.endsWith('/user')) {
        if (failUserWith401) {
          return http.Response('\n{"error": "Unauthenticated."}', 200);
        }
        return http.Response(
          jsonEncode({
            'id': 1,
            'name': storedName,
            'email': storedEmail,
          }),
          200,
        );
      }

      if (path.endsWith('/user/profile') && request.method == 'PUT') {
        storedName = 'Bopha Meas';
        return http.Response(
          jsonEncode({
            'user': {
              'id': 1,
              'name': storedName,
              'email': storedEmail,
            },
          }),
          200,
        );
      }

      if (path.endsWith('/forgot-password')) {
        return http.Response(
          jsonEncode({'message': 'Password reset link sent!'}),
          200,
        );
      }

      if (path.endsWith('/logout')) {
        return http.Response(
          jsonEncode({'message': 'Logout successful'}),
          200,
        );
      }

      return http.Response(jsonEncode({'message': 'Not found'}), 404);
    });
  }
}

void main() {
  late _MockBackendState mockState;

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    mockState = _MockBackendState();
    ApiClient.setClient(mockState.createClient());
  });

  group('AppValidators', () {
    final l10n = AppLocalizations(const Locale('en'));

    test('validates email format', () {
      expect(AppValidators.validateEmail('', l10n), l10n.emailRequired);
      expect(AppValidators.validateEmail('invalid-email', l10n), l10n.emailInvalid);
      expect(AppValidators.validateEmail('sokha@cambodia.ai', l10n), isNull);
    });

    test('validates password and confirmation', () {
      expect(AppValidators.validatePassword('', l10n), l10n.passwordRequired);
      expect(AppValidators.validatePassword('123', l10n), l10n.passwordTooShort);
      expect(AppValidators.validatePassword('12345678', l10n), isNull);
      expect(
        AppValidators.validateConfirmPassword('12345679', '12345678', l10n),
        l10n.passwordsDoNotMatch,
      );
      expect(
        AppValidators.validateConfirmPassword('12345678', '12345678', l10n),
        isNull,
      );
    });

    test('validates full name', () {
      expect(AppValidators.validateFullName('', l10n), l10n.fullNameRequired);
      expect(AppValidators.validateFullName('A', l10n), l10n.fullNameTooShort);
      expect(AppValidators.validateFullName('Sokha Chan', l10n), isNull);
    });
  });

  group('Navigation and Session Flow', () {
    testWidgets('Splash navigates to Onboarding on first launch, then Login',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: CambodiaTravelApp(),
        ),
      );
      await tester.pump();

      expect(find.byType(SplashScreen), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 1400));
      await tester.pumpAndSettle();

      expect(find.text('Discover Hidden Wonders'), findsOneWidget);

      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();

      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets(
        'Splash restores valid Sanctum token via GET /user and navigates to Home',
        (WidgetTester tester) async {
      final user = const User(
        id: '1',
        name: 'Bopha',
        email: 'bopha@cambodia.ai',
      );
      FlutterSecureStorage.setMockInitialValues({
        'sanctum_auth_token': 'saved_sanctum_token_123',
      });
      SharedPreferences.setMockInitialValues({
        'cached_user': jsonEncode(user.toJson()),
        'onboarding_completed': true,
      });

      await tester.pumpWidget(
        const ProviderScope(
          child: CambodiaTravelApp(),
        ),
      );

      await tester.pump(const Duration(milliseconds: 1400));
      await tester.pumpAndSettle();

      expect(mockState.lastAuthHeader, 'Bearer saved_sanctum_token_123');
      expect(find.text('Welcome to Cambodia'), findsOneWidget);
    });

    testWidgets(
        'Splash clears expired token (401) and navigates to Onboarding',
        (WidgetTester tester) async {
      mockState.failUserWith401 = true;
      FlutterSecureStorage.setMockInitialValues({
        'sanctum_auth_token': 'expired_token',
      });

      await tester.pumpWidget(
        const ProviderScope(
          child: CambodiaTravelApp(),
        ),
      );

      await tester.pump(const Duration(milliseconds: 1400));
      await tester.pumpAndSettle();

      expect(find.text('Discover Hidden Wonders'), findsOneWidget);
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
    });
  });

  group('Authentication & Profile API Flows', () {
    testWidgets('Login handles invalid credentials (401) and duplicate email (422)',
        (WidgetTester tester) async {
      mockState.failNextLoginWith401 = true;
      mockState.failRegisterDuplicateEmail = true;

      await tester.pumpWidget(
        const ProviderScope(
          child: CambodiaTravelApp(),
        ),
      );

      await tester.pump(const Duration(milliseconds: 1400));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();

      final loginFields = find.byType(TextFormField);
      await tester.enterText(loginFields.at(0), 'wrong@cambodia.ai');
      await tester.enterText(loginFields.at(1), 'wrongpass123');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
      await tester.pumpAndSettle();

      expect(find.text('Invalid email or password'), findsOneWidget);

      // Navigate to Register and test 422 duplicate email feedback
      final createAccountFinder = find.text('Create Account');
      await tester.ensureVisible(createAccountFinder);
      await tester.tap(createAccountFinder);
      await tester.pumpAndSettle();
      expect(find.byType(RegisterScreen), findsOneWidget);

      final regFields = find.byType(TextFormField);
      await tester.enterText(regFields.at(0), 'Dara Sok');
      await tester.enterText(regFields.at(1), 'dara@cambodia.ai');
      await tester.enterText(regFields.at(2), 'password123');
      await tester.enterText(regFields.at(3), 'password123');
      final registerBtn = find.widgetWithText(ElevatedButton, 'Create Account');
      await tester.ensureVisible(registerBtn);
      await tester.tap(registerBtn);
      await tester.pumpAndSettle();

      expect(find.text('The email has already been taken.'), findsOneWidget);
    });

    testWidgets('Forgot Password sends request and shows success feedback',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: CambodiaTravelApp(),
        ),
      );

      await tester.pump(const Duration(milliseconds: 1400));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Forgot password?'));
      await tester.pumpAndSettle();
      expect(find.byType(ForgotPasswordScreen), findsOneWidget);

      await tester.enterText(
        find.byType(TextFormField).first,
        'dara@cambodia.ai',
      );
      await tester.tap(find.widgetWithText(ElevatedButton, 'Send Reset Link'));
      await tester.pumpAndSettle();

      expect(
        find.text(
          'Password reset instructions have been sent to your email address.',
        ),
        findsOneWidget,
      );
    });

    testWidgets(
        'Login -> Home -> Profile -> Edit Profile -> Settings (Khmer) -> Logout',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: CambodiaTravelApp(),
        ),
      );

      await tester.pump(const Duration(milliseconds: 1400));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();

      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'bopha@cambodia.ai');
      await tester.enterText(fields.at(1), 'password123');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
      await tester.pumpAndSettle();

      expect(find.text('Welcome to Cambodia'), findsOneWidget);

      // Home -> Profile
      await tester.tap(find.byIcon(Icons.account_circle_outlined));
      await tester.pumpAndSettle();
      expect(find.text('Bopha'), findsOneWidget);
      expect(find.text('bopha@cambodia.ai'), findsOneWidget);

      // Profile -> Edit Profile -> PUT /user/profile
      await tester.tap(find.widgetWithText(ElevatedButton, 'Edit Profile'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).at(0), 'Bopha Meas');
      await tester.tap(find.widgetWithText(ElevatedButton, 'Save Changes'));
      await tester.pumpAndSettle();
      expect(mockState.lastAuthHeader, 'Bearer sanctum_test_token_abc');
      expect(find.text('Your profile has been updated.'), findsWidgets);

      // Back to Profile -> verify updated name
      await tester.tap(find.byIcon(Icons.arrow_back_rounded));
      await tester.pumpAndSettle();
      expect(find.text('Bopha Meas'), findsOneWidget);

      // Profile -> Settings -> Switch language to Khmer
      await tester.tap(find.byIcon(Icons.settings_outlined).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Language'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('ភាសាខ្មែរ (Khmer)'));
      await tester.pumpAndSettle();
      expect(find.text('ការកំណត់'), findsOneWidget);

      // Logout -> POST /logout -> returns to Login
      await tester.tap(find.widgetWithText(OutlinedButton, 'ចាកចេញ'));
      await tester.pumpAndSettle();
      expect(mockState.lastAuthHeader, 'Bearer sanctum_test_token_abc');
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('Guest access navigates to Home and shows guest Profile',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: CambodiaTravelApp(),
        ),
      );

      await tester.pump(const Duration(milliseconds: 1400));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();

      await tester.tap(
        find.widgetWithText(OutlinedButton, 'Continue as Guest'),
      );
      await tester.pumpAndSettle();

      expect(find.text('Welcome to Cambodia'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.account_circle_outlined));
      await tester.pumpAndSettle();

      expect(find.text('Guest Traveler'), findsWidgets);
    });
  });
}
