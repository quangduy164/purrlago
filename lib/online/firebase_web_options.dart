import 'package:firebase_core/firebase_core.dart';

/// Client configuration from the Firebase Web app, supplied at build time.
/// Android continues to use google-services.json.
abstract final class FirebaseWebOptions {
  static const _apiKey = String.fromEnvironment('FIREBASE_API_KEY');
  static const _appId = String.fromEnvironment('FIREBASE_APP_ID');

  static FirebaseOptions? get current => _apiKey.isEmpty || _appId.isEmpty
      ? null
      : const FirebaseOptions(
          apiKey: _apiKey,
          appId: _appId,
          messagingSenderId: String.fromEnvironment(
            'FIREBASE_MESSAGING_SENDER_ID',
            defaultValue: '389225349018',
          ),
          projectId: 'purrlago',
          authDomain: 'purrlago.firebaseapp.com',
          storageBucket: 'purrlago.firebasestorage.app',
          measurementId: String.fromEnvironment('FIREBASE_MEASUREMENT_ID',
              defaultValue: 'G-NY8ZW84X7J'),
        );
}
