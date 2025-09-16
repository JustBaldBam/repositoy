import 'package:flutter/material.dart';
import 'package:mobile1/components/HomeScreen.dart';
import 'package:mobile1/components/MainDrawer.dart';
import 'package:mobile1/screens/ProfileScreen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectIndex = 0;

  void _navigateBottom(int index) {
    setState(() {
      _selectIndex = index;
    });
  }

  final List<Widget> _pages = [
    Center(child: Text('Home Page')),
    Center(child: Text('Search')),
    Center(child: Text('Heart')),
    Center(child: Text('Profile Screen')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        title: Text(
          'Миний анхны апп',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        centerTitle: false,
        backgroundColor: Colors.pinkAccent,
        elevation: 1,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.youtube_searched_for, color: Colors.white),
                  onPressed: () => {},
                ),

                IconButton(
                  icon: Icon(Icons.person, color: Colors.white),
                  onPressed: () => {},
                ),
              ],
            ),
          ),
        ],
      ),
      // drawer: Maindrawer(),
      body: _pages[_selectIndex],

      bottomNavigationBar: BottomNavigationBar(
        unselectedItemColor: Colors.white,
        currentIndex: _selectIndex,
        onTap: _navigateBottom,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.blue,
        selectedItemColor: Colors.black,
        selectedFontSize: 14,
        showUnselectedLabels: false,
        showSelectedLabels: true,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
            tooltip: 'Heart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.heart_broken),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Home',
            activeIcon: Icon(Icons.person_outline_rounded),
            backgroundColor: Colors.amber,
          ),
        ],
      ),
    );
  }
}
