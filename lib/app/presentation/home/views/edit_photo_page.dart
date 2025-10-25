import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/colors.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:locket_clone/app/presentation/shared/custom_photo_card.dart';

class EditPhotoPage extends StatelessWidget {
  const EditPhotoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CustomButton(
                  btnHeight: 40,
                  btnWidth: 40,
                  onPressed: () {},
                  icon: Icons.rotate_left,
                  radius: 20,
                  iconSize: 25,
                ),
                const SizedBox(width: 10),
                CustomButton(
                  btnHeight: 40,
                  btnWidth: 40,
                  radius: 20,
                  onPressed: () {},
                  icon: Icons.rotate_right,
                  iconSize: 25,
                ),
              ],
            ),

            Row(
              children: [
                CustomButton(
                  btnHeight: 40,
                  btnWidth: 40,
                  radius: 20,
                  onPressed: () {
                    context.push('/');
                  },
                  icon: Icons.arrow_back,
                  iconSize: 25,
                ),
                const SizedBox(width: 10),
                CustomButton(
                  btnHeight: 40,
                  btnWidth: 40,
                  radius: 20,
                  onPressed: () {},
                  icon: Icons.save,
                  iconSize: 25,
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Center(
              child: Column(
                children: [
                  CustomPhotoCard(
                    imagePath: 'assets/images/test.png',
                    height: 330,
                    width: 330,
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
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            CustomButton(
              btnHeight: 50,
              btnWidth: 50,
              icon: Icons.crop_rotate,
              iconSize: 25,
              onPressed: () {},
            ),
            CustomButton(
              btnHeight: 50,
              btnWidth: 50,
              icon: Icons.opacity,
              iconSize: 25,
              onPressed: () {},
            ),
            CustomButton(
              btnHeight: 50,
              btnWidth: 50,
              icon: Icons.wb_sunny,
              iconSize: 25,
              onPressed: () {},
            ),
            CustomButton(
              btnHeight: 50,
              btnWidth: 50,
              icon: Icons.emoji_emotions,
              iconSize: 25,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
