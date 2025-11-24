// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/core/utils/debug.dart';
import 'package:locket_clone/app/presentation/auth/viewmodels/auth_vm.dart';
import 'package:provider/provider.dart';

class FirstLogin extends StatefulWidget {
  const FirstLogin({super.key});

  @override
  State<FirstLogin> createState() => _FirstLoginState();
}

class _FirstLoginState extends State<FirstLogin> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isValid = false;

  @override
  void initState() {
    super.initState();
    _firstNameController.addListener(_checkValidity);
    _lastNameController.addListener(_checkValidity);
  }

  @override
  void dispose() {
    _firstNameController.removeListener(_checkValidity);
    _lastNameController.removeListener(_checkValidity);
    super.dispose();
  }

  Future<void> _submit() async {
    logd("FirstLogin", _firstNameController.text);

    if (_firstNameController.text.isNotEmpty &&
        _lastNameController.text.isNotEmpty) {
      logd("FirstLogin", _firstNameController.text);
      await context.read<AuthViewModel>().createProfile(
        _firstNameController.text,
        _lastNameController.text,
      );
    }
  }

  void _checkValidity() {
    final newValidity =
        _firstNameController.text.trim().isNotEmpty &&
        _lastNameController.text.trim().isNotEmpty;

    if (newValidity != _isValid) {
      setState(() {
        _isValid = newValidity;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Tên bạn là gì',
                        style: AppFonts.style.headlineLarge.normal(context),
                      ),

                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _firstNameController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          filled: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          labelText: 'Tên',
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Tên là bắt buộc';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      TextFormField(
                        controller: _lastNameController,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          filled: true,

                          labelText: 'Họ',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Họ là bắt buộc';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton(
                    onPressed: (_isValid)
                        ? () async {
                            if (_formKey.currentState!.validate()) {
                              await _submit();
                              context.go('/');
                            }
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      backgroundColor: _isValid
                          ? color.primary
                          : isDark
                          ? const Color(0xFF333333)
                          : const Color(0xFFE0E0E0),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Tiếp tục',
                          style: AppFonts.style.bodyLarge.normal(context),
                        ),
                        const SizedBox(width: 10),
                        Icon(Icons.arrow_forward),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
