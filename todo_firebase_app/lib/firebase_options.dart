import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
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
    apiKey: 'AIzaSyAbx-yujiEVrKmFoDZz55hUyYtnfdeZHb8',
    appId: '1:219703956229:web:8f81c9a6a0fcf875c05d6c',
    messagingSenderId: '219703956229',
    projectId: 'todolistapp-db8f8',
    authDomain: 'todolistapp-db8f8.firebaseapp.com',
    storageBucket: 'todolistapp-db8f8.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAQmrKnzRexoZSma6OEofK29cL_ryMRQ48',
    appId: '1:219703956229:android:a5f1669318ac4258c05d6c',
    messagingSenderId: '219703956229',
    projectId: 'todolistapp-db8f8',
    storageBucket: 'todolistapp-db8f8.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAp22sSqjQfdTFCd44Sv_3CX4qAnq-CXV4',
    appId: '1:219703956229:ios:706cb4a229b791bac05d6c',
    messagingSenderId: '219703956229',
    projectId: 'todolistapp-db8f8',
    storageBucket: 'todolistapp-db8f8.firebasestorage.app',
    iosBundleId: 'com.example.todoFirebaseApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyAp22sSqjQfdTFCd44Sv_3CX4qAnq-CXV4',
    appId: '1:219703956229:ios:706cb4a229b791bac05d6c',
    messagingSenderId: '219703956229',
    projectId: 'todolistapp-db8f8',
    storageBucket: 'todolistapp-db8f8.firebasestorage.app',
    iosBundleId: 'com.example.todoFirebaseApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAbx-yujiEVrKmFoDZz55hUyYtnfdeZHb8',
    appId: '1:219703956229:web:5812d314ab7a651fc05d6c',
    messagingSenderId: '219703956229',
    projectId: 'todolistapp-db8f8',
    authDomain: 'todolistapp-db8f8.firebaseapp.com',
    storageBucket: 'todolistapp-db8f8.firebasestorage.app',
  );

}