// lib/app/presentation/relations/views/friend_page.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/helpers/share_link.dart';
import 'package:locket_clone/app/presentation/friends/viewmodels/friend_vm.dart';
import 'package:locket_clone/app/presentation/shared/custom_button.dart';
import 'package:provider/provider.dart';

class FriendPage extends StatelessWidget {
  const FriendPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ---------- APP BAR: TIÊU ĐỀ + NÚT X NGANG HÀNG ----------
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56.0), // Chiều cao AppBar
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                // ---------- TIÊU ĐỀ CĂN TRÁI ----------
                const Text(
                  'Your Relations',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),

                const Spacer(), // Đẩy nút X sang phải
                // ---------- NÚT ĐÓNG ----------
                CustomButton(
                  icon: Icons.close,
                  btnWidth: 40,
                  btnHeight: 40,
                  radius: 20,
                  onPressed: () => context.pop(),
                ),

                const SizedBox(width: 12), // Khoảng cách từ lề phải
              ],
            ),
          ),
        ),
      ),

      // ---------- BODY ----------
      body: SafeArea(
        child: Consumer<FriendViewModel>(
          builder: (context, vm, child) {
            return RefreshIndicator(
              onRefresh: vm.refresh,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: 24,
                  ), // thêm khoảng trống cuối
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Số lượng bạn bè
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          '${vm.relations.length} out of 20 relations added',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'Find relations from other apps',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildSocialButton(
                              Icons.chat,
                              'Messenger',
                              () => shareToApp('Messenger', context: context),
                            ),
                            _buildSocialButton(
                              Icons.sms,
                              'Zalo',
                              () => shareToApp('Zalo', context: context),
                            ),
                            _buildSocialButton(
                              Icons.camera_alt,
                              'Instagram',
                              () => shareToApp('Instagram', context: context),
                            ),
                            _buildSocialButton(
                              Icons.more_horiz,
                              'Others',
                              () => shareToApp('Others', context: context),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'Your Relations',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Danh sách bạn bè
                      if (vm.isLoading)
                        const Center(child: CircularProgressIndicator())
                      else if (vm.relations.isEmpty)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 40),
                            child: Text(
                              'Chưa có bạn bè nào',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        )
                      else
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: vm.relations.length,
                          itemBuilder: (context, index) {
                            final friendItem = vm.relations[index];
                            final user = friendItem.user;
                            final displayName =
                                '${user.firstName} ${user.lastName}'.trim();
                            final initial = displayName.isNotEmpty
                                ? displayName[0].toUpperCase()
                                : '?';

                            return Card(
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundImage:
                                      (user.avatarUrl != null &&
                                          user.avatarUrl!.isNotEmpty)
                                      ? NetworkImage(user.avatarUrl!)
                                      : null,
                                  child:
                                      (user.avatarUrl == null ||
                                          user.avatarUrl!.isEmpty)
                                      ? Text(initial)
                                      : null,
                                ),
                                title: Text(
                                  displayName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                subtitle: const Text('Đã kết bạn'),
                                trailing: const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 16,
                                ),
                                onTap: () {
                                  context.pushNamed(
                                    'chatRoom',
                                    pathParameters: {'partnerId': user.id},
                                  );
                                },
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ---------- NÚT MẠNG XÃ HỘI ----------
  Widget _buildSocialButton(
    IconData icon,
    String label,
    VoidCallback onPressed,
  ) {
    return Column(
      children: [
        CustomButton(
          icon: icon,
          btnWidth: 60,
          btnHeight: 60,
          radius: 30,
          iconSize: 30,
          onPressed: onPressed,
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
