import 'package:flutter/material.dart';
import '../data/auth_repository.dart';
import '../domain/auth_model.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository _repository = AuthRepository();
  AuthState _state = AuthState();

  AuthState get state => _state;
  AuthUser? get user => _state.user;
  bool get isAuthenticated => _state.user?.isAuthenticated ?? false;

  // Initialize - check for saved session
  Future<void> initialize() async {
    _state = _state.copyWith(isLoading: true);
    notifyListeners();

    try {
      final savedUser = await _repository.getSavedUser();
      _state = AuthState(user: savedUser, isLoading: false);
    } catch (e) {
      _state = AuthState(isLoading: false, error: e.toString());
    }
    
    notifyListeners();
  }

  // Login with email
  Future<bool> loginWithEmail(String email) async {
    _state = _state.copyWith(isLoading: true, error: null);
    notifyListeners();

    try {
      final isValid = await _repository.validateEmail(email);
      
      if (isValid) {
        final otpSent = await _repository.sendOtp(email);
        _state = _state.copyWith(isLoading: false);
        notifyListeners();
        return otpSent;
      } else {
        _state = _state.copyWith(
          isLoading: false,
          error: 'Invalid email address',
        );
        notifyListeners();
        return false;
      }
    } catch (e) {
      _state = _state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      notifyListeners();
      return false;
    }
  }

  // Verify OTP
  Future<bool> verifyOtp(String email, String otp) async {
    _state = _state.copyWith(isLoading: true, error: null);
    notifyListeners();

    try {
      final user = await _repository.verifyOtp(email, otp);
      
      if (user != null) {
        _state = AuthState(user: user, isLoading: false);
        notifyListeners();
        return true;
      } else {
        _state = _state.copyWith(
          isLoading: false,
          error: 'Invalid OTP',
        );
        notifyListeners();
        return false;
      }
    } catch (e) {
      _state = _state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      notifyListeners();
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    await _repository.logout();
    _state = AuthState();
    notifyListeners();
  }
}
