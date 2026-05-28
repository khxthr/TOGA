import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CadetProfile {
  final String name;
  final String role;
  final String course;
  final String academy;
  final String profileImage;

  CadetProfile({
    required this.name,
    required this.role,
    required this.course,
    required this.academy,
    required this.profileImage,
  });
}

class AuthService {
  // Simulate API/JWT resolution and Session mapping
  static Future<CadetProfile> authenticate() async {
    await Future.delayed(const Duration(seconds: 2));
    
    // In a real app, this would be mapping from a JSON response
    return CadetProfile(
      name: 'Arjun Menon',
      role: 'Cadet',
      course: 'PPL Course',
      academy: 'AIRMAN Flight Academy',
      profileImage: 'https://i.pravatar.cc/150?u=arjun',
    );
  }
}

class AuthNotifier extends StateNotifier<AsyncValue<CadetProfile?>> {
  AuthNotifier() : super(const AsyncValue.data(null)) {
    // Initial check for persisted session
    checkPersistedSession();
  }

  Future<void> checkPersistedSession() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('is_logged_in') ?? false;
    
    if (isLoggedIn) {
      state = const AsyncValue.loading();
      try {
        // Re-authenticate or load from local
        final user = await AuthService.authenticate();
        state = AsyncValue.data(user);
      } catch (e, st) {
        state = AsyncValue.error(e, st);
      }
    }
  }

  Future<void> login() async {
    state = const AsyncValue.loading();
    try {
      // REQUIREMENT 1: Properly await full resolution
      final user = await AuthService.authenticate();

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('is_logged_in', true);
      await prefs.setString('user_name', user.name);

      state = AsyncValue.data(user);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    state = const AsyncValue.data(null);
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<CadetProfile?>>((ref) {
  return AuthNotifier();
});
