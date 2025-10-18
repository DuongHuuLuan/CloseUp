import 'package:flutter/material.dart';
import 'package:locket_clone/core/styles/colors.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class GoldSubscriptionButton extends StatelessWidget {
  const GoldSubscriptionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.secondary,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
          side: const BorderSide(color: AppColors.primary, width: 3),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(Icons.favorite, color: AppColors.gold, size: 34),
          const SizedBox(width: 10),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Get Locket Gold',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(
                'Unlock the best of Locket',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class InviteFriendsSection extends StatelessWidget {
  const InviteFriendsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.grey,
              child: Text('Name', style: TextStyle(fontSize: 12)),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mời bạn bè tham gia Locket!',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  'link locket',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
        IconButton(onPressed: () {}, icon: Icon(Icons.share)),
      ],
    );
  }
}

class SupportSettingsSection extends StatelessWidget {
  const SupportSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        const Text(
          'Hỗ trợ',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        ListTile(
          leading: const Icon(Icons.add_comment),
          title: const Text(
            'Gửi đề xuất',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          onTap: () {},
        ),

        ListTile(
          leading: const Icon(Icons.report_problem),
          title: const Text(
            'Báo cáo sự cố',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          onTap: () {},
        ),
      ],
    );
  }
}

class AboutSettingsSection extends StatelessWidget {
  const AboutSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        ListTile(
          leading: const Icon(Icons.share),
          title: const Text(
            'Chia sẻ Locket',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          onTap: () {},
        ),

        ListTile(
          leading: const Icon(Icons.star_rate),
          title: const Text(
            'Đánh giá Locket',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.description),
          title: const Text(
            'Điều khoản dịch vụ',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          onTap: () {},
        ),

        ListTile(
          leading: const Icon(Icons.privacy_tip),
          title: const Text(
            'Chính sách quyền riêng tư',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          onTap: () {},
        ),

        const SizedBox(height: 10),
        ListTile(
          leading: const Icon(Icons.block),
          title: const Text(
            'Tài khoản bị chặn',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          onTap: () {},
        ),

        ListTile(
          leading: const Icon(Icons.remove_red_eye),
          title: const Text(
            'Hiển thị tài khoản',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          onTap: () {},
        ),
      ],
    );
  }
}
