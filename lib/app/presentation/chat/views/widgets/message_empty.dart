import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/constants/strings.dart' show AppStrings;
import 'package:locket_clone/app/core/helpers/string_helper.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';

class MessageEmpty extends StatelessWidget {
  final Profile partner;
  const MessageEmpty({super.key, required this.partner});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomAvatar(
              name: getFullName(partner.firstName, partner.lastName),
              imageUrl: partner.avatarUrl,
              activated: false,
            ),
          ],
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Bắt đầu cuộc hội thoại!',
              style: AppFonts.style.headline.normal(context),
            ),
          ],
        ),
        SizedBox(height: 5),
        Container(
          constraints: BoxConstraints(maxWidth: 260),
          child: Text(
            'Trả lời một CloseUp của ${partner.firstName} để bắt đầu trò chuyện',
            style: AppFonts.style.titleLarge.variant(context),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
