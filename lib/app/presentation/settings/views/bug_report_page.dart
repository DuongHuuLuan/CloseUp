import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
// import 'package:locket_clone/app/presentation/others/plugin/views/plugin_page.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:provider/provider.dart';

class BugReportPage extends StatefulWidget {
  const BugReportPage({super.key});

  @override
  State<BugReportPage> createState() => _BugReportPageState();
}

class _BugReportPageState extends State<BugReportPage> {
  final _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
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
              content: Text(
                'Báo cáo sự cố đã được gửi. Chúng tôi sẽ khắc phục sớm nhất!',
              ),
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

  Widget _buildInputContainer({required Widget child}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? const Color(0xFF333333)
            : const Color(0xFFE0E0E0),
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    final vm = context.watch<SettingsViewModel>();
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
                        // Container(
                        //   width: 40,
                        //   height: 4,
                        //   margin: const EdgeInsets.only(top: 8, bottom: 16),
                        //   decoration: BoxDecoration(
                        //     color:
                        //         Theme.of(context).brightness == Brightness.dark
                        //         ? const Color(0xFF333333)
                        //         : const Color(0xFFE0E0E0),
                        //   ),
                        // ),
                        Text(
                          'Báo cáo sự cố',
                          style: AppFonts.style.headline.normal(context).bold(),
                        ),
                        const SizedBox(height: 30),

                        _buildInputContainer(
                          child: TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            style: TextStyle(color: color.onSurface),
                            decoration: const InputDecoration(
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
                        _buildInputContainer(
                          child: TextFormField(
                            controller: _descriptionController,
                            keyboardType: TextInputType.text,
                            style: TextStyle(color: color.onSurface),
                            maxLength: 1000,
                            maxLines: 10,
                            minLines: 5,
                            decoration: InputDecoration(
                              hintText:
                                  'Hãy cho chúng tôi biết điều gì đang xảy ra...',
                              hintStyle: TextStyle(color: Colors.grey),
                              border: InputBorder.none,
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Mô tả lỗi là bắt buộc';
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
              // Nút Gửi Báo cáo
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
                        : Theme.of(context).brightness == Brightness.dark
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
