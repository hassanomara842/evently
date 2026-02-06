import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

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
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyB8Rc7HljKcPuVoaI1yrYAJdTvKYcjsH28',
    appId: '1:507872470992:web:8b11ec87eaafaaf12e7bd5',
    messagingSenderId: '507872470992',
    projectId: 'myapplication-24c2e935',
    authDomain: 'myapplication-24c2e935.firebaseapp.com',
    storageBucket: 'myapplication-24c2e935.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCAS_m9VW1iQxyQQAOC1phY5fm--VVnPPc',
    appId: '1:507872470992:android:fca9b306326d7d7e2e7bd5',
    messagingSenderId: '507872470992',
    projectId: 'myapplication-24c2e935',
    storageBucket: 'myapplication-24c2e935.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCBIylavMwvqxqUIpHGnsNcENgYu-JDRUY',
    appId: '1:507872470992:ios:50489e55414ae5032e7bd5',
    messagingSenderId: '507872470992',
    projectId: 'myapplication-24c2e935',
    storageBucket: 'myapplication-24c2e935.firebasestorage.app',
    iosBundleId: 'com.example.evently',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCBIylavMwvqxqUIpHGnsNcENgYu-JDRUY',
    appId: '1:507872470992:ios:50489e55414ae5032e7bd5',
    messagingSenderId: '507872470992',
    projectId: 'myapplication-24c2e935',
    storageBucket: 'myapplication-24c2e935.firebasestorage.app',
    iosBundleId: 'com.example.evently',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyB8Rc7HljKcPuVoaI1yrYAJdTvKYcjsH28',
    appId: '1:507872470992:web:134e24c7ffdf07b92e7bd5',
    messagingSenderId: '507872470992',
    projectId: 'myapplication-24c2e935',
    authDomain: 'myapplication-24c2e935.firebaseapp.com',
    storageBucket: 'myapplication-24c2e935.firebasestorage.app',
  );
}
