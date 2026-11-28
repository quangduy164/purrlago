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
            defaultValue: '149294632616',
          ),
          projectId: 'meow-shelter-428db',
          authDomain: 'meow-shelter-428db.firebaseapp.com',
          storageBucket: 'meow-shelter-428db.firebasestorage.app',
        );
}
