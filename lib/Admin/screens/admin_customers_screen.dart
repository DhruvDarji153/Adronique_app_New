import 'package:flutter/material.dart';
import '../widgets/admin_list_tile.dart';

class AdminCustomersScreen extends StatelessWidget {
  const AdminCustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customers')),
      body: ListView(
        children: const [
          AdminListTile(
            image: 'assets/images/user1.png',
            name: 'Dhruv Darji',
            category: 'Premium',
            status: 'Active',
          ),
        ],
      ),
    );
  }
}
