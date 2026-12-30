import '../core/utils/validators.dart';
import '../models/user_model.dart';
import '../storage/password_hasher.dart';
import '../storage/user_database.dart';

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
  final UserDatabase _database;

  AuthenticationService({UserDatabase? database})
      : _database = database ?? UserDatabase();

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

      final existingByUsername = await _database.findByUsername(username);
      if (existingByUsername != null) {
        throw const AuthException(
          'An account with this username already exists.',
        );
      }

      final existingByEmail = await _database.findByEmail(email);
      if (existingByEmail != null) {
        throw const AuthException(
          'An account with this email address already exists.',
        );
      }

      final newUser = UserModel(
        name: name.trim(),
        username: username.trim(),
        email: email.trim(),
        phone: phone.trim(),
        password: PasswordHasher.hash(password),
      );

      await _database.insertUser(newUser);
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

      final matchedUser = await _database.findByUsername(username);
      if (matchedUser == null) {
        throw const AuthException('No account found with that username.');
      }

      if (!PasswordHasher.verify(password, matchedUser.password)) {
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
