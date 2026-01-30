import 'package:flutter/material.dart';
import '../widgets/admin_list_tile.dart';

class AdminOrdersScreen extends StatelessWidget {
  const AdminOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: ListView(
        children: const [
          AdminListTile(
            image: 'assets/images/product1.png',
            name: 'Order #1023',
            category: 'Gold Ring',
            status: 'Delivered',
          ),
          AdminListTile(
            image: 'assets/images/product2.png',
            name: 'Order #1024',
            category: 'Necklace',
            status: 'Pending',
          ),
        ],
      ),
    );
  }
}
