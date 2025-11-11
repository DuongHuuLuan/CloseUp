import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/presentation/auth/viewmodels/auth_vm.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:provider/provider.dart';

class FirstLogin extends StatefulWidget {
  const FirstLogin({super.key});

  @override
  State<FirstLogin> createState() => _FirstLoginState();
}

class _FirstLoginState extends State<FirstLogin> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();

  Future<void> _submit() async {
    logd("FirstLogin", firstNameController.text);
    if (firstNameController.text.isNotEmpty &&
        lastNameController.text.isNotEmpty) {
      logd("FirstLogin", firstNameController.text);
      await context.read<AuthViewModel>().createProfile(
        firstNameController.text,
        lastNameController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Nhập Tên',
              style: AppFonts.style.headline.normal(context).bold(),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: firstNameController,
              decoration: InputDecoration(
                border: InputBorder.none,
                labelText: 'Nhập tên',
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Nhập Họ',
              style: AppFonts.style.headline.normal(context).bold(),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: lastNameController,
              decoration: InputDecoration(
                labelText: 'Nhập Họ',
                border: InputBorder.none,
              ),
            ),

            CustomButton(
              btnHeight: 50,
              btnWidth: 70,
              onPressed: () async {
                await _submit();
                context.go('/');
              },
              label: 'Tiếp',
            ),
          ],
        ),
      ),
    );
  }
}
