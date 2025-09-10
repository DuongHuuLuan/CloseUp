import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../shared/custom_button.dart';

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
            const SizedBox(height: 16),
            CustomButton(
              onPressed: () {},
              btnHeight: 50,
              btnWidth: 50, 
              iconSize: 30,
              icon: Icons.heart_broken,
              iconColor: Colors.black,
              btnColor: Colors.amber,
            ),
            const SizedBox(height: 16),
            CustomButton(
              onPressed: () {},
              btnHeight: 50,
              btnWidth: 50, 
              radius: 20,
              imageWidth: 35,
              imageHeight: 35,
              imagePath: "assets/images/test.png",
            ),
            const SizedBox(height: 16),
            CustomButton(
              onPressed: () {},
              btnHeight: 50,
              btnWidth: 100, 
              radius: 20,
              label: "Lick Me",
              labelColor: Colors.purple
            ),
          ],
        ),
      ),
    );
  }
}
