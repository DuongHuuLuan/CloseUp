import 'package:flutter/material.dart';
import 'package:locket_clone/core/features/shared/custom_button.dart';

class FriendPage extends StatelessWidget {
  const FriendPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Column(
        // crossAxisAlignment: CrossAxisAlignment.center, // giữa theo chiều ngang
        children: [
          Center(
            child: Column(
              children: [
                const SizedBox(height: 15,),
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


          //

    
        ],
      ),
    );
  }
}
