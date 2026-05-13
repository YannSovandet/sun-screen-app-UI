import 'package:flutter/material.dart';
import 'package:skincare_project/pages/home_page.dart';

class MenuPage extends StatefulWidget {
MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
int _currentIndext = 0;

List pages = [
  HomePage(),
  Container(color: Colors.pink,),
  Container(color: Colors.deepPurple,),
  Container(color: Colors.greenAccent,),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_currentIndext],
      bottomNavigationBar: BottomNavigationBar(
        iconSize: 28,
        onTap: (index) {
          setState(() {
            _currentIndext = index;
          });
          
        },
        backgroundColor: Colors.black,
        currentIndex: _currentIndext,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white.withValues(alpha: 0.5),
        type: BottomNavigationBarType.fixed,
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.home,),label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.store,),label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.favorite_border,),label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.person,),label: ''),
      ]),
    );
  }
}