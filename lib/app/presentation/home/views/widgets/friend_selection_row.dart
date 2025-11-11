import 'package:flutter/material.dart';
import 'package:locket_clone/app/domain/models/profile.dart';
import 'package:locket_clone/app/presentation/friends/viewmodels/friend_vm.dart';
import 'package:provider/provider.dart';

class FriendSelectionRow extends StatelessWidget {
  final List<Profile> selectedFriends;
  final bool sendToAll;
  final VoidCallback onToggleSelectAll;
  final void Function(Profile) onToggleFriend;
  final List<Profile> allFriends;

  const FriendSelectionRow({
    super.key,
    required this.allFriends,
    required this.selectedFriends,
    required this.sendToAll,
    required this.onToggleSelectAll,
    required this.onToggleFriend,
  });

  @override
  Widget build(BuildContext context) {
    final friendProfiles = allFriends;

    if (friendProfiles.isEmpty) {
      return Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text("Không có bạn bè"),
        ),
      );
    }

    return ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      children: [
        GestureDetector(
          onTap: onToggleSelectAll,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            margin: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: sendToAll ? Colors.blue : Colors.grey[300],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  sendToAll ? Icons.check_box : Icons.check_box_outline_blank,
                  color: sendToAll ? Colors.white : Colors.black,
                ),
                const SizedBox(width: 8),
                Text(
                  'Tất cả',
                  style: TextStyle(
                    color: sendToAll ? Colors.white : Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        ...friendProfiles.map((friend) {
          final selected = selectedFriends.any((f) => f.id == friend.id);
          return GestureDetector(
            onTap: () => onToggleFriend(friend),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              margin: const EdgeInsets.symmetric(horizontal: 6),
              decoration: BoxDecoration(
                color: selected ? Colors.blue : Colors.grey[300],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundImage:
                        (friend.avatarUrl != null &&
                            friend.avatarUrl!.isNotEmpty)
                        ? NetworkImage(friend.avatarUrl!)
                        : null,
                    child:
                        (friend.avatarUrl == null || friend.avatarUrl!.isEmpty)
                        ? Text(
                            (friend.username ?? friend.id)
                                .substring(0, 1)
                                .toUpperCase(),
                          )
                        : null,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    friend.username ?? friend.id,
                    style: TextStyle(
                      color: selected ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }
}
