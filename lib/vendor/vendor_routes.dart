import 'package:get/get.dart';
import 'bindings/vendor_binding.dart';
import 'screens/vendor_home_screen.dart';


class VendorRoutes {
  static final routes = [
    GetPage(
      name: '/vendor',
      page: () => const VendorHomeScreen(),
      binding: VendorBinding(),
    ),
  ];
}