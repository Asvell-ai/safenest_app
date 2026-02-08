import 'package:flutter/material.dart';
import 'package:safenest/screens/onboarding/passwords.dart';
import 'package:safenest/screens/onboarding/sms.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/home_screen.dart'; 

void main() {
  runApp(const SafeNestApp());
}

class SafeNestApp extends StatelessWidget {
  const SafeNestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SafeNest',
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xff111315),
        useMaterial3: true
      ),
      initialRoute: '/',
      routes: {
        '/': (context) =>  SplashScreen(),
        '/onboarding': (context) =>  OnboardingScreen(),
        '/home': (context) =>  HomeScreen(),
        '/getsms': (context) =>  SmsCodeScreen(),
        '/setpassword': (context) =>  SetPassword(),
      },
    );
  }
}
