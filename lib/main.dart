import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:orderx/login.dart';
import 'package:orderx/home.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OrderX',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SplashDecider(),
    );
  }
}

// Widget to decide whether to show Login or Home page
class SplashDecider extends StatelessWidget {
  const SplashDecider({super.key});

  @override
  Widget build(BuildContext context) {
    // Check current user
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null && user.emailVerified) {
      // User is logged in and email is verified
      return const HomePage();
    } else {
      // No user logged in
      return const LoginPage();
    }
  }
}
