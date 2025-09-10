import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../shared/custom_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
  automaticallyImplyLeading: false, // bỏ nút back mặc định
  title: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween, 
    children: [
      CustomButton(
        btnHeight: 40,
        btnWidth: 40,
        radius: 20,
        icon: Icons.person,
        iconSize: 24,
        onPressed: () {
          context.push('/setting');
        },
      ),
      CustomButton(
        btnHeight: 40,
        btnWidth: 120,
        radius: 20,
        label: "x Friends",
        icon: Icons.child_friendly,
        iconSize: 24,
        onPressed: () {
          context.push('/friend');
        },
      ),
      CustomButton(
        btnHeight: 40,
        btnWidth: 40,
        radius: 20,
        icon: Icons.message,
        iconSize: 24,
        onPressed: () {
          context.push('/chat');
        },
      ),
    ],
  ),
  centerTitle: true,
),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => context.push('/opening'),
              child: const Text("Đi tới LoginPage và Registerpage"),
            ),
            const SizedBox(height: 16),
           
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
