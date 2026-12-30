import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

class PasswordHasher {
  static String generateSalt([int length = 16]) {
    final random = Random.secure();
    final bytes = List<int>.generate(length, (_) => random.nextInt(256));
    return base64UrlEncode(bytes);
  }

  static String hash(String password, {String? salt}) {
    final effectiveSalt = salt ?? generateSalt();
    final digest = sha256.convert(utf8.encode('$effectiveSalt:$password'));
    return '$effectiveSalt:${digest.toString()}';
  }

  static bool verify(String password, String storedHash) {
    final parts = storedHash.split(':');
    if (parts.length != 2) return false;
    final salt = parts[0];
    return hash(password, salt: salt) == storedHash;
  }
}
