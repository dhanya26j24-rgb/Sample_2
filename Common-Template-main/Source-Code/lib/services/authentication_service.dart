import '../core/utils/validators.dart';
import '../models/user_model.dart';
import '../storage/local_storage_service.dart';

class AuthException implements Exception {
  final String message;

  const AuthException(this.message);

  @override
  String toString() => message;
}

class AuthResult {
  final bool success;
  final String message;
  final UserModel? user;

  const AuthResult._({
    required this.success,
    required this.message,
    this.user,
  });

  factory AuthResult.ok(UserModel user, String message) {
    return AuthResult._(success: true, message: message, user: user);
  }

  factory AuthResult.failure(String message) {
    return AuthResult._(success: false, message: message);
  }
}

class AuthenticationService {
  static const String _usersKey = 'scheduva_registered_users';

  final LocalStorageService _storage;

  AuthenticationService({LocalStorageService? storage})
      : _storage = storage ?? LocalStorageService();

  Future<List<UserModel>> _loadUsers() async {
    final raw = await _storage.readStringList(_usersKey);
    return raw.map(UserModel.fromJson).toList();
  }

  Future<void> _saveUsers(List<UserModel> users) async {
    await _storage.writeStringList(
      _usersKey,
      users.map((u) => u.toJson()).toList(),
    );
  }

  Future<AuthResult> register({
    required String name,
    required String username,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final error = Validators.name(name) ??
          Validators.username(username) ??
          Validators.email(email) ??
          Validators.phone(phone) ??
          Validators.password(password) ??
          Validators.confirmPassword(confirmPassword, password);
      if (error != null) {
        throw AuthException(error);
      }

      final users = await _loadUsers();
      final normalizedUsername = username.trim().toLowerCase();
      final normalizedEmail = email.trim().toLowerCase();

      final duplicateUsername = users.any(
        (u) => u.username.toLowerCase() == normalizedUsername,
      );
      if (duplicateUsername) {
        throw const AuthException(
          'An account with this username already exists.',
        );
      }

      final duplicateEmail = users.any(
        (u) => u.email.toLowerCase() == normalizedEmail,
      );
      if (duplicateEmail) {
        throw const AuthException(
          'An account with this email address already exists.',
        );
      }

      final newUser = UserModel(
        name: name.trim(),
        username: username.trim(),
        email: email.trim(),
        phone: phone.trim(),
        password: password,
      );

      await _saveUsers([...users, newUser]);
      return AuthResult.ok(newUser, 'Account created successfully.');
    } on AuthException catch (e) {
      return AuthResult.failure(e.message);
    } catch (_) {
      return AuthResult.failure(
        'Unable to complete registration. Please try again.',
      );
    }
  }

  Future<AuthResult> login({
    required String username,
    required String password,
  }) async {
    try {
      final error =
          Validators.username(username) ?? Validators.password(password);
      if (error != null) {
        throw AuthException(error);
      }

      final users = await _loadUsers();
      final normalizedUsername = username.trim().toLowerCase();

      UserModel? matchedUser;
      for (final user in users) {
        if (user.username.toLowerCase() == normalizedUsername) {
          matchedUser = user;
          break;
        }
      }

      if (matchedUser == null) {
        throw const AuthException('No account found with that username.');
      }

      if (matchedUser.password != password) {
        throw const AuthException('Incorrect password. Please try again.');
      }

      return AuthResult.ok(matchedUser, 'Signed in successfully.');
    } on AuthException catch (e) {
      return AuthResult.failure(e.message);
    } catch (_) {
      return AuthResult.failure('Unable to sign in. Please try again.');
    }
  }
}
