import 'package:flutter/widgets.dart';
import 'package:locket_clone/app/presentation/shared/custom_search.dart';

class ReplyInput extends StatelessWidget {
  final FocusNode focusNode;
  const ReplyInput({super.key, required this.focusNode});

  @override
  Widget build(BuildContext context) {
    final double keyboardHeight = MediaQuery.of(context).viewInsets.bottom - 10;
    return Positioned(
      bottom: keyboardHeight > 0 ? keyboardHeight + 15 : 30 + 70 + 15,
      left: 0,
      right: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: CustomSearch(hintText: "Send message...", focusNode: focusNode),
      ),
    );
  }
}
