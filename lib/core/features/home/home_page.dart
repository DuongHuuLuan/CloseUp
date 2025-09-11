import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/core/constants/colors.dart';
import '../shared/custom_button.dart';
import '../shared/custom_photo_card.dart';
import 'package:locket_clone/core/constants/app_theme.dart';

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
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomPhotoCard(
              imagePath: 'assets/images/test.png',
              height: 300,
              width: 300,
              borderRadius: 30,
              overlay: CustomButton(
                label: 'Tung tung tung sahurrrr',
                icon: Icons.agriculture,
                btnWidth: 200,
                btnHeight: 30,
                btnColor: AppColors.secondary,
                onPressed: () {},
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CustomButton(
                    icon: Icons.flash_on,
                    iconSize: 30,
                    iconColor: AppColors.primary,
                    btnWidth: 70,
                    btnHeight: 70,
                  ),
                  CustomButton(
                    icon: Icons.camera_alt,
                    iconSize: 30,
                    iconColor: AppColors.primary,
                    btnWidth: 70,
                    btnHeight: 70,
                  ),
                  CustomButton(
                    icon: Icons.flip_camera_android,
                    iconSize: 30,
                    iconColor: AppColors.primary,
                    btnWidth: 70,
                    btnHeight: 70,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomButton(
                  label: 'x',
                  btnWidth: 30,
                  btnHeight: 30,
                  labelColor: AppColors.primary,
                ),
                const SizedBox(width: 7),
                Text('History'),
              ],
            ),
            ElevatedButton(
              onPressed: () {
                context.push('/editphoto');
              },
              child: Text('Edit'),
            ),
            Icon(Icons.expand_more, size: 25),
            // ElevatedButton(
            //   onPressed: () => context.push('/opening'),
            //   child: const Text("Đi tới LoginPage và Registerpage"),
            // ),
          ],
        ),
      ),
    );
  }
}
