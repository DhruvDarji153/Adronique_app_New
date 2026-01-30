import 'package:flutter/material.dart';


class VendorDrawer extends StatelessWidget {
  const VendorDrawer({super.key});


  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: const [
          DrawerHeader(child: Text('Vendor Menu')),
          ListTile(title: Text('Dashboard')),
          ListTile(title: Text('My Products')),
          ListTile(title: Text('Orders')),
          ListTile(title: Text('Profile')),
        ],
      ),
    );
  }
}