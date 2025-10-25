import 'package:flutter/material.dart';
import 'package:locket_clone/app/core/constants/strings.dart';
import 'package:locket_clone/app/core/helpers/time_ago_helper.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/ui/shared/custom_avatar.dart';
import 'package:locket_clone/app/domain/models/message.dart';

class MessageList extends StatelessWidget {
  const MessageList({
    super.key,
    required this.name,
    this.avatarUrl,
    required this.activated,
    required this.messages,
  });

  final String name;
  final String? avatarUrl;
  final bool activated;
  final List<Message> messages;

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = AppThemes.colors(context);
    return messages.isEmpty
        ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomAvatar(
                    context: context,
                    name: name,
                    activated: activated,
                  ),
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
          )
        : ListView.builder(
            itemCount: messages.length,
            reverse: true,
            itemBuilder: (context, index) {
              final message = messages[index];
              final lastMessage = (index == messages.length - 1)
                  ? null
                  : messages[index + 1];
              final time = message.timestamp;
              final lastTime = lastMessage?.timestamp;
              final difference = lastTime?.difference(time).inMinutes;
              final isRecent = difference != null && difference > -5;
              final reply = message.messageReplyCloseup;
              final lastReply = lastMessage?.messageReplyCloseup;
              final isSome = reply?.shareId == lastReply?.shareId;
              return Padding(
                padding: EdgeInsets.only(
                  left: 10,
                  right: 10,
                  top: 2,
                  bottom: 2,
                ),
                child: Column(
                  children: [
                    if (!isRecent)
                      Container(
                        padding: EdgeInsets.all(10),
                        child: Text(
                          TimeAgoHelper.formatFull(message.timestamp),
                          style: AppFonts.style.titleSmall.variant(context),
                        ),
                      ),
                    if (reply != null && !(isSome && isRecent))
                      AspectRatio(
                        aspectRatio: 1,
                        child: Container(
                          margin: EdgeInsets.only(top: 4, bottom: 4),
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            borderRadius: BorderRadius.circular(50),
                            border: BoxBorder.all(
                              color: colors.onSurface.withAlpha(50),
                              width: 1,
                            ),
                            image: DecorationImage(
                              image: NetworkImage(
                                message.messageReplyCloseup!.imageUrl,
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: null,
                        ),
                      ),
                    SizedBox(height: message.emoji != null ? 15 : 0),
                    Align(
                      alignment: message.messageReplyCloseup != null
                          ? Alignment.center
                          : message.role == MessageRole.me
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 7.5,
                        children: [
                          if (message.role == MessageRole.partner)
                            CustomAvatar(
                              context: context,
                              name: name,
                              imageUrl: avatarUrl,
                              diameter: 40,
                              statusThick: 0,
                            ),
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                padding: EdgeInsets.only(
                                  left: 16,
                                  right: 16,
                                  top: 10,
                                  bottom: 10,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(50),
                                  ),
                                  shape: BoxShape.rectangle,
                                  color: message.role == MessageRole.me
                                      ? colors.onSurface
                                      : colors.onInverseSurface,
                                ),
                                child: Text(
                                  message.content,
                                  style: message.role == MessageRole.me
                                      ? AppFonts.style.titleLarge.inverse(
                                          context,
                                        )
                                      : AppFonts.style.titleLarge.normal(
                                          context,
                                        ),
                                ),
                              ),
                              if (message.emoji != null)
                                Positioned(
                                  top: -15,
                                  right: message.role == MessageRole.me
                                      ? null
                                      : -18,
                                  left: message.role == MessageRole.me
                                      ? -18
                                      : null,
                                  child: Container(
                                    alignment: Alignment.center,
                                    width: 36,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: message.role == MessageRole.me
                                          ? colors.onInverseSurface
                                          : colors.onSurface,
                                      border: BoxBorder.all(
                                        color: colors.surface,
                                        width: 3,
                                      ),
                                    ),
                                    child: Text(message.emoji!),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
  }
}
