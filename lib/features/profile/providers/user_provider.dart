import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cambodia_travel_ai_mobile/features/authentication/providers/auth_provider.dart';
import 'package:cambodia_travel_ai_mobile/models/user.dart';

/// Exposes the currently authenticated [User], or null when unauthenticated/guest.
final userProvider = Provider<User?>((ref) {
  return ref.watch(authProvider).user;
});
