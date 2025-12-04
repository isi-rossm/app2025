import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/fitness_classes_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDjlttmoFD5X6yqoQ7fQ5Vd43eunCFKsvg",
      authDomain: "appmov-2025.firebaseapp.com",
      projectId: "appmov-2025",
      storageBucket: "appmov-2025.appspot.com",
      messagingSenderId: "255454660423",
      appId: "1:255454660423:android:08ab3b069f671200d3ae62",
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const FitnessClassesScreen(),
    );
  }
}
