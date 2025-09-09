import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Locket Clone")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => context.push('/opening'),
              child: const Text("Đi tới LoginPage và Registerpage"),
            ),
            // ElevatedButton(
            //   onPressed: () => context.push('/login'),
            //   child: const Text("Đi tới LoginPage"),
            // ),
            // const SizedBox(height: 16),
            // ElevatedButton(
            //   onPressed: () => context.push('/register'),
            //   child: const Text("Đi tới RegisterPage"),
            // ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.push('/setting'),
              child: const Text("Đi tới SettingsPage"),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.push('/chat'),
              child: const Text("Đi tới SettingsPage"),
            ),
          ],
        ),
      ),
    );
  }
}
