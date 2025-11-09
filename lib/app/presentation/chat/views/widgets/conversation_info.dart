import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';

class ConversationInfo extends StatelessWidget {
  const ConversationInfo({super.key, required this.partner});
  final RelationItem partner;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        CustomAvatar(
          context: context,
          name: '${partner.user.firstName} ${partner.user.lastName}',
          imageUrl: partner.user.avatarUrl,
          diameter: 40,
          statusThick: 0,
        ),
        Text(
          '${partner.user.firstName} ${partner.user.lastName}',
          style: AppFonts.style.headlineSmall.normal(context),
        ),
      ],
    );
  }
}
