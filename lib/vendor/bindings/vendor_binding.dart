import 'package:get/get.dart';
import '../controllers/vendor_home_controller.dart';


class VendorBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VendorHomeController());
  }
}