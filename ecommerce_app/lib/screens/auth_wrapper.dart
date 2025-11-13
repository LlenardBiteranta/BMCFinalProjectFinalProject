import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:ecommerce_app/screens/home_screen.dart';
import 'package:ecommerce_app/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart';

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  @override
  void initState() {
    super.initState();
    // This is now the official start of the app's logic.
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Initialize the CartProvider listener here, safely.
    // We use context.read because we are in a function and don't need to rebuild.
    context.read<CartProvider>().initializeAuthListener();

    // Now that everything is ready, remove the splash screen.
    FlutterNativeSplash.remove();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // While waiting for auth state, keep showing a blank scaffold.
          // The splash screen is still visible at this point.
          return const Scaffold(
            backgroundColor: Colors.white, // Or your theme's background color
          );
        }

        if (snapshot.hasData) {
          return const HomeScreen();
        }

        return const LoginScreen();
      },
    );
  }
}
