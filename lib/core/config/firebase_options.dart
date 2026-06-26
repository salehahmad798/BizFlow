import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

import 'app_config.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBY0y5EXixKP12Y72kaAuRJW3RRQoOy4g4',
    appId: '1:142836608229:web:bizflow-web',
    messagingSenderId: '142836608229',
    projectId: 'bizflow-23569',
    authDomain: 'bizflow-23569.firebaseapp.com',
    storageBucket: 'bizflow-23569.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBY0y5EXixKP12Y72kaAuRJW3RRQoOy4g4',
    appId: '1:142836608229:android:355eb34970cb8c3fcdf80c',
    messagingSenderId: '142836608229',
    projectId: 'bizflow-23569',
    storageBucket: 'bizflow-23569.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBY0y5EXixKP12Y72kaAuRJW3RRQoOy4g4',
    appId: '1:142836608229:ios:bizflow-ios',
    messagingSenderId: '142836608229',
    projectId: 'bizflow-23569',
    storageBucket: 'bizflow-23569.firebasestorage.app',
    iosBundleId: 'com.example.BizFlow',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBY0y5EXixKP12Y72kaAuRJW3RRQoOy4g4',
    appId: '1:142836608229:ios:bizflow-macos',
    messagingSenderId: '142836608229',
    projectId: 'bizflow-23569',
    storageBucket: 'bizflow-23569.firebasestorage.app',
    iosBundleId: 'com.example.BizFlow',
  );

  static void configureEnvironment(AppEnvironment env) {
    AppConfig.environment = env;
  }
}
