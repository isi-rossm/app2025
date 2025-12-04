import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fitspotter/screens/login_screen.dart'; 
import 'package:fitspotter/screens/main_nav_screen.dart'; 
import 'package:fitspotter/theme/theme.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double opacity = 1.0;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      setState(() => opacity = 0.0);

      Future.delayed(const Duration(milliseconds: 500), () {
        final user = FirebaseAuth.instance.currentUser;

        if (user != null) {
          // ya loged in → a inicio
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const MainNavScreen()),
          );
        } else {
          // no logged in → a login
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).extension<CustomColors>()!.celestebaby,
      //backgroundColor: const Color(0xFFb9e9fa), //#b9e9fa (celeste del logo)
      body: Center(
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 500),
          opacity: opacity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image(
                image: AssetImage('assets/images/logo.png'),
                width: 400,
                height: 400,
              ),
              // Text(
              //   'Soy el Splashscreen',
              //   style: TextStyle(
              //     fontSize: 24,
              //     color: Theme.of(context).colorScheme.onPrimary,
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
