import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: Text("Мэдэгдэл", 
                textAlign: TextAlign.center, 
                style: TextStyle(color: Colors.grey[900], fontSize: 18),),
                content: Text("Таны профайл"),
                backgroundColor: Colors.white,
                actions: [
                  TextButton(
                    child: Text("Хаах"),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              );
            },
          );
        },
        child: Text('Profile', style: TextStyle(color: Colors.black)),
      ),
    );
  }
}
