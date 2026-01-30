import 'package:flutter/material.dart';

class AdminListTile extends StatelessWidget {
  final String image;
  final String name;
  final String category;
  final String status;

  const AdminListTile({
    super.key,
    required this.image,
    required this.name,
    required this.category,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(backgroundImage: AssetImage(image)),
      title: Text(name),
      subtitle: Text(category),
      trailing: Chip(
        label: Text(status),
        backgroundColor: status == 'Active' || status == 'Delivered'
            ? Colors.green.shade100
            : Colors.red.shade100,
      ),
    );
  }
}
