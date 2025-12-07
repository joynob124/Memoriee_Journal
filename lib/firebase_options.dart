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
    apiKey: 'AIzaSyDH_zcQ0NVZBDbwWUMFXhCfMmZeBg7Z_PQ',
    appId: '1:647904823356:web:0b79e816fb7dfacf445b39',
    messagingSenderId: '647904823356',
    projectId: 'memory-jar-app-50b62',
    authDomain: 'memory-jar-app-50b62.firebaseapp.com',
    storageBucket: 'memory-jar-app-50b62.firebasestorage.app',
    measurementId: 'G-LR6CL6HTHS',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDb7Ejrdl2dAJSnh2TL47o-oEJ3Kx6UY7A',
    appId: '1:647904823356:android:6473e9d9f021d328445b39',
    messagingSenderId: '647904823356',
    projectId: 'memory-jar-app-50b62',
    storageBucket: 'memory-jar-app-50b62.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDbnq4V47QTFQtByn20vFtdAUoIEnw_Vxo',
    appId: '1:647904823356:ios:e541789421b17844445b39',
    messagingSenderId: '647904823356',
    projectId: 'memory-jar-app-50b62',
    storageBucket: 'memory-jar-app-50b62.firebasestorage.app',
    iosBundleId: 'com.example.memoryJar',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDbnq4V47QTFQtByn20vFtdAUoIEnw_Vxo',
    appId: '1:647904823356:ios:e541789421b17844445b39',
    messagingSenderId: '647904823356',
    projectId: 'memory-jar-app-50b62',
    storageBucket: 'memory-jar-app-50b62.firebasestorage.app',
    iosBundleId: 'com.example.memoryJar',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDH_zcQ0NVZBDbwWUMFXhCfMmZeBg7Z_PQ',
    appId: '1:647904823356:web:a9c8ca490638a57f445b39',
    messagingSenderId: '647904823356',
    projectId: 'memory-jar-app-50b62',
    authDomain: 'memory-jar-app-50b62.firebaseapp.com',
    storageBucket: 'memory-jar-app-50b62.firebasestorage.app',
    measurementId: 'G-F7YXR44X9Y',
  );
}
