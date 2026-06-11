import 'package:flutter/foundation.dart';

import '../models/app_user.dart';

/// Gère l'état d'authentification (simulé en mémoire).
///
/// Pour la production, branche ici un vrai service d'authentification
/// (Supabase Auth, Firebase Auth, ou ton propre backend).
class AuthProvider extends ChangeNotifier {
  AppUser? _user;

  AppUser? get user => _user;
  bool get isLoggedIn => _user != null;

  Future<bool> login({required String email, required String password}) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (email.isEmpty || password.length < 4) return false;
    _user = AppUser(
      id: 'u1',
      fullName: email.split('@').first,
      email: email,
    );
    notifyListeners();
    return true;
  }

  Future<bool> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (fullName.isEmpty || email.isEmpty || password.length < 4) return false;
    _user = AppUser(id: 'u1', fullName: fullName, email: email);
    notifyListeners();
    return true;
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}
