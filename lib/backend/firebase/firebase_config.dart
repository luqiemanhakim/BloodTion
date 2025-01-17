import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: const FirebaseOptions(
            apiKey: "AIzaSyCmAC2_egRKTOP_L3Sztxi_jNRFgLm3HNo",
            authDomain: "bloodtion-c312b.firebaseapp.com",
            projectId: "bloodtion-c312b",
            storageBucket: "bloodtion-c312b.firebasestorage.app",
            messagingSenderId: "226742637126",
            appId: "1:226742637126:web:4ea4b224795d4139e6f047",
            measurementId: "G-KWJFC66SY3"));
  } else {
    await Firebase.initializeApp();
  }
}
