import 'package:local_auth/local_auth.dart';

class BiometricService {
  final LocalAuthentication _auth = LocalAuthentication();

  /// Prompts the user for biometric authentication (Fingerprint, Face, or PIN/Password).
  /// Returns [true] if authentication is successful, [false] otherwise.
  Future<bool> authenticate() async {
    try {
      // 1. Check if the device even has biometric hardware or is supported
      final bool canAuthenticateWithBiometrics = await _auth.canCheckBiometrics;
      final bool canAuthenticate = canAuthenticateWithBiometrics || await _auth.isDeviceSupported();

      if (!canAuthenticate) {
        print("Device does not support biometrics.");
        return false;
      }

      // 2. Trigger the native system prompt
      final bool didAuthenticate = await _auth.authenticate(
        localizedReason: 'Please authenticate to export feedback data',
        options: const AuthenticationOptions(
          stickyAuth: true, // Keeps the prompt alive if the app goes to the background momentarily
          biometricOnly: false, // Setting this to false allows them to use their device PIN/Password as a backup
        ),
      );

      return didAuthenticate;
    } catch (e) {
      print('Error during biometric auth: $e');
      return false;
    }
  }
}