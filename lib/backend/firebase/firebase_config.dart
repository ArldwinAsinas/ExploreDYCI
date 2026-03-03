import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyA5Sue28C_ZgRLgi_wIC-580vHjQu-q8TI",
            authDomain: "journal-app-s6a2sm.firebaseapp.com",
            projectId: "journal-app-s6a2sm",
            storageBucket: "journal-app-s6a2sm.firebasestorage.app",
            messagingSenderId: "149103065370",
            appId: "1:149103065370:web:b4016eaba10799ff9554a3",
            measurementId: "G-6K3KVQTKQE"));
  } else {
    await Firebase.initializeApp();
  }
}
