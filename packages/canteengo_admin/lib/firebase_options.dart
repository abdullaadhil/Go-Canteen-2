// Dummy firebase_options.dart
// This will be overwritten when you run `flutterfire configure`.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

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
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError('Linux not supported');
      default:
        throw UnsupportedError('Unsupported platform');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBkntzr4RPwTleTxmcBffY8qyOGvD877pE',
    appId: '1:162808688594:web:4c51cce89c91629f36220b',
    messagingSenderId: '162808688594',
    projectId: 'go-canteen-9c673',
    authDomain: 'go-canteen-9c673.firebaseapp.com',
    storageBucket: 'go-canteen-9c673.firebasestorage.app',
    measurementId: 'G-D30SGK07V0',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyB_wz4Rp-U0qGSiQbZ7IFFcqBY4TU6k9ow',
    appId: '1:162808688594:android:800131af29aa72e736220b',
    messagingSenderId: '162808688594',
    projectId: 'go-canteen-9c673',
    storageBucket: 'go-canteen-9c673.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDwtTJYIG7hdd4OA-H-1hAq_DH6yhQYWfc',
    appId: '1:162808688594:ios:051d5a94ad23e94a36220b',
    messagingSenderId: '162808688594',
    projectId: 'go-canteen-9c673',
    storageBucket: 'go-canteen-9c673.firebasestorage.app',
    iosBundleId: 'com.example.canteengoStudent',
  );
  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDwtTJYIG7hdd4OA-H-1hAq_DH6yhQYWfc',
    appId: '1:162808688594:ios:051d5a94ad23e94a36220b',
    messagingSenderId: '162808688594',
    projectId: 'go-canteen-9c673',
    storageBucket: 'go-canteen-9c673.firebasestorage.app',
    iosBundleId: 'com.example.canteengoStudent',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyBkntzr4RPwTleTxmcBffY8qyOGvD877pE',
    appId: '1:162808688594:web:1b00898356ca568b36220b',
    messagingSenderId: '162808688594',
    projectId: 'go-canteen-9c673',
    authDomain: 'go-canteen-9c673.firebaseapp.com',
    storageBucket: 'go-canteen-9c673.firebasestorage.app',
    measurementId: 'G-T7PZ3H5QSJ',
  );
}
