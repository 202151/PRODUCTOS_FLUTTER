import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../screens/login_screen.dart';
import '../screens/home_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Mientras se está cargando
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: Color(0xFFe94560),
              ),
            ),
          );
        }

        // Si hay un usuario autenticado, mostrar HomeScreen
        if (snapshot.hasData) {
          return const HomeScreen();
        }

        // Si no hay usuario autenticado, mostrar LoginScreen
        return const LoginScreen();
      },
    );
  }
}