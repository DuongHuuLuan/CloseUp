// ignore_for_file: empty_catches

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
// import 'package:locket_clone/app/presentation/others/plugin/views/plugin_page.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:provider/provider.dart';

class ProposalPage extends StatefulWidget {
  const ProposalPage({super.key});

  @override
  State<ProposalPage> createState() => _ProposalPageState();
}

class _ProposalPageState extends State<ProposalPage> {
  final _descriptionController = TextEditingController();
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isFormValid = false;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_checkFormValidity);
    _descriptionController.addListener(_checkFormValidity);
  }

  @override
  void dispose() {
    _emailController.removeListener(_checkFormValidity);
    _descriptionController.removeListener(_checkFormValidity);
    super.dispose();
  }

  Future<void> _submit(SettingsViewModel vm) async {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      try {
        await vm.submitBugReport(
          description: _descriptionController.text,
          email: _emailController.text,
        );
        if (mounted && vm.errorMessage == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Đề xuất của bạn đã được gửi đi.'),
              backgroundColor: AppThemes.colors(context).primary,
            ),
          );
          context.pop();
        }
      } catch (error) {}
    }
  }

  void _checkFormValidity() {
    final newValidity =
        _emailController.text.trim().isNotEmpty &&
        _descriptionController.text.trim().isNotEmpty;

    if (newValidity != _isFormValid) {
      setState(() {
        _isFormValid = newValidity;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    final vm = context.watch<SettingsViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListenableBuilder(
      listenable: vm,
      builder: (context, child) {
        if (vm.errorMessage != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Lỗi: ${vm.errorMessage!}')));
            vm.clearError();
          });
        }
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () {
                context.pop();
              },
              icon: Icon(Icons.arrow_back, color: color.onSurfaceVariant),
            ),
          ),
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  physics: const BouncingScrollPhysics(),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Gửi đề xuất',
                          style: AppFonts.style.headline.normal(context).bold(),
                        ),
                        const SizedBox(height: 30),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: isDark
                                ? const Color(0xFF333333)
                                : const Color(0xFFE0E0E0),
                          ),
                          child: TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            style: TextStyle(color: color.onSurface),
                            decoration: InputDecoration(
                              hintText: 'Địa chỉ email của bạn',
                              hintStyle: TextStyle(color: Colors.grey),
                              border: InputBorder.none,
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Email là bắt buộc';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: isDark
                                ? const Color(0xFF333333)
                                : const Color(0xFFE0E0E0),
                          ),
                          child: TextFormField(
                            controller: _descriptionController,
                            keyboardType: TextInputType.emailAddress,
                            style: TextStyle(color: color.onSurface),
                            maxLength: 1000,
                            maxLines: 10,
                            minLines: 5,
                            decoration: InputDecoration(
                              hintText: 'Đề xuất của bạn',
                              hintStyle: TextStyle(color: Colors.grey),
                              border: InputBorder.none,
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Nội dung là bắt buộc';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: CustomButton(
                    btnWidth: double.infinity,
                    btnHeight: 55,
                    label: 'Gửi',
                    onPressed: (_isFormValid && !vm.isLoading)
                        ? () => _submit(vm)
                        : null,
                    btnColor: _isFormValid
                        ? color.primary
                        : isDark
                        ? const Color(0xFF333333)
                        : const Color(0xFFE0E0E0),
                    labelColor: _isFormValid ? Colors.black : color.primary,
                    radius: 50,
                    // isLoading: vm.isLoading,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
