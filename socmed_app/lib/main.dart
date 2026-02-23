import 'package:flutter/material.dart';
import 'screens/feed_screen.dart';
import 'screens/menu_screen.dart'; // <-- correct import

void main() {
  runApp(SocMedApp());
}

class SocMedApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JANG TALK',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: Colors.black,
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Expanded(
            flex: 4, // Feed takes most of the space
            child: FeedScreen(),
          ),
          Container(
            width: 80, // Sidebar width
            color: Colors.grey[900],
            child: MenuScreen(), // <-- use MenuScreen from screens
          ),
        ],
      ),
    );
  }
}