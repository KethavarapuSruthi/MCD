import 'package:flutter/foundation.dart';
import 'package:local_auth/local_auth.dart';

class BiometricService {
  final LocalAuthentication _auth = LocalAuthentication();

  /// True if the phone can authenticate with a biometric OR its PIN/pattern/password.
  Future<bool> isAvailable() async {
    try {
      return await _auth.isDeviceSupported();
    } catch (e) {
      debugPrint('Availability error: $e');
      return false;
    }
  }

  /// True only if the user passed the prompt (fingerprint or phone PIN).
  Future<bool> authenticate() async {
    try {
      return await _auth.authenticate(
        localizedReason: 'Authenticate to access your account',
        // biometricOnly removed, so the phone's PIN/pattern is allowed as fallback
      );
    } catch (e) {
      debugPrint('Auth error: $e'); // cancelled, locked out, no screen lock, etc.
      return false;
    }
  }

  Future<List<BiometricType>> availableTypes() async {
  try {
    return await _auth.getAvailableBiometrics();
  } catch (e) {
    debugPrint('Types error: $e');
    return [];
  }
}
}

