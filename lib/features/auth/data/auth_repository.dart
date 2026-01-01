import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/api_constants.dart';
import '../domain/auth_model.dart';

class AuthRepository {
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyUserEmail = 'user_email';
  static const String _keyUserName = 'user_name';

  // Validate email (static check)
  Future<bool> validateEmail(String email) async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate API call
    return email.toLowerCase() == ApiConstants.staticEmail.toLowerCase();
  }

  // Send OTP (dummy - always succeeds for valid email)
  Future<bool> sendOtp(String email) async {
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate API call
    return email.toLowerCase() == ApiConstants.staticEmail.toLowerCase();
  }

  // Verify OTP (static check)
  Future<AuthUser?> verifyOtp(String email, String otp) async {
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate API call
    
    if (email.toLowerCase() == ApiConstants.staticEmail.toLowerCase() &&
        otp == ApiConstants.staticOtp) {
      final user = AuthUser(
        email: email,
        name: 'Embee Packaging',
        isAuthenticated: true,
      );
      
      // Save to local storage
      await _saveUserSession(user);
      
      return user;
    }
    
    return null;
  }

  // Save user session
  Future<void> _saveUserSession(AuthUser user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, true);
    await prefs.setString(_keyUserEmail, user.email);
    await prefs.setString(_keyUserName, user.name);
  }

  // Get saved user session
  Future<AuthUser?> getSavedUser() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool(_keyIsLoggedIn) ?? false;
    
    if (isLoggedIn) {
      final email = prefs.getString(_keyUserEmail) ?? '';
      final name = prefs.getString(_keyUserName) ?? '';
      
      return AuthUser(
        email: email,
        name: name,
        isAuthenticated: true,
      );
    }
    
    return null;
  }

  // Logout
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
