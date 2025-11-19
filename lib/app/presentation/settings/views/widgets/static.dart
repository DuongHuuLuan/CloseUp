import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/helpers/share_link.dart';
import 'package:locket_clone/app/core/helpers/string_helper.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:locket_clone/app/presentation/settings/views/widgets/review_app_tile.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';
import 'package:provider/provider.dart';

// class GoldSubscriptionButton extends StatelessWidget {
//   const GoldSubscriptionButton({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: () {},
//       style: ElevatedButton.styleFrom(
//         backgroundColor: AppColors.secondary,
//         elevation: 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(30),
//           side: const BorderSide(color: AppColors.primary, width: 3),
//         ),
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           Icon(Icons.favorite, color: AppColors.gold, size: 34),
//           const SizedBox(width: 10),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text('Get Locket Gold', style: AppFonts.style.headlineSmall),
//               Text('Unlock the best of Locket', style: AppFonts.style.body),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

class InviteFriendsSection extends StatelessWidget {
  const InviteFriendsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SettingsViewModel>();
    final profile = vm.profile;

    final fullName = getFullName(profile?.firstName, profile?.lastName);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CustomAvatar(
                context: context,
                name: fullName,
                diameter: 40,
                statusThick: 2,
                activated: true,
              ),

              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mời bạn bè tham gia CloseUp!',
                    style: AppFonts.style.bodyLarge.normal(context).bold(),
                  ),
                  Text(
                    'https://closeup.app/invite',
                    style: AppFonts.style.body.primary(context).bold(),
                  ),
                ],
              ),
            ],
          ),
          IconButton(
            onPressed: () {
              shareToApp('CloseUp App', context: context);
            },
            icon: Icon(Icons.share),
          ),
        ],
      ),
    );
  }
}

class SupportSettingsSection extends StatelessWidget {
  const SupportSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text('Hỗ trợ', style: AppFonts.style.titleLarge.normal(context).bold()),

        const SizedBox(height: 10),
        ListTile(
          leading: Icon(Icons.add_comment, color: color.onSurfaceVariant),
          title: Text(
            'Gửi đề xuất',
            style: AppFonts.style.bodyLarge.normal(context).bold(),
          ),
          onTap: () {
            context.goNamed('proposal');
          },
        ),

        ListTile(
          leading: Icon(Icons.report_problem, color: color.onSurfaceVariant),
          title: Text(
            'Báo cáo sự cố',
            style: AppFonts.style.bodyLarge.normal(context).bold(),
          ),
          onTap: () {
            context.goNamed('bug_report');
          },
        ),
      ],
    );
  }
}

class PrivateSettingsSection extends StatelessWidget {
  const PrivateSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text(
          'Riêng tư & bảo mật',
          style: AppFonts.style.titleLarge.normal(context).bold(),
        ),

        const SizedBox(height: 10),
        ListTile(
          leading: Icon(Icons.block, color: color.onSurfaceVariant),
          title: Text(
            'Tài khoản bị chặn',
            style: AppFonts.style.bodyLarge.normal(context).bold(),
          ),
          onTap: () {
            context.goNamed('blocked');
          },
        ),
        ListTile(
          leading: Icon(Icons.visibility, color: color.onSurfaceVariant),
          title: Text(
            'Hiển thị tài khoản',
            style: AppFonts.style.bodyLarge.normal(context).bold(),
          ),
          onTap: () {
            context.goNamed('visible');
          },
        ),
      ],
    );
  }
}

class AboutSettingsSection extends StatelessWidget {
  const AboutSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text(
          'Giới thiệu',
          style: AppFonts.style.titleLarge.normal(context).bold(),
        ),
        const SizedBox(height: 10),
        ListTile(
          leading: Icon(Icons.share, color: color.onSurfaceVariant),
          title: Text(
            'Chia sẻ CloseUp',
            style: AppFonts.style.bodyLarge.normal(context).bold(),
          ),
          onTap: () {
            shareToApp('CloseUp App', context: context);
          },
        ),
        const SizedBox(height: 10),
        const ReviewAppTile(),

        const SizedBox(height: 10),
        ListTile(
          leading: Icon(Icons.description, color: color.onSurfaceVariant),
          title: Text(
            'Về chúng tôi',
            style: AppFonts.style.bodyLarge.normal(context).bold(),
          ),
          onTap: () {
            context.goNamed('about_us');
          },
        ),

        // ListTile(
        //   leading: Icon(Icons.privacy_tip, color: color.onSurfaceVariant),
        //   title: Text(
        //     'Chính sách quyền riêng tư',
        //     style: AppFonts.style.bodyLarge.normal(context).bold(),
        //   ),
        //   onTap: () {
        //     context.goNamed('privacy_policy');
        //   },
        // ),
        const SizedBox(height: 10),

        ListTile(
          leading: Icon(Icons.help_outline, color: color.onSurfaceVariant),
          title: Text(
            'Câu hỏi thường gặp',
            style: AppFonts.style.bodyLarge.normal(context).bold(),
          ),
          onTap: () {
            context.go('/faq');
          },
        ),

        const SizedBox(height: 10),
        ListTile(
          leading: Icon(Icons.timeline, color: color.onSurfaceVariant),
          title: Text(
            'Lịch sử cập nhật',
            style: AppFonts.style.bodyLarge.normal(context).bold(),
          ),
          onTap: () {
            context.goNamed('log');
          },
        ),
      ],
    );
  }
}
