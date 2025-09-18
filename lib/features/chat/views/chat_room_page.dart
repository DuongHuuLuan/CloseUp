import 'package:flutter/material.dart';
import 'package:locket_clone/core/constants/strings.dart';
import 'package:locket_clone/core/styles/themes.dart';
import 'package:locket_clone/core/widgets/custom_avatar.dart';
import 'package:locket_clone/features/chat/models/message_model.dart';
import 'package:locket_clone/features/chat/views/widgets/message_list.dart';
import 'package:locket_clone/core/styles/fonts.dart';

class ChatRoomPage extends StatelessWidget {
  final String friendId;
  final String name = "Huth";
  final String? avatarUrl = null;

  ChatRoomPage({super.key, required this.friendId});

  final List<MessageModel> messages = [
    MessageModel(
      messageId: '1',
      text: 'Hello',
      timestamp: DateTime(2025, 9, 16, 19),
      role: MessageRole.me,
      status: MessageStatus.success,
    ),
    MessageModel(
      messageId: '2',
      text: 'Dart',
      timestamp: DateTime(2025, 9, 16, 19, 1),
      role: MessageRole.me,
      emoji: '\u{1F602}',
      status: MessageStatus.success,
    ),
    MessageModel(
      messageId: '3',
      text: 'Hi',
      timestamp: DateTime(2025, 9, 16, 19, 2),
      role: MessageRole.friend,
      status: MessageStatus.success,
    ),
    MessageModel(
      messageId: '4',
      text: 'Flutter',
      timestamp: DateTime(2025, 9, 16, 19, 3),
      role: MessageRole.friend,
      emoji: '\u2764\uFE0F',
      status: MessageStatus.success,
    ),
    MessageModel(
      messageId: '5',
      text: 'Wow',
      timestamp: DateTime(2025, 9, 16, 19, 10),
      locketReply: LocketReply(
        locketId: '1',
        imageUrl:
            "https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg",
        timestamp: DateTime(2025, 9, 16, 18),
      ),
      role: MessageRole.friend,
      status: MessageStatus.success,
    ),
    MessageModel(
      messageId: '6',
      text: 'Nice',
      timestamp: DateTime(2025, 9, 16, 19, 11),
      locketReply: LocketReply(
        locketId: '1',
        imageUrl:
            "https://softwareengineeringdaily.com/wp-content/uploads/2018/10/flutter.jpg",
        timestamp: DateTime(2025, 9, 16, 18),
      ),
      role: MessageRole.friend,
      status: MessageStatus.success,
    ),
    MessageModel(
      messageId: '7',
      text: 'Amazing',
      timestamp: DateTime(2025, 9, 16, 20),
      locketReply: LocketReply(
        locketId: '2',
        imageUrl:
            "https://tse1.mm.bing.net/th/id/OIP.Gl3QN94yfP5c7JLyI_-tQgHaHa?rs=1&pid=ImgDetMain&o=7&rm=3",
        timestamp: DateTime(2025, 9, 16, 19),
      ),
      role: MessageRole.me,
      status: MessageStatus.success,
    ),
    MessageModel(
      messageId: '8',
      text: 'Good',
      timestamp: DateTime(2025, 9, 16, 20, 01),
      locketReply: LocketReply(
        locketId: '2',
        imageUrl:
            "https://tse1.mm.bing.net/th/id/OIP.Gl3QN94yfP5c7JLyI_-tQgHaHa?rs=1&pid=ImgDetMain&o=7&rm=3",
        timestamp: DateTime(2025, 9, 16, 19),
      ),
      role: MessageRole.me,
      status: MessageStatus.success,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    ColorScheme colors = AppThemes.colors(context);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Row(
          spacing: 8,
          children: [
            CustomAvatar(
              context: context,
              name: name,
              diameter: 40,
              statusThick: 0,
            ),
            Text(name, style: AppFonts.style.headlineSmall.normal(context)),
          ],
        ),
      ),
      body: MessageList(
        name: name,
        avatarUrl: avatarUrl,
        activated: true,
        messages: messages,
      ),
      bottomNavigationBar: AnimatedPadding(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: Row(
              children: [
                Expanded(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 160),
                    child: Scrollbar(
                      thickness: 0,
                      child: Stack(
                        children: [
                          TextField(
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: colors.onInverseSurface,
                              hintText: AppStrings.chatInputPlaceHolder,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            keyboardType: TextInputType.multiline,
                            textInputAction: TextInputAction.newline,
                            minLines: 1,
                            maxLines: null,
                            onSubmitted: (_) {},
                          ),
                          Positioned(
                            bottom: 12.5,
                            right: 15,
                            child: Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: colors.onSurfaceVariant,
                              ),
                              child: Icon(
                                Icons.arrow_upward,
                                color: colors.onInverseSurface,
                                fontWeight: AppFonts.weight.black,
                                size: AppFonts.size.sm,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
