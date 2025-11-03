import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
// import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/presentation/others/about/views/widgets/about_Item.dart';
// import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';
// import 'package:locket_clone/app/presentation/shared/custom_button.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    // final color = AppThemes.colors(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.goNamed('setting');
            }
          },
          icon: Icon(Icons.close),
        ),
        centerTitle: true,
        title: Text('ABOUT', style: AppFonts.style.headlineSmall),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          children: [
            Center(
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Icon(
                      Icons.favorite,
                      color: const Color.fromARGB(255, 118, 87, 76),
                      size: 70,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Locket Clone',
                    style: AppFonts.style.headlineLarge
                        .normal(context)
                        .primary(context),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Version: 1.0.0',
                    style: AppFonts.style.titleLarge.normal(context).bold(),
                  ),
                  Text(
                    'Tác giả/Nhà phát triển: CloseUp Team',
                    style: AppFonts.style.titleLarge.normal(context).bold(),
                  ),
                  Text(
                    'Hệ điều hành: Android 14',
                    style: AppFonts.style.titleLarge.normal(context).bold(),
                  ),
                  Text(
                    'Email hỗ trợ : support@gmail.com',
                    style: AppFonts.style.titleLarge
                        .normal(context)
                        .variant(context),
                  ),
                  Text(
                    'Copyright © 2025',
                    style: AppFonts.style.titleLarge
                        .normal(context)
                        .variant(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            AboutItem(
              icon: Icons.lock_outline,
              onTap: () {
                context.goNamed('privacy_policy');
              },
              title: 'CHÍNH SÁCH BẢO MẬT',
            ),
            const SizedBox(height: 10),
            AboutItem(
              icon: Icons.description_outlined,
              onTap: () {
                context.goNamed('terms_of_use');
              },
              title: 'ĐIỀU KHOẢN SỬ DỤNG',
            ),
            const SizedBox(height: 10),
            AboutItem(
              icon: Icons.code_outlined,
              onTap: () {
                context.goNamed('open_source_licenses');
              },
              title: 'GIẤY PHÉP MÃ NGUỒN MỞ',
            ),
          ],
        ),
      ),
    );
  }
}
