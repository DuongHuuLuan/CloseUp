import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/presentation/others/about/views/widgets/about_Item.dart';
import 'package:locket_clone/app/presentation/others/about/views/widgets/open_source_licenses_page.dart';
import 'package:locket_clone/app/presentation/others/about/views/widgets/privacy_policy_page.dart';
import 'package:locket_clone/app/presentation/others/about/views/widgets/terms_of_use_page.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            return Navigator.pop(context);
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
            AboutItem(
              icon: Icons.lock_outline,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PrivacyPolicyPage()),
              ),
              title: 'CHÍNH SÁCH BẢO MẬT',
            ),
            const SizedBox(height: 10),
            AboutItem(
              icon: Icons.description_outlined,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TermsOfUsePage()),
              ),
              title: 'ĐIỀU KHOẢN SỬ DỤNG',
            ),
            const SizedBox(height: 10),
            AboutItem(
              icon: Icons.code_outlined,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => OpenSourceLicensesPage(),
                ),
              ),
              title: 'GIẤY PHÉP MÃ NGUỒN MỞ',
            ),
          ],
        ),
      ),
    );
  }
}
