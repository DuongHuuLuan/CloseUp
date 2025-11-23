import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;
import 'dart:math'; // Import for Random
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/models/sticker.dart';
import 'package:locket_clone/app/domain/repositories/post_repo.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';
import 'package:locket_clone/app/presentation/friends/viewmodels/friend_vm.dart';
import 'package:locket_clone/app/presentation/home/views/widgets/edit_tool_slider.dart';
import 'package:locket_clone/app/presentation/home/views/widgets/friend_selection_row.dart';
import 'package:locket_clone/app/presentation/home/views/widgets/photo_preview_card.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:locket_clone/app/presentation/shared/custom_search.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

enum EditTool { none, brightness, opacity, rotation, sticker }

class EditPhotoPage extends StatefulWidget {
  final String? imagePath;
  const EditPhotoPage({super.key, this.imagePath});

  @override
  State<EditPhotoPage> createState() => _EditPhotoPageState();
}

class _EditPhotoPageState extends State<EditPhotoPage> {
  // --- STATE VARIABLES ---
  double _brightness = 0;
  double _opacity = 1;
  double _rotation = 0;
  EditTool _activeTool = EditTool.none;
  final GlobalKey _previewKey = GlobalKey();
  late final TextEditingController _captionController;
  final List<Sticker> _stickers = [];
  Sticker? _selectedSticker;
  bool _isLoading = false; // Add loading state

  double _previewWidth = 300;
  double _previewHeight = 300;

  // Share selection state (sẽ được khởi tạo trong build)
  bool _sendToAll = true;
  List<Profile> _selectedFriends = [];
  List<Profile> _allFriends = [];

  @override
  void initState() {
    super.initState();
    _captionController = TextEditingController();
  }

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  Future<String> _saveEditedImage() async {
    try {
      final boundary =
          _previewKey.currentContext?.findRenderObject()
              as RenderRepaintBoundary?;
      if (boundary == null) return '';
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return '';
      final buffer = byteData.buffer.asUint8List();
      final dir = await getTemporaryDirectory();
      final newPath =
          '${dir.path}/edited_${DateTime.now().millisecondsSinceEpoch}.png';
      final newFile = File(newPath);
      await newFile.writeAsBytes(buffer);
      return newFile.path;
    } catch (e) {
      debugPrint("Save error: $e");
      return '';
    }
  }

  void _toggleTool(EditTool tool) {
    setState(() {
      _activeTool = _activeTool == tool ? EditTool.none : tool;
      if (tool != EditTool.sticker) _selectedSticker = null;
    });
  }

  void _addSticker(String emoji) {
    setState(() {
      final newSticker = Sticker(
        id: DateTime.now().millisecondsSinceEpoch + Random().nextInt(1000000),
        emoji: emoji,
        matrix: Matrix4.identity()..scale(1.0),
      );
      _stickers.add(newSticker);
      _selectedSticker = newSticker;
      _activeTool = EditTool.none;
    });
  }

  void _deleteSelectedSticker() {
    if (_selectedSticker == null) return;
    setState(() {
      _stickers.removeWhere((s) => s.id == _selectedSticker!.id);
      _selectedSticker = null;
    });
  }

  void _onStickerMatrixChanged(Sticker sticker, Matrix4 matrix) {
    setState(() {
      final index = _stickers.indexWhere((s) => s.id == sticker.id);
      if (index != -1) {
        _stickers[index].matrix = matrix;
      }
    });
  }

  void _toggleSelectAll() {
    setState(() {
      _sendToAll = !_sendToAll;
      if (_sendToAll) {
        _selectedFriends = List.from(_allFriends);
      } else {
        _selectedFriends.clear();
      }
    });
  }

  void _toggleFriend(Profile friend) {
    setState(() {
      final exists = _selectedFriends.any((f) => f.id == friend.id);
      if (exists) {
        _selectedFriends.removeWhere((f) => f.id == friend.id);
      } else {
        _selectedFriends.add(friend);
      }
      _sendToAll =
          _selectedFriends.length == _allFriends.length &&
          _allFriends.isNotEmpty;
    });
  }

  Widget _toolButton(IconData icon, EditTool tool) {
    final isActive = _activeTool == tool;
    return CustomButton(
      icon: icon,
      onPressed: () => _toggleTool(tool),
      btnHeight: 50,
      btnWidth: 50,
      iconColor: isActive ? Colors.white : Colors.black,
    );
  }

