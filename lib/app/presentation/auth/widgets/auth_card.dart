import 'dart:developer' show log;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/errors/exceptions.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/core/utils/dialog_utils.dart';
import 'package:locket_clone/app/presentation/auth/viewmodels/auth_vm.dart';
import 'package:locket_clone/app/router.dart';
import 'package:provider/provider.dart';

enum AuthMode { signup, login }

class AuthCard extends StatefulWidget {
  const AuthCard({super.key});

  @override
  State<AuthCard> createState() => _AuthCardState();
}

class _AuthCardState extends State<AuthCard> {
  void _showEdiPasswordDialog(BuildContext context, AuthViewModel vm) {
    final emailController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(
            'Gửi yêu cầu lấy lại mật khẩu',
            style: AppFonts.style.title.normal(dialogContext),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Chúng tôi sẽ gửi liên kết lấy lại mật khẩu đến địa chỉ email hiện tại của bạn:',
                style: AppFonts.style.bodyLarge
                    .normal(dialogContext)
                    .variant(dialogContext),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'Nhập địa chỉ email của bạn',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              onPressed: () => dialogContext.pop(),
              icon: Text(
                'Hủy',
                style: AppFonts.style.bodyLarge.normal(dialogContext),
              ),
            ),
            TextButton(
              onPressed: () async {
                try {
                  await vm.repo.changePassword(emailController.text);
                  if (dialogContext.mounted) {
                    dialogContext.pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          ' Yêu cầu đã được gửi! Vui lòng kiểm tra hộp thư đến (${emailController.text}) để xác nhận.',
                        ),
                        backgroundColor: AppThemes.colors(context).primary,
                      ),
                    );
                  }
                } catch (e) {
                  if (dialogContext.mounted) {
                    dialogContext.pop();
                    String errorMessage = 'Đã xảy ra lỗi không xác định.';
                    if (e.toString().contains('Email không hợp lệ')) {
                      errorMessage = 'Email không hợp lệ hoặc đã được sử dụng.';
                    } else if (e.toString().contains('Lỗi Mạng')) {
                      errorMessage = 'Không có kết nối mạng.';
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Lỗi: $errorMessage'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                }
              },
              child: Text(
                'Gửi Yêu Cầu',
                style:
                    // AppFonts.style.bodyLarge
                    //       .normal(dialogContext)
                    //       .variant(dialogContext)
                    AppFonts.style.bodyLarge
                        .normal(dialogContext)
                        .primary(dialogContext),
              ),
            ),
          ],
        );
      },
    );
  }

  final GlobalKey<FormState> _formKey = GlobalKey();
  AuthMode _authMode = AuthMode.login;
  final Map<String, String> _authData = {'email': '', 'password': ''};
  final _isSubmitting = ValueNotifier<bool>(false);
  final _passwordController = TextEditingController();

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    _formKey.currentState!.save();

    _isSubmitting.value = true;

    try {
      if (_authMode == AuthMode.login) {
        // Log user in
        await context.read<AuthViewModel>().login(
          _authData['email']!,
          _authData['password']!,
        );
      } else {
        // Sign user up
        await context.read<AuthViewModel>().signup(
          _authData['email']!,
          _authData['password']!,
        );
        _switchAuthMode();
      }
    } catch (error) {
      log('$error');
      if (error is AppException) {
        showErrorDialog(
          AppRouter.context!,
          title: error.title,
          message: error.message,
        );
      } else {
        showErrorDialog(AppRouter.context!);
      }
    }

    _isSubmitting.value = false;
  }

  void _switchAuthMode() {
    if (_authMode == AuthMode.login) {
      _formKey.currentState!.reset();
      setState(() {
        _authMode = AuthMode.signup;
      });
    } else {
      _formKey.currentState!.reset();
      setState(() {
        _authMode = AuthMode.login;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final deviceSize = MediaQuery.sizeOf(context);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      elevation: 8.0,
      child: Container(
        height: _authMode == AuthMode.signup ? 600 : 350,
        constraints: BoxConstraints(
          minHeight: _authMode == AuthMode.signup ? 320 : 260,
        ),
        width: deviceSize.width * 0.9,
        padding: const EdgeInsets.only(top: 16.0, left: 16, right: 16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Email của bạn là gì?',
                      style: AppFonts.style.titleLarge.normal(context).bold(),
                    ),
                    _buildEmailField(),
                    const SizedBox(height: 10),
                    Text(
                      'Nhập Mật khẩu của bạn',
                      style: AppFonts.style.titleLarge.normal(context).bold(),
                    ),
                    _buildPasswordField(),
                    if (_authMode == AuthMode.signup)
                      _buildPasswordConfirmField(),
                  ],
                ),

                const SizedBox(height: 20),
                ValueListenableBuilder<bool>(
                  valueListenable: _isSubmitting,
                  builder: (context, isSubmitting, child) {
                    if (isSubmitting) {
                      return const CircularProgressIndicator();
                    }
                    return _buildSubmitButton();
                  },
                ),
                _buildAuthModeSwitchButton(),

                TextButton(
                  onPressed: () {
                    final vm = context.read<AuthViewModel>();
                    _showEdiPasswordDialog(context, vm);
                  },
                  child: Text('Quên mật khẩu'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAuthModeSwitchButton() {
    return TextButton(
      onPressed: _switchAuthMode,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 4),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        textStyle: TextStyle(color: Theme.of(context).colorScheme.primary),
      ),
      child: Text(
        '${_authMode == AuthMode.login ? 'Chưa có tài khoản: ĐĂNG KÝ' : 'Đã có tài khoản: ĐĂNG NHẬP'} ',
        style: AppFonts.style.body
            .normal(context)
            .bold()
            .variant(context)
            .primary(context),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: _submit,
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
            padding: const EdgeInsets.symmetric(
              horizontal: 60.0,
              vertical: 16.0,
            ),
          ),
          child: Row(
            children: [
              Text(
                _authMode == AuthMode.login ? 'ĐĂNG NHẬP' : 'ĐĂNG KÝ',
                style: AppFonts.style.bodyLarge.bold(),
              ),
              SizedBox(width: 8),
              Icon(
                Icons.arrow_forward,
                color: Theme.of(context).colorScheme.surfaceVariant,
                size: 22,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordConfirmField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Text(
          'Nhập lại mật khẩu của bạn',
          style: AppFonts.style.titleLarge.normal(context).bold(),
        ),
        TextFormField(
          enabled: _authMode == AuthMode.signup,
          decoration: const InputDecoration(labelText: 'Nhập lại mật khẩu'),
          obscureText: true,
          validator: _authMode == AuthMode.signup
              ? (value) {
                  if (value != _passwordController.text) {
                    return 'Mật khẩu không khớp!';
                  }
                  return null;
                }
              : null,
        ),
      ],
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: 'Mật khẩu'),
      obscureText: true,
      controller: _passwordController,
      validator: (value) {
        if (value == null || value.length < 5) {
          return 'Mật khẩu quá ngắn!';
        }
        return null;
      },
      onSaved: (value) {
        _authData['password'] = value!;
      },
    );
  }

  Widget _buildEmailField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: 'Địa chỉ email'),
      keyboardType: TextInputType.emailAddress,
      validator: (value) {
        if (value!.isEmpty || !value.contains('@')) {
          return 'Email không hợp lệ!';
        }
        return null;
      },
      onSaved: (value) {
        _authData['email'] = value!;
      },
    );
  }
}
