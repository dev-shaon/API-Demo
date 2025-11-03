import 'package:flutter/material.dart';
import 'modle.dart';

class UserDetails extends StatelessWidget {
  final UserModel user;

  const UserDetails({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.name),
      centerTitle: true,
      backgroundColor: Colors.blue,),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Text("ID: ${user.id}", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text("Name: ${user.name}", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text("Email: ${user.email}", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text("Phone: ${user.phone}", style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
