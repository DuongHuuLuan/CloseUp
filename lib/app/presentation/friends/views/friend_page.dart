// ignore_for_file: unused_element

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/helpers/string_helper.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/repositories/relation_repo.dart';
import 'package:locket_clone/app/presentation/friends/viewmodels/friend_vm.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:provider/provider.dart';

class FriendPage extends StatefulWidget {
  const FriendPage({super.key});

  @override
  State<FriendPage> createState() => _FriendPageState();
}

class _FriendPageState extends State<FriendPage> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  final _scrollController = ScrollController();
  final _searchFieldKey = GlobalKey();

  Timer? _debounce;
  String query = '';

  bool get isSearching =>
      _focusNode.hasFocus || _controller.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();

    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final ctx = _searchFieldKey.currentContext;
          if (ctx != null) {
            Scrollable.ensureVisible(
              ctx,
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              alignment: 0.1,
            );
          }
        });
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onSearchChanged(FriendViewModel vm, String value) {
    setState(() => query = value);

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () {
      vm.searchFriend(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final friendVM = context.read<FriendViewModel>();
    final platform = Theme.of(context).platform;
    final physics = platform == TargetPlatform.iOS
        ? const BouncingScrollPhysics()
        : const ClampingScrollPhysics();

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Text(
                      'Bạn bè',
                      style: AppFonts.style.headline.normal(context).bold(),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        context.pop();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: NotificationListener<OverscrollNotification>(
            onNotification: (overscroll) {
              if (overscroll.overscroll < 0) {
                context.pop();
                return true;
              }
              return false;
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 4),
                Selector<FriendViewModel, int>(
                  selector: (_, vm) => vm.friends.length,
                  builder: (context, friendCount, child) {
                    return Text(
                      'Bạn có $friendCount người bạn',
                      textAlign: TextAlign.center,
                      style: AppFonts.style.title.normal(context).bold(),
                    );
                  },
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    key: _searchFieldKey,
                    child: TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      textInputAction: TextInputAction.search,
                      onSubmitted: (_) => FocusScope.of(context).unfocus(),
                      decoration: InputDecoration(
                        hintText: 'Tìm kiếm...',
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onChanged: (v) => _onSearchChanged(friendVM, v),
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    switchInCurve: Curves.easeOut,
                    switchOutCurve: Curves.easeIn,
                    child: _BodyWrapper(
                      key: ValueKey(isSearching),
                      child: isSearching
                          ? _SearchMode(
                              query: query,
                              physics: physics,
                              controller: _scrollController,
                            )
                          : _NormalMode(
                              physics: physics,
                              controller: _scrollController,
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

class _BodyWrapper extends StatelessWidget {
  const _BodyWrapper({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.of(context).viewInsets.bottom;
    return AnimatedPadding(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(bottom: inset),
      child: child,
    );
  }
}

class _SearchMode extends StatelessWidget {
  const _SearchMode({
    required this.query,
    required this.physics,
    required this.controller,
  });
  final String query;
  final ScrollPhysics physics;
  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: const _NoGlowBehavior(),
      child: ListView(
        controller: controller,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        physics: physics,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        children: [
          // const Text(
          //   'Find friends from other apps',
          //   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          // ),
          // const SizedBox(height: 12),

          // const _ShareVerticalButtons(),
          Text(
            'Kết quả tìm kiếm',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),

          Selector<FriendViewModel, Profile?>(
            selector: (context, vm) => vm.searchResult,
            builder: (context, result, child) {
              if (result == null) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: Text('Không có kết quả')),
                );
              }
              return ListTile(
                leading: CustomAvatar(
                  name: getFullName(result.firstName, result.lastName),
                  imageUrl: result.avatarUrl,
                  activated: false,
                ),
                title: Text(
                  getFullName(result.firstName, result.lastName),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(
                  result.username,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: _RelationTrailing(partnerId: result.id),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _NormalMode extends StatelessWidget {
  const _NormalMode({required this.physics, required this.controller});
  final ScrollPhysics physics;
  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: const _NoGlowBehavior(),
      child: ListView(
        controller: controller,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        physics: physics,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        children: [
          // const Text(
          //   'Find friends from other apps',
          //   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          // ),
          // const SizedBox(height: 12),

          // const _ShareWrapButtons(),
          Selector<FriendViewModel, List<RelationItem>>(
            selector: (context, vm) => vm.receivedRequests.values.toList(),
            builder: (context, items, child) {
              if (items.isEmpty) return const SizedBox.shrink();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Yêu cầu kết bạn',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  const SizedBox(height: 8),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      return _FriendTile(item: items[index]);
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              );
            },
          ),

          Selector<FriendViewModel, List<RelationItem>>(
            selector: (context, vm) => vm.friends.values.toList(),
            builder: (context, items, child) {
              if (items.isEmpty) return const SizedBox.shrink();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Đã kết bạn',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  const SizedBox(height: 8),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      return _FriendTile(item: items[index]);
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              );
            },
          ),

          Selector<FriendViewModel, List<RelationItem>>(
            selector: (context, vm) => vm.sentRequests.values.toList(),
            builder: (context, items, child) {
              if (items.isEmpty) return const SizedBox.shrink();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Lời mời đã gửi',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  const SizedBox(height: 8),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      return _FriendTile(item: items[index]);
                    },
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

enum _FriendAction { remove, block }

class _RelationTrailing extends StatelessWidget {
  const _RelationTrailing({required this.partnerId});
  final String partnerId;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<FriendViewModel>();
    final isFriend = vm.friends.containsKey(partnerId);
    final isReceived = vm.receivedRequests.containsKey(partnerId);
    final isSent = vm.sentRequests.containsKey(partnerId);

    if (isFriend) {
      // ĐÃ KẾT BẠN -> hiện nút 3 chấm
      return PopupMenuButton<_FriendAction>(
        icon: const Icon(Icons.more_horiz),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        itemBuilder: (context) => const [
          PopupMenuItem(value: _FriendAction.remove, child: Text('Xóa bạn bè')),
          PopupMenuItem(value: _FriendAction.block, child: Text('Chặn bạn bè')),
        ],
        onSelected: (action) async {
          switch (action) {
            case _FriendAction.remove:
              await vm.removeFriend(partnerId);
              break;
            case _FriendAction.block:
              await vm.blockFriend(partnerId);
              break;
          }
        },
      );
    }

    if (isSent) {
      return CustomButton(
        icon: Icons.close,
        btnWidth: 36,
        btnHeight: 36,
        radius: 18,
        iconSize: 18,
        onPressed: () async => vm.cancelRequest(partnerId),
      );
    }

    if (isReceived) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomButton(
            icon: Icons.check,
            btnWidth: 36,
            btnHeight: 36,
            radius: 18,
            iconSize: 18,
            onPressed: () async => vm.respondToRequest(partnerId, true),
          ),
          const SizedBox(width: 8),
          CustomButton(
            icon: Icons.close,
            btnWidth: 36,
            btnHeight: 36,
            radius: 18,
            iconSize: 18,
            onPressed: () async => vm.respondToRequest(partnerId, false),
          ),
        ],
      );
    }

    return CustomButton(
      icon: Icons.person_add,
      btnWidth: 40,
      btnHeight: 40,
      radius: 20,
      iconSize: 20,
      onPressed: () async => vm.addFriend(partnerId),
    );
  }
}

class _FriendTile extends StatelessWidget {
  const _FriendTile({required this.item});
  final RelationItem item;

  @override
  Widget build(BuildContext context) {
    final fullName = getFullName(item.profile.firstName, item.profile.lastName);
    final pid = item.profile.id;
    return ListTile(
      leading: CustomAvatar(
        name: fullName,
        imageUrl: item.profile.avatarUrl,
        activated: false,
      ),
      title: Text(fullName, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        item.profile.username,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: _RelationTrailing(partnerId: pid),
    );
  }
}

class _ShareWrapButtons extends StatelessWidget {
  const _ShareWrapButtons();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.spaceAround,
      children: const [
        _ShareButtonHorizontal(icon: Icons.chat, label: 'Messenger'),
        _ShareButtonHorizontal(icon: Icons.sms, label: 'Zalo'),
        _ShareButtonHorizontal(icon: Icons.camera_alt, label: 'Instagram'),
        _ShareButtonHorizontal(icon: Icons.more_horiz, label: 'Others'),
      ],
    );
  }
}

class _ShareVerticalButtons extends StatelessWidget {
  const _ShareVerticalButtons();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        _ShareButtonVertical(icon: Icons.chat, label: 'Messenger'),
        SizedBox(height: 10),
        _ShareButtonVertical(icon: Icons.sms, label: 'Zalo'),
        SizedBox(height: 10),
        _ShareButtonVertical(icon: Icons.camera_alt, label: 'Instagram'),
        SizedBox(height: 10),
        _ShareButtonVertical(icon: Icons.more_horiz, label: 'Others'),
      ],
    );
  }
}

class _ShareButtonHorizontal extends StatelessWidget {
  const _ShareButtonHorizontal({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 84,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomButton(
            icon: icon,
            btnWidth: 56,
            btnHeight: 56,
            radius: 28,
            iconSize: 26,
            onPressed: () {},
          ),
          const SizedBox(height: 6),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ShareButtonVertical extends StatelessWidget {
  const _ShareButtonVertical({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomButton(
          icon: icon,
          btnWidth: 56,
          btnHeight: 56,
          radius: 28,
          iconSize: 26,
          onPressed: () {},
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}

class _NoGlowBehavior extends ScrollBehavior {
  const _NoGlowBehavior();
  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}
