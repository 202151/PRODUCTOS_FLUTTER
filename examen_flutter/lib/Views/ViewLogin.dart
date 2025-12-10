import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class ViewLogin extends StatefulWidget {
  const ViewLogin({super.key});

  @override
  State<ViewLogin> createState() => _ViewLoginState();
}

class _ViewLoginState extends State<ViewLogin> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final auth = AuthService();
  String errorMessage = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Correo"),
            ),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(labelText: "Contraseña"),
            ),
            SizedBox(height: 15),
            Text(errorMessage, style: TextStyle(color: Colors.red)),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: () async {
                try {
                  final user = await auth.signInWithEmailPassword(
                    email: emailController.text,
                    password: passwordController.text,
                  );
                  if (user != null && context.mounted) {
                    Navigator.pushReplacementNamed(context, '/');
                  }
                } catch (e) {
                  setState(() => errorMessage = "Credenciales incorrectas");
                }
              },
              child: Text("Iniciar sesión"),
            )
          ],
        ),
      ),
    );
  }
}