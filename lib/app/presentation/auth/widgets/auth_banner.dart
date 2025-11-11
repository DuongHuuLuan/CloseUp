import 'package:flutter/material.dart';
// import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';

class AppBanner extends StatelessWidget {
  const AppBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset('assets/icon/icon.png', fit: BoxFit.cover),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'CloseUp',
                style: AppFonts.style.headlineLarge.normal(context).bold(),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Ảnh trực tiếp từ bạn bè,\nngay trên màn hình chính',
            style: AppFonts.style.headlineSmall.variant(context).bold(),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
