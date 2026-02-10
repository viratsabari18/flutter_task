import 'package:flutter/material.dart';
import '../models/user.dart';

class UserDetailPage extends StatelessWidget {
  final User user;

  const UserDetailPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("User Details")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(user.image),
            ),
            const SizedBox(height: 20),
            Text(
              "${user.firstName} ${user.lastName}",
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 10),
            Text(user.email),
            const SizedBox(height: 10),
            Text(user.phone.isEmpty
                ? "No phone available"
                : user.phone),
          ],
        ),
      ),
    );
  }
}
