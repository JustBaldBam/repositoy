import 'package:flutter/material.dart';
import 'package:mobile1/components/HomeScree.dart';
import 'package:mobile1/components/MainDrawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
      drawer: Maindrawer(),
      body: HomeScreen(),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.blue,
        selectedItemColor: Colors.black,
        showUnselectedLabels: false,
        showSelectedLabels: true,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
            tooltip: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.heart_broken),
            label: 'Home',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Home'),
        ],
      ),
    );
  }
}
