import 'package:flutter/material.dart';

class MessageTile extends StatelessWidget {
  final String name;
  final String subtitle;

  const MessageTile({
    super.key,
    required this.name,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundImage: NetworkImage(
          "https://plus.unsplash.com/premium_photo-1688350808212-4e6908a03925?q=80&w=1169&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
        ),
      ),

      title: Text(
        name,
        style: const TextStyle(color: Colors.white),
      ),

      subtitle: Text(
        subtitle,
        style: const TextStyle(color: Colors.grey),
      ),

      trailing: 
          const Icon(Icons.camera_alt_outlined, color: Colors.white, size: 25),
    );
  }
}