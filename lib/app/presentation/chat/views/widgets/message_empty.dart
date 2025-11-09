import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/constants/strings.dart' show AppStrings;
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';

class MessageEmpty extends StatelessWidget {
  final RelationItem partner;
  const MessageEmpty({super.key, required this.partner});

  @override
  Widget build(BuildContext context) {
    final name = '${partner.user.firstName} ${partner.user.lastName}';
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomAvatar(context: context, name: name, activated: false),
          ],
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              AppStrings.emptyChatTitle,
              style: AppFonts.style.headline.normal(context),
            ),
          ],
        ),
        SizedBox(height: 5),
        Container(
          constraints: BoxConstraints(maxWidth: 260),
          child: Text(
            AppStrings.emptyChatBody.replaceAll('{name}', name),
            style: AppFonts.style.titleLarge.variant(context),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
