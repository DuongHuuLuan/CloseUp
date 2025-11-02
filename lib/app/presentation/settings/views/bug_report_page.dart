import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/presentation/others/plugin/views/plugin_page.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:provider/provider.dart';

class BugReportPage extends StatefulWidget {
  const BugReportPage({super.key});

  @override
  State<BugReportPage> createState() => _BugReportPageState();
}

class _BugReportPageState extends State<BugReportPage> {
  final _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final List<String> _modules = [
    'Chung',
    'Camera',
    'Trình chỉnh sửa',
    'Widget',
    'Cài đặt',
  ];
  String? _selectedModule;

  @override
  void initState() {
    super.initState();
    _selectedModule = _modules.first;
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit(SettingsViewModel vm) async {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      if (_selectedModule == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Vui lòng chọn khu vực bị ảnh hưởng.')),
        );
        return;
      }
      try {
        await vm.submitBugReport(
          description: _descriptionController.text,
          module: _selectedModule!,
        );
        if (mounted && vm.errorMessage == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Báo cáo sự cố đã được gửi. Chúng tôi sẽ khắc phục sớm nhất!',
              ),
              backgroundColor: Colors.blue,
            ),
          );
          context.pop();
        }
      } catch (error) {}
    }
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
            title: Text(
              'Báo cáo sự cố',
              style: AppFonts.style.headline
                  .normal(context)
                  .primary(context)
                  .bold(),
            ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            physics: const BouncingScrollPhysics(),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Vui lòng mô tả chi tiết lỗi bạn gặp phải. Điều này giúp chúng tôi sửa lỗi nhanh hơn.',
                    style: AppFonts.style.bodyLarge.normal(context),
                  ),
                  const SizedBox(height: 20),

                  // Khu vực bị ảnh hưởng (Module Selection)
                  Text(
                    'Khu vực bị ảnh hưởng',
                    style: AppFonts.style.bodyLarge.normal(context).bold(),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: color.outline),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                    ),
                    value: _selectedModule,
                    hint: const Text('Chọn module'),
                    items: _modules.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedModule = newValue;
                      });
                    },
                    validator: (value) =>
                        value == null ? 'Vui lòng chọn khu vực.' : null,
                  ),
                  const SizedBox(height: 20),

                  // Mô tả Lỗi (Description)
                  Text(
                    'Mô tả chi tiết lỗi (và các bước để tái tạo lỗi)',
                    style: AppFonts.style.bodyLarge.normal(context).bold(),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 8,
                    maxLength: 1000,
                    decoration: InputDecoration(
                      hintText:
                          'Ví dụ: Khi tôi nhấn nút chụp ảnh, ứng dụng bị crash...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: color.outline),
                      ),
                      filled: true,
                      fillColor: color.surfaceVariant.withOpacity(0.1),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Mô tả lỗi là bắt buộc.';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 14),

                  // Nút Gửi Báo cáo
                  CustomButton(
                    btnWidth: double.infinity,
                    btnHeight: 50,
                    label: 'Gửi Báo cáo sự cố',
                    onPressed: vm.isLoading ? null : () => _submit(vm),
                    btnColor: color.onSurface,
                    labelColor: Colors.white,
                    radius: 12,
                    isLoading: vm.isLoading,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
