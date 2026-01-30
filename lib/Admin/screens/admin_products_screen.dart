import 'package:flutter/material.dart';
import '../widgets/admin_list_tile.dart';

class AdminProductsScreen extends StatelessWidget {
  const AdminProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: ListView(
        children: const [
          AdminListTile(
            image: 'assets/images/product1.png',
            name: 'Gold Ring',
            category: 'Ring',
            status: 'Active',
          ),
          AdminListTile(
            image: 'assets/images/product2.png',
            name: 'Diamond Necklace',
            category: 'Necklace',
            status: 'Inactive',
          ),
        ],
      ),
    );
  }
}
