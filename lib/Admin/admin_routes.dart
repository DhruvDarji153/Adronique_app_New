import 'package:get/get.dart';
import 'screens/admin_products_screen.dart';
import 'screens/admin_vendors_screen.dart';
import 'screens/admin_customers_screen.dart';
import 'screens/admin_orders_screen.dart';

class AdminRoutes {
  static final routes = [
    GetPage(name: '/admin/products', page: () => const AdminProductsScreen()),
    GetPage(name: '/admin/vendors', page: () => const AdminVendorsScreen()),
    GetPage(name: '/admin/customers', page: () => const AdminCustomersScreen()),
    GetPage(name: '/admin/orders', page: () => const AdminOrdersScreen()),
  ];
}