  Widget _buildBottomTools(BuildContext context) {
    final colors = AppThemes.colors(context);

    return Container(
      color: colors.surface,
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_activeTool == EditTool.sticker)
              Container(
                height: 77,
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: GridView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    childAspectRatio: 1,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: _emojiList.length,
                  itemBuilder: (context, i) => GestureDetector(
                    onTap: () => _addSticker(_emojiList[i]),
                    child: Container(
                      decoration: BoxDecoration(
                        color: colors.surfaceVariant,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        _emojiList[i],
                        style: const TextStyle(fontSize: 36),
                      ),
                    ),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _toolButton(Icons.wb_sunny_outlined, EditTool.brightness),
                  _toolButton(Icons.opacity, EditTool.opacity),
                  _toolButton(Icons.rotate_90_degrees_ccw, EditTool.rotation),
                  _toolButton(Icons.emoji_emotions_outlined, EditTool.sticker),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppThemes.colors(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Chỉnh sửa ảnh",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            Row(
              children: [
                CustomButton(
                  btnHeight: 40,
                  btnWidth: 40,
                  radius: 20,
                  onPressed: () async {
                    if (widget.imagePath != null) {
                      final file = File(widget.imagePath!);
                      if (await file.exists()) await file.delete();
                    }

                    if (mounted) context.pop();
                  },
                  icon: Icons.close,
                ),
                const SizedBox(width: 10),
                CustomButton(
                  btnHeight: 40,
                  btnWidth: 40,
                  radius: 20,
                  onPressed: _isLoading
                      ? null
                      : () async {
                          setState(() {
                            _isLoading = true;
                          });
                          try {
                            final editedPath = await _saveEditedImage();
                            if (editedPath.isEmpty) {
                              if (!mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Lưu thất bại')),
                              );
                              return;
                            }

                            final postRepo = context.read<PostRepository>();
                            final profileRepo = context
                                .read<ProfileRepository>();
                            final Profile? myProfile = await profileRepo
                                .getMyProfile();
                            if (!mounted || myProfile == null) return;

                            final File imageFileForUpload = File(editedPath);

                            Post post = Post(
                              posterId: myProfile.id,
                              imageUrl: '',
                              caption: _captionController.text.trim().isNotEmpty
                                  ? _captionController.text.trim()
                                  : null,
                              createdAt: DateTime.now(),
                              updatedAt: DateTime.now(),
                            );

                            post = await postRepo.upsert(
                              post,
                              imageFileForUpload,
                            );

                            final List<Profile> receivers = _sendToAll
                                ? _allFriends
                                : _selectedFriends;
                            final now = DateTime.now().millisecondsSinceEpoch;
                            final random = Random();

                            for (int i = 0; i < receivers.length; i++) {
                              final receiver = receivers[i];
                              final share = Share(
                                id: '${now}_${random.nextInt(999999)}_$i',
                                postId: post.id!,
                                receiverId: receiver.id,
                                emoji: null,
                                createdAt: DateTime.now(),
                                updatedAt: DateTime.now(),
                              );

                              try {
                                await postRepo.insertShare(share);
                              } catch (e, st) {
                                debugPrint("Share insert error: $e, $st");
                              }
                            }

                            if (!mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Đã lưu bài post thành công'),
                              ),
                            );
                            context.pop();
                          } finally {
                            setState(() {
                              _isLoading = false;
                            });
                          }
                        },
                  icon: _isLoading ? null : Icons.check,
                  child: _isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : null,
                ),
              ],
            ),
          ],
        ),
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          final colors = AppThemes.colors(context);
          final isLandscape = orientation == Orientation.landscape;

          final friendVM = context.watch<FriendViewModel>();
          final friends = friendVM.friendProfiles;
          if (_allFriends.length != friends.length ||
              !_allFriends.every((f) => friends.any((ff) => ff.id == f.id))) {
            _allFriends = friends;
            if (_sendToAll) _selectedFriends = List.from(_allFriends);
          }

          if (isLandscape) {
            return SafeArea(
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final maxW = constraints.maxWidth;
                        final maxH = constraints.maxHeight - 40;
                        double side = min(maxW, maxH);
                        if (side < 120) side = 120;

                        return Center(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: side,
                              maxHeight: side,
                              minWidth: side,
                              minHeight: side,
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                RepaintBoundary(
                                  key: _previewKey,
                                  child: PhotoPreviewCard(
                                    imagePath: widget.imagePath,
                                    width: side,
                                    height: side,
                                    borderRadius: 24,
                                    rotation: _rotation,
                                    brightness: _brightness,
                                    opacity: _opacity,
                                    stickers: _stickers,
                                    selectedSticker: _selectedSticker,
                                    onStickerSelected: (s) =>
                                        setState(() => _selectedSticker = s),
                                    onStickerDeleted: (s) {
                                      setState(() {
                                        _stickers.remove(s);
                                        if (_selectedSticker == s)
                                          _selectedSticker = null;
                                      });
                                    },
                                    onStickerMatrixChanged:
                                        _onStickerMatrixChanged,
                                  ),
                                ),
                                if (_selectedSticker != null)
                                  Positioned(
                                    top: 20,
                                    right: 20,
                                    child: _DeleteStickerButton(
                                      onDelete: _deleteSelectedSticker,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  ConstrainedBox(
                    constraints: BoxConstraints(
                      minWidth: 240,
                      maxWidth: MediaQuery.of(context).size.width * 0.4,
                    ),
                    child: Container(
                      color: colors.surface,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: CustomSearch(
                              controller: _captionController,
                              hintText: "Nhập tiêu đề...",
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: FriendSelectionRow(
                              allFriends: _allFriends,
                              selectedFriends: _selectedFriends,
                              sendToAll: _sendToAll,
                              onToggleSelectAll: _toggleSelectAll,
                              onToggleFriend: _toggleFriend,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  EditToolSlider(
                                    activeTool: _activeTool,
                                    brightness: _brightness,
                                    opacity: _opacity,
                                    rotation: _rotation,
                                    onBrightnessChanged: (v) =>
                                        setState(() => _brightness = v),
                                    onOpacityChanged: (v) =>
                                        setState(() => _opacity = v),
                                    onRotationChanged: (v) =>
                                        setState(() => _rotation = v),
                                  ),
                                  if (_activeTool == EditTool.sticker)
                                    Container(
                                      height: 60,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8,
                                      ),
                                      child: GridView.builder(
                                        scrollDirection: Axis.horizontal,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                        ),
                                        gridDelegate:
                                            const SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 1,
                                              childAspectRatio: 1,
                                              crossAxisSpacing: 12,
                                              mainAxisSpacing: 12,
                                            ),
                                        itemCount: _emojiList.length,
                                        itemBuilder: (context, i) =>
                                            GestureDetector(
                                              onTap: () =>
                                                  _addSticker(_emojiList[i]),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: colors.surfaceVariant,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                alignment: Alignment.center,
                                                child: Text(
                                                  _emojiList[i],
                                                  style: const TextStyle(
                                                    fontSize: 36,
                                                  ),
                                                ),
                                              ),
                                            ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _toolButton(
                                  Icons.wb_sunny_outlined,
                                  EditTool.brightness,
                                ),
                                _toolButton(Icons.opacity, EditTool.opacity),
                                _toolButton(
                                  Icons.rotate_90_degrees_ccw,
                                  EditTool.rotation,
                                ),
                                _toolButton(
                                  Icons.emoji_emotions_outlined,
                                  EditTool.sticker,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else {
            return Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Expanded(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        RepaintBoundary(
                          key: _previewKey,
                          child: PhotoPreviewCard(
                            imagePath: widget.imagePath,
                            width: double.infinity,
                            height: double.infinity,
                            borderRadius: 24,
                            rotation: _rotation,
                            brightness: _brightness,
                            opacity: _opacity,
                            stickers: _stickers,
                            selectedSticker: _selectedSticker,
                            onStickerSelected: (s) =>
                                setState(() => _selectedSticker = s),
                            onStickerDeleted: (s) {
                              setState(() {
                                _stickers.remove(s);
                                if (_selectedSticker == s)
                                  _selectedSticker = null;
                              });
                            },
                            onStickerMatrixChanged: _onStickerMatrixChanged,
                          ),
                        ),
                        if (_selectedSticker != null)
                          Positioned(
                            top: 12,
                            right: 12,
                            child: _DeleteStickerButton(
                              onDelete: _deleteSelectedSticker,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 68,
                    child: FriendSelectionRow(
                      allFriends: _allFriends,
                      selectedFriends: _selectedFriends,
                      sendToAll: _sendToAll,
                      onToggleSelectAll: _toggleSelectAll,
                      onToggleFriend: _toggleFriend,
                    ),
                  ),
                  const SizedBox(height: 12),
                  AnimatedPadding(
                    duration: const Duration(milliseconds: 200),
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom * 0.6,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      color: colors.surfaceVariant.withOpacity(0.4),
                      child: CustomSearch(
                        controller: _captionController,
                        hintText: "Nhập tiêu đề....",
                      ),
                    ),
                  ),

                  const SizedBox(height: 16), // Thêm khoảng cách
                  _buildBottomTools(context), // Thêm các công cụ chỉnh sửa
                ],
              ),
            );
          }
        },
      ),
    );
  }
}

class _DeleteStickerButton extends StatelessWidget {
  final VoidCallback onDelete;

  const _DeleteStickerButton({required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onDelete,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: const BoxDecoration(
          color: Colors.red,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.close, size: 20, color: Colors.white),
      ),
    );
  }
}

// Danh sách Emoji
const List<String> _emojiList = [
  "❤️",
  "😂",
  "😍",
  "🥰",
  "😘",
  "😊",
  "🤔",
  "😢",
  "😎",
  "🥳",
  "🤯",
  "😡",
  "😱",
  "🤗",
  "🤫",
  "😴",
  "🎉",
  "🔥",
  "💯",
  "⭐",
  "💔",
  "✅",
  "❌",
  "💦",
  "🍕",
  "🍔",
  "☕",
  "🌮",
  "🍰",
  "🐶",
  "🐱",
  "🐻",
];
