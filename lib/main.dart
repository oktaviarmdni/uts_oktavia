import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'pages/dashboard.dart';
import 'pages/profile.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;

  final pages = [DashboardPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UTS Flutter',
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xfff8fafc),
        fontFamily: 'Poppins',
      ),
      home: Scaffold(
        body: pages[currentIndex],
        bottomNavigationBar: Container(
          margin: EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white,
            boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
          ),
          child: SalomonBottomBar(
            currentIndex: currentIndex,
            onTap: (i) => setState(() => currentIndex = i),
            items: [
              SalomonBottomBarItem(
                icon: Icon(Icons.menu_book),
                title: Text("List"),
                selectedColor: Colors.blue,
              ),
              SalomonBottomBarItem(
                icon: Icon(Icons.person),
                title: Text("Profile"),
                selectedColor: Colors.deepPurple,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
