// lib/app/presentation/home/views/post_detail_page.dart

// ignore_for_file: deprecated_member_use

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/domain/models/share.dart';
import 'package:locket_clone/app/domain/repositories/profile_repo.dart';
import 'package:locket_clone/app/presentation/home/viewmodels/home_vm.dart';
import 'package:provider/provider.dart';

import '../../shared/custom_button.dart';

class PostDetailPage extends StatelessWidget {
  final ({Post post, Profile user, List<Share> shares}) sentPost;

  const PostDetailPage({super.key, required this.sentPost});

  @override
  Widget build(BuildContext context) {
    final post = sentPost.post;
    final user = sentPost.user;
    final shares = sentPost.shares;
    final Map<String, int> reactionMap = {};
    final Map<String, List<Share>> reactionUsers = {};

    // Try to read HomeViewModel; nếu không có, sẽ để null và fallback later.
    HomeViewModel? homeVm;
    try {
      homeVm = context.read<HomeViewModel>();
    } catch (_) {
      homeVm = null;
    }

    // Try to read ProfileRepository as fallback (nếu HomeViewModel không có).
    ProfileRepository? profileRepo;
    try {
      profileRepo = context.read<ProfileRepository>();
    } catch (_) {
      profileRepo = null;
    }

    for (final share in shares) {
      final emoji = share.emoji;
      if (emoji != null && emoji.trim().isNotEmpty) {
        reactionMap[emoji] = (reactionMap[emoji] ?? 0) + 1;
      }
    }

    for (final share in shares) {
      final emoji = share.emoji;
      if (emoji != null && emoji.trim().isNotEmpty) {
        reactionUsers.putIfAbsent(emoji, () => []).add(share);
      }
    }
    final String displayName = '${user.firstName} ${user.lastName}'.trim();
    final String fallbackName = user.username;

    final file = File(post.imageUrl);
    final bool fileExists = file.existsSync();

    final bool hasCaption =
        post.caption != null && post.caption!.trim().isNotEmpty;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white, size: 28),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 32),
        child: Column(
          children: [
            // === ẢNH CHÍNH ===
            Padding(
              padding: const EdgeInsets.all(20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: fileExists
                    ? Image.file(
                        file,
                        fit: BoxFit.contain,
                        width: double.infinity,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.error, color: Colors.red, size: 48),
                                SizedBox(height: 8),
                                Text(
                                  'Không tải được ảnh',
                                  style: TextStyle(color: Colors.white70),
                                ),
                              ],
                            ),
                          );
                        },
                      )
                    : const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.image_not_supported,
                              color: Colors.white54,
                              size: 48,
                            ),
                            SizedBox(height: 8),
                            Text(
                              'File không tồn tại',
                              style: TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 16),

            // === NGƯỜI NHẬN ===
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  CustomButton(
                    imagePath: user.avatarUrl,
                    btnHeight: 40,
                    btnWidth: 40,
                    radius: 40,
                    userName: user.firstName,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      displayName.isNotEmpty ? displayName : fallbackName,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // === CAPTION (chỉ hiển thị nếu có) ===
            if (hasCaption)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Text(
                    post.caption!.trim(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

            const SizedBox(height: 24),

            // === CẢM XÚC ===
            if (reactionMap.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Cảm xúc',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),

                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      children: reactionMap.entries.map((entry) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                entry.key,
                                style: const TextStyle(fontSize: 18),
                              ),

                              const SizedBox(width: 6),
                              Text(
                                entry.value.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: reactionMap.entries.map((entry) {
                        final emoji = entry.key;
                        final users = reactionUsers[emoji] ?? [];

                        return Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "$emoji được thả bởi:",
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 6),

                              ...users.map((s) {
                                if (homeVm != null) {
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                      left: 8,
                                      bottom: 4,
                                    ),
                                    child: FutureBuilder<String>(
                                      future: homeVm.getDisplayName(
                                        s.receiverId,
                                      ),
                                      builder: (context, snap) {
                                        if (snap.connectionState !=
                                            ConnectionState.done) {
                                          return const Text(
                                            'Đang tải...',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                            ),
                                          );
                                        }
                                        final display =
                                            snap.data ?? s.receiverId;
                                        return Text(
                                          display,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                }

                                // Nếu HomeViewModel không có, fallback sang ProfileRepository nếu có
                                if (profileRepo != null) {
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                      left: 8,
                                      bottom: 4,
                                    ),
                                    child: FutureBuilder<Profile?>(
                                      future: profileRepo.getProfile(
                                        s.receiverId,
                                      ),
                                      builder: (context, snap) {
                                        if (snap.connectionState !=
                                            ConnectionState.done) {
                                          return const Text(
                                            'Đang tải...',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                            ),
                                          );
                                        }
                                        final p = snap.data;
                                        final display =
                                            p != null &&
                                                (p.firstName
                                                        ?.trim()
                                                        .isNotEmpty ??
                                                    false)
                                            ? '${p.firstName} ${p.lastName}'
                                                  .trim()
                                            : (p?.username ?? s.receiverId);
                                        return Text(
                                          display,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                }

                                // Fallback cuối cùng: hiển thị id
                                return Padding(
                                  padding: const EdgeInsets.only(
                                    left: 8,
                                    bottom: 4,
                                  ),
                                  child: Text(
                                    s.receiverId,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
