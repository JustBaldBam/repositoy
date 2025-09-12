import 'package:flutter/material.dart';

class Maindrawer extends StatefulWidget {
  const Maindrawer({super.key});

  @override
  State<Maindrawer> createState() => _MaindrawerState();
}

class _MaindrawerState extends State<Maindrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.grey[300],
        child: DrawerHeader(child: Text('Drawer Header Bilguun')),
      ),
    );
  }
}
