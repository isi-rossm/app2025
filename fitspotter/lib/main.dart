import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:fitspotter/screens/splash_screen.dart'; // Importa el archivo splashscreen.dart
// import 'package:fitspotter/screens/inicio_screen.dart';
import 'package:fitspotter/screens/login_screen.dart';
//import 'package:fitspotter/screens/main_nav_screen.dart'; // Importa MainNavScreen
import 'package:fitspotter/theme/theme.dart'; // Importa el tema
//import 'package:fitspotter/main.dart';  // Para HomeScreen
import 'package:fitspotter/screens/productos_screen.dart';  // Para HomeScreen
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  

   try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyDjlttmoFD5X6yqoQ7fQ5Vd43eunCFKsvg",
        authDomain: "appmov-2025.firebaseapp.com",
        projectId: "appmov-2025",
        storageBucket: "appmov-2025.firebasestorage.app",
        messagingSenderId: "255454660423",
        appId: "1:255454660423:web:b49e60430122d722d3ae62"
      ),
    );
   } on FirebaseException catch (e) {
    // Si la app ya estaba inicializada, ignora el error
    if (e.code != 'duplicate-app') rethrow;
    }


  runApp(const MainApp());
}
   

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:false,
      theme: AppTheme.lightTheme, // Usa el tema claro
      darkTheme: AppTheme.darkTheme, // Usa el tema oscuro
      themeMode: ThemeMode.system, // Cambia según la configuración del sistema
      home: const SplashScreen(), // La primera pantalla será el SplashScreen
    );
  } 
}

// Aquí tienes la pantalla que será el home después del splash
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

    void _signOut(BuildContext context) async {
    await GoogleSignIn.instance.signOut();
    await FirebaseAuth.instance.signOut();

    Navigator.pushReplacement(
      // ignore: use_build_context_synchronously
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Color.fromARGB(255, 0, 0, 0)),

            onPressed: () => _signOut(context),
          ),
        ],
      ),
      body: const ProductsScreen(),
      
    );
  }
}

  // @override
  // Widget build(BuildContext context) {
  //   //return const ChatsScreen(); // Usa el ChatsScreen en lugar de la lista
  // }