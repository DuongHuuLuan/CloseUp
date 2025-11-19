import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/post.dart';
import 'package:locket_clone/app/presentation/home/viewmodels/home_vm.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/app/presentation/shared/custom_photo_card.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  // Hàm nhóm posts theo tháng/năm
  Map<String, List<Post>> _groupPostsByMonth(List<Post> posts) {
    // Sắp xếp theo ngày giảm dần
    final sortedPosts = posts
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    final Map<String, List<Post>> grouped = {};

    for (final post in sortedPosts) {
      final monthKey = DateFormat('MMMM yyyy').format(post.createdAt);
      grouped.putIfAbsent(monthKey, () => []).add(post);
    }

    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();
    final posts = vm.sentPosts.map((record) => record.post).toList();

    final groupedPosts = _groupPostsByMonth(posts);

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Nút đóng
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white, size: 28),
                  onPressed: () => context.pop(),
                ),
              ),
            ),

            Expanded(
              child: posts.isEmpty
                  ? const Center(
                      child: Text(
                        'Chưa có ảnh nào được lưu',
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: groupedPosts.keys.length,
                      itemBuilder: (context, index) {
                        final monthKey = groupedPosts.keys.elementAt(index);
                        final monthPosts = groupedPosts[monthKey]!;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Tiêu đề tháng
                            Padding(
                              padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
                              child: Text(
                                monthKey,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            // Grid ảnh trong tháng
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    crossAxisSpacing: 8,
                                    mainAxisSpacing: 8,
                                    childAspectRatio: 1,
                                  ),
                              itemCount: monthPosts.length,
                              itemBuilder: (context, idx) {
                                final post = monthPosts[idx];
                                return GestureDetector(
                                  onTap: () {
                                    final sentRecord = vm.sentPosts.firstWhere(
                                      (r) => r.post.id == post.id,
                                    );
                                    print(
                                      "DIMEMAY ${sentRecord.shares.length}",
                                    );

                                    context.pushNamed(
                                      'post_detail',
                                      extra: (
                                        post: sentRecord.post,
                                        user: sentRecord.profile,
                                        shares: sentRecord.shares,
                                      ),
                                    );
                                  },
                                  child: CustomPhotoCard(
                                    imagePath: post.imageUrl,
                                    height: double.infinity,
                                    width: double.infinity,
                                    borderRadius: 12,
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 16),
                          ],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
