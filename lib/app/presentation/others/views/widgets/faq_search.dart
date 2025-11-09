import 'package:flutter/material.dart';
import 'package:locket_clone/app/presentation/shared/custom_search.dart';

class FaqSearch extends StatelessWidget {
  const FaqSearch({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return CustomSearch(
      hintText: 'Tìm câu hỏi (Ví dụ: gửi ảnh, xóa tài khoản...)',
      onChanged: onChanged,
      focusNode: FocusNode(),
    );
  }
}
