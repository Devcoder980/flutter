class AuthUser {
  final String email;
  final String name;
  final bool isAuthenticated;

  AuthUser({
    required this.email,
    required this.name,
    this.isAuthenticated = false,
  });

  factory AuthUser.empty() {
    return AuthUser(
      email: '',
      name: '',
      isAuthenticated: false,
    );
  }

  AuthUser copyWith({
    String? email,
    String? name,
    bool? isAuthenticated,
  }) {
    return AuthUser(
      email: email ?? this.email,
      name: name ?? this.name,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

class AuthState {
  final AuthUser? user;
  final bool isLoading;
  final String? error;

  AuthState({
    this.user,
    this.isLoading = false,
    this.error,
  });

  AuthState copyWith({
    AuthUser? user,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}
