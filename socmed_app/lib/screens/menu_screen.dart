import 'package:flutter/material.dart';

class MenuScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        // Profile picture
        IconButton(
          iconSize: 50,
          icon: CircleAvatar(
            radius: 25,
            backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=10'),
          ),
          onPressed: () {
            // Profile clicked (you can add picker later)
          },
        ),
        SizedBox(height: 20),
        // Profile settings
        IconButton(
          iconSize: 40,
          icon: Icon(Icons.person, color: Colors.white),
          onPressed: () {},
        ),
        SizedBox(height: 20),
        // Settings
        IconButton(
          iconSize: 40,
          icon: Icon(Icons.settings, color: Colors.white),
          onPressed: () {},
        ),
        SizedBox(height: 20),
        // Logout
        IconButton(
          iconSize: 40,
          icon: Icon(Icons.logout, color: Colors.white),
          onPressed: () {},
        ),
      ],
    );
  }
}