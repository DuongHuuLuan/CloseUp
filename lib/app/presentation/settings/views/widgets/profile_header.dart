import 'package:flutter/material.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SettingsViewModel>();
    final profile = vm.profile;

    final fullName =
        '${profile?.user.firstName ?? ''} ${profile?.user.lastName ?? ''}';
    final initial = profile?.user.firstName.isNotEmpty == true
        ? profile!.user.firstName[0].toUpperCase()
        : 'N';
    return Center(
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.grey,
            child: Text(
              initial,
              style: const TextStyle(fontSize: 26, color: Colors.white),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            fullName,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          TextButton(
            onPressed: () => context.push('/edit_photo'),
            child: const Text(
              'Chỉnh ảnh',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
