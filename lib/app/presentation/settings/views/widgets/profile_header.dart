import 'package:flutter/material.dart';
import 'package:locket_clone/app/presentation/settings/viewmodels/settings_vm.dart';
import 'package:locket_clone/app/presentation/shared/custom_avatar.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:locket_clone/app/core/styles/fonts.dart';
import 'package:locket_clone/app/core/styles/themes.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final color = AppThemes.colors(context);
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
          CustomAvatar(
            context: context,
            name: fullName,
            diameter: 80,
            statusThick: 4,
            imageUrl: profile?.user.avatarUrl ?? null,
          ),
          const SizedBox(height: 4),
          Text(fullName, style: AppFonts.style.headlineSmall.normal(context)),
          const SizedBox(height: 2),
          TextButton(
            onPressed: () => context.push('/edit_photo'),
            child: Text(
              'Chỉnh ảnh',
              style: AppFonts.style.bodyLarge.primary(context),
            ),
          ),
        ],
      ),
    );
  }
}
