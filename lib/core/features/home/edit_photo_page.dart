import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/core/constants/colors.dart';
import 'package:locket_clone/core/features/shared/custom_button.dart';
import 'package:locket_clone/core/features/shared/custom_photo_card.dart';

class EditPhotoPage extends StatefulWidget {
  const EditPhotoPage({super.key});

  @override
  State<EditPhotoPage> createState() => _EditPhotoPageState();
}

class _EditPhotoPageState extends State<EditPhotoPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      CustomButton(
                        btnHeight: 40,
                        btnWidth: 40,
                        onPressed: () {},
                        icon: Icons.arrow_back,
                        radius: 20,
                        iconSize: 25,
                      ),
                      const SizedBox(height: 10),
                      CustomButton(
                        btnHeight: 40,
                        btnWidth: 40,
                        radius: 20,
                        onPressed: () {},
                        icon: Icons.arrow_forward,
                        iconSize: 25,
                      ),
                      const SizedBox(height: 10),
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
          ),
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
