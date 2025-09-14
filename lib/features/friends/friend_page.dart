import 'package:flutter/material.dart';
import 'package:locket_clone/shared/widgets/custom_button.dart';

final List<String> users = ['An', 'Bình', 'Chi', 'Dũng', 'Hà'];

class FriendPage extends StatelessWidget {
  const FriendPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(
            child: Column(
              children: [
                const SizedBox(height: 15),
                Text(
                  'Your Friends',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),
                Text('x out of 20 friends added'),
              ],
            ),
          ),
          //search

          //
          const SizedBox(height: 15),
          Align(
            alignment: AlignmentGeometry.centerLeft,
            child: Padding(
              padding: EdgeInsetsGeometry.only(left: 15),
              child: Text(
                'Find friends from other apps',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
          ),
          const SizedBox(height: 15),
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    CustomButton(
                      icon: Icons.messenger,
                      btnWidth: 60,
                      btnHeight: 60,
                      radius: 30,
                      iconSize: 30,
                      onPressed: () {},
                    ),
                    Text('Messenger'),
                  ],
                ),
                Column(
                  children: [
                    CustomButton(
                      icon: Icons.messenger,
                      btnWidth: 60,
                      btnHeight: 60,
                      radius: 30,
                      iconSize: 30,
                      onPressed: () {},
                    ),
                    Text('Zalo'),
                  ],
                ),
                Column(
                  children: [
                    CustomButton(
                      icon: Icons.messenger,
                      btnWidth: 60,
                      btnHeight: 60,
                      radius: 30,
                      iconSize: 30,
                      onPressed: () {},
                    ),
                    Text('Instagram'),
                  ],
                ),
                Column(
                  children: [
                    CustomButton(
                      icon: Icons.share,
                      btnWidth: 60,
                      btnHeight: 60,
                      radius: 30,
                      iconSize: 30,
                      onPressed: () {},
                    ),
                    Text('Others'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Align(
            alignment: AlignmentGeometry.centerLeft,
            child: Padding(
              padding: EdgeInsetsGeometry.only(left: 15),
              child: Text(
                'Your Friends',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
          ),

          //list tile
          Expanded(
            child: ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    child: Text(users[index][0]), // ký tự đầu
                  ),
                  title: Text(users[index]),
                  subtitle: Text('Người bạn số ${index + 1}'),
                  onTap: () {
                    print('Bạn chọn ${users[index]}');
                  },
                );
              },
            ),
          ),

          //
        ],
      ),
    );
  }
}
