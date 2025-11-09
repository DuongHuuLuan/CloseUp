import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/helpers/string_helper.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';

class ConversationInfo extends StatelessWidget {
  const ConversationInfo({super.key, required this.partner});
  final Profile partner;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        CustomAvatar(
          context: context,
          name: getFullName(partner.firstName, partner.lastName),
          imageUrl: partner.avatarUrl,
          diameter: 40,
          statusThick: 0,
        ),
        Text(
          '${partner.firstName} ${partner.lastName}',
          style: AppFonts.style.headlineSmall.normal(context),
        ),
      ],
    );
  }
}
