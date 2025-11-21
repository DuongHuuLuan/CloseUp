import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/helpers/string_helper.dart';
import 'package:locket_clone/app/core/helpers/time_ago_helper.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';

class MessageReply extends StatelessWidget {
  final Profile partner;
  final Post post;

  const MessageReply({super.key, required this.partner, required this.post});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isPartner = post.posterId == partner.id;

    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        margin: const EdgeInsets.only(top: 4, bottom: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: colors.onSurface.withAlpha(50), width: 1),
          image: DecorationImage(
            image: CachedNetworkImageProvider(post.imageUrl),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: colors.onInverseSurface,
                ),
                padding: const EdgeInsets.all(8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomAvatar(
                      name: getFullName(partner.firstName, partner.lastName),
                      imageUrl: partner.avatarUrl,
                      diameter: 28,
                      statusThick: 0,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      isPartner
                          ? getFullName(partner.firstName, partner.lastName)
                          : 'Bạn',
                      style: AppFonts.style.title.normal(context),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      TimeAgoHelper.formatFull(post.createdAt),
                      style: AppFonts.style.title.variant(context),
                    ),
                    const SizedBox(width: 2),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
