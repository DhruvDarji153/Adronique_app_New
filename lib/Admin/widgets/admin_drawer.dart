import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminDrawer extends StatelessWidget {
  const AdminDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.orange),
            child: Text('Admin Panel', style: TextStyle(color: Colors.white, fontSize: 20)),
          ),
          _drawerItem(Icons.shopping_bag, 'Products', '/admin/products'),
          _drawerItem(Icons.store, 'Vendors', '/admin/vendors'),
          _drawerItem(Icons.people, 'Customers', '/admin/customers'),
          _drawerItem(Icons.receipt_long, 'Orders', '/admin/orders'),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, String route) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () => Get.toNamed(route),
    );
  }
}
