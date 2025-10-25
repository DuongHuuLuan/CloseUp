// import 'package:flutter/material.dart';
// import 'package:locket_clone/core/styles/colors.dart';

// class SettingPage extends StatefulWidget {
//   const SettingPage({super.key});

//   @override
//   State<SettingPage> createState() => _SettingPageState();
// }

// class _SettingPageState extends State<SettingPage> {
//   bool enableChain = true;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: ListView(
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//             child: Center(
//               child: Column(
//                 children: [
//                   CircleAvatar(
//                     radius: 40,
//                     backgroundColor: Colors.grey,
//                     child: Text(
//                       'name',
//                       style: TextStyle(fontSize: 26, color: Colors.white),
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     'Name',
//                     style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 2),
//                   TextButton(
//                     onPressed: () {},
//                     child: Text(
//                       'Chỉnh ảnh',
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 ElevatedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.secondary,
//                     elevation: 0,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30),
//                       side: const BorderSide(
//                         color: AppColors.primary,
//                         width: 3,
//                       ),
//                     ),
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 12,
//                       vertical: 12,
//                     ),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       Icon(Icons.favorite, color: AppColors.gold, size: 34),
//                       const SizedBox(width: 10),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Get Locket Gold',
//                             style: TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           Text(
//                             'Unlock the best of Locket',
//                             style: TextStyle(fontWeight: FontWeight.bold),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       children: [
//                         CircleAvatar(
//                           radius: 20,
//                           backgroundColor: Colors.grey,
//                           child: Text('Name', style: TextStyle(fontSize: 12)),
//                         ),
//                         const SizedBox(width: 10),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Mời bạn bè tham gia Locket!',
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             Text(
//                               'link locket',
//                               style: TextStyle(fontWeight: FontWeight.bold),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                     IconButton(onPressed: () {}, icon: Icon(Icons.share)),
//                   ],
//                 ),

//                 // thiết lập tiện ích
//                 Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 20),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Thiết lập tiện ích',
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 18,
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//                       ListTile(
//                         leading: Icon(Icons.add),
//                         title: const Text(
//                           'Thêm tiện ích',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         onTap: () {},
//                       ),

//                       ListTile(
//                         leading: Icon(Icons.help_outline),
//                         title: const Text(
//                           'Cách thêm tiện ích',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         onTap: () {},
//                       ),
//                       SwitchListTile(
//                         secondary: const Icon(Icons.local_fire_department),
//                         title: const Text(
//                           'Chuỗi trên tiện ích',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         value: enableChain,
//                         onChanged: (value) {
//                           setState(() {
//                             enableChain = value;
//                           });
//                         },
//                       ),
//                       const SizedBox(height: 10),
//                       Text(
//                         'Tổng quát',
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 18,
//                         ),
//                       ),

//                       ListTile(
//                         leading: const Icon(Icons.person),
//                         title: Text(
//                           'Sửa tên',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         subtitle: Text('Name'),
//                         onTap: () {},
//                       ),

//                       ListTile(
//                         leading: const Icon(Icons.email),
//                         title: Text(
//                           'Thay đổi địa chỉ email',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         subtitle: Text('email'),
//                         onTap: () {},
//                       ),
//                       // hỗ trợ
//                       const SizedBox(height: 10),
//                       const Text(
//                         'Hỗ trợ',
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),

//                       ListTile(
//                         leading: const Icon(Icons.add_comment),
//                         title: Text(
//                           'Gửi đề xuất',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         onTap: () {},
//                       ),

//                       ListTile(
//                         leading: const Icon(Icons.report_problem),
//                         title: Text(
//                           'Báo cáo sự cố',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         onTap: () {},
//                       ),

//                       // Riêng tư và bảo mật
//                       ListTile(
//                         leading: const Icon(Icons.block),
//                         title: Text(
//                           'Tài khoản bị chặn',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         onTap: () {},
//                       ),

//                       ListTile(
//                         leading: const Icon(Icons.remove_red_eye),
//                         title: Text(
//                           'Hiển thị tài khoản',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         onTap: () {},
//                       ),

//                       // giới thiệu
//                       const SizedBox(height: 10),
//                       ListTile(
//                         leading: const Icon(Icons.share),
//                         title: Text(
//                           'Chia sẻ Locket',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         onTap: () {},
//                       ),

//                       ListTile(
//                         leading: const Icon(Icons.star_rate),
//                         title: Text(
//                           'Đánh giá Locket',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         onTap: () {},
//                       ),
//                       ListTile(
//                         leading: const Icon(Icons.description),
//                         title: Text(
//                           'Điều khoản dịch vụ',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         onTap: () {},
//                       ),

//                       ListTile(
//                         leading: const Icon(Icons.privacy_tip),
//                         title: Text(
//                           'Chính sách quyền riêng tư',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         onTap: () {},
//                       ),

//                       // Vùng nguy hiểm
//                       const SizedBox(height: 10),
//                       const Text(
//                         'Vùng nguy hiểm',
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 18,
//                         ),
//                       ),

//                       ListTile(
//                         leading: const Icon(Icons.delete, color: Colors.red),
//                         title: Text(
//                           'Xóa tài khoản',
//                           style: TextStyle(
//                             color: Colors.red,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         onTap: () {},
//                       ),
//                       ListTile(
//                         leading: const Icon(Icons.logout),
//                         title: Text(
//                           'Đăng xuất',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         onTap: () {},
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:locket_clone/features/settings/viewmodels/settings_vm.dart';
import 'package:locket_clone/features/settings/views/widgets/utility_setting.dart';
import 'package:provider/provider.dart';
import 'package:locket_clone/features/settings/views/widgets/danger_zone.dart';
import 'package:locket_clone/features/settings/views/widgets/general_setting.dart';
import 'package:locket_clone/features/settings/views/widgets/profile_header.dart';
import 'package:locket_clone/features/settings/views/widgets/static.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Selector<SettingsViewModel, bool>(
      selector: (context, vm) => vm.isLoading,
      builder: (context, isLoading, child) {
        if (isLoading) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final vm = context.read<SettingsViewModel>();
        return Scaffold(
          appBar: AppBar(),
          body: ListView(
            children: [
              if (vm.isUpdating) const LinearProgressIndicator(),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: ProfileHeader(),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 5,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const GoldSubscriptionButton(),
                    const SizedBox(height: 10),
                    const InviteFriendsSection(),
                    const UtilitySetting(),
                    const GeneralSetting(),
                    const SupportSettingsSection(),
                    const AboutSettingsSection(),
                    const DangerZoneSection(),
                    const SizedBox(height: 40),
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
