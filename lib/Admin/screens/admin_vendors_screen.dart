import 'package:flutter/material.dart';
import '../widgets/admin_list_tile.dart';

class AdminVendorsScreen extends StatelessWidget {
  const AdminVendorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vendors')),
      body: ListView(
        children: const [
          AdminListTile(
            image: 'assets/images/vendor1.png',
            name: 'Raj Jewelers',
            category: 'Gold Supplier',
            status: 'Active',
          ),
        ],
      ),
    );
  }
}
