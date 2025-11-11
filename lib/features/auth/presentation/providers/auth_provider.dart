import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_provider.g.dart';

enum UserRole { guest, user, teacher, admin }

class User {
  final String name;
  final UserRole role;
  User(this.name, this.role);
}

@riverpod
class Auth extends _$Auth {
  @override
  User? build() {
    return null;
  }

  void login(String name, UserRole role) {
    state = User(name, role);
  }

  void logout() {
    state = null;
  }

  bool get isLoggedIn => state != null;
  bool get isAdmin => state?.role == UserRole.admin;
  bool get isUser => state?.role == UserRole.user;

}