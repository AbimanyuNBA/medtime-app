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
    apiKey: 'AIzaSyCpcQPrUtahypOyyRQ0TVbSP1uTisT_TPA',
    appId: '1:1078802544816:web:01c8867bd08d723c76e375',
    messagingSenderId: '1078802544816',
    projectId: 'medtime-app-8b8a4',
    authDomain: 'medtime-app-8b8a4.firebaseapp.com',
    storageBucket: 'medtime-app-8b8a4.firebasestorage.app',
    measurementId: 'G-MPQJH7BZMG',
  );
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyD_6pTEyffGwMQdcDSSymxH1ouU37FCVHc',
    appId: '1:631653624243:android:24832f5256efad262543c6',
    messagingSenderId: '631653624243',
    projectId: 'cobafire-46b6c',
    storageBucket: 'cobafire-46b6c.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCpcQPrUtahypOyyRQ0TVbSP1uTisT_TPA',
    appId: '1:1078802544816:web:01c8867bd08d723c76e375',
    messagingSenderId: '1078802544816',
    projectId: 'medtime-app-8b8a4',
    storageBucket: 'medtime-app-8b8a4.firebasestorage.app',
    iosBundleId: 'com.example.medtime',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCpcQPrUtahypOyyRQ0TVbSP1uTisT_TPA',
    appId: '1:1078802544816:web:01c8867bd08d723c76e375',
    messagingSenderId: '1078802544816',
    projectId: 'medtime-app-8b8a4',
    storageBucket: 'medtime-app-8b8a4.firebasestorage.app',
    iosBundleId: 'com.example.medtime',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyCpcQPrUtahypOyyRQ0TVbSP1uTisT_TPA',
    appId: '1:1078802544816:web:01c8867bd08d723c76e375',
    messagingSenderId: '1078802544816',
    projectId: 'medtime-app-8b8a4',
    authDomain: 'medtime-app-8b8a4.firebaseapp.com',
    storageBucket: 'medtime-app-8b8a4.firebasestorage.app',
    measurementId: 'G-MPQJH7BZMG',
  );
}
