import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              child: Center(
                child: Text(
                  'Товч',
                  style: TextStyle(color: Colors.white, fontSize: 28),
                ),
              ),
              decoration: BoxDecoration(
                // borderRadius: BorderRadius.circular(15.0),
                color: Colors.grey[300],
                shape: BoxShape.circle,
                // border: Border.all(
                //   color: Colors.grey.shade500,
                //   width: 2
                // ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade500,
                    offset: Offset(4.0, 4.0),
                    blurRadius: 15.0,
                    spreadRadius: 1.0,
                  ),
                  BoxShadow(
                    color: Colors.white,
                    offset: Offset(-4.0, -4.0),
                    blurRadius: 15.0,
                    spreadRadius: 1.0,
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: Container(decoration: BoxDecoration(color: Colors.tealAccent)),
        ),
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            width: double.infinity,
            decoration: BoxDecoration(),
            child: Text('da'),
          ),
        ),
      ],
    );
  }
}
