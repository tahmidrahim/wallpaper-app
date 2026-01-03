import 'package:flutter/material.dart';
import 'package:wallpaper_app/gradientColor.dart';
import 'package:wallpaper_app/pages/Main_Page/main_page.dart';
import 'package:wallpaper_app/screens/login_screen.dart';
import 'package:wallpaper_app/screens/registration_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 200),

            // Register Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RegisterScreen()),
                  );
                },
                child: const Text("Register"),
              ),
            ),

            const SizedBox(height: 10),

            // Login Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
                child: const Text("Login"),
              ),
            ),

            const SizedBox(height: 50),

            // Continue as Guest
            InkWell(
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MainPage(userName: "Guest"),
                  ),
                  (route) => false,
                );
              },
              child: GradientText(
                'Continue to App',
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
                gradient: LinearGradient(
                  colors: [Colors.white70, Colors.teal.shade900],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
