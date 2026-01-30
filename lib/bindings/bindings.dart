import 'package:get/get.dart';
import 'package:my_app/features/personalization/controllers/address_controller.dart';
import 'package:my_app/features/shop/controllers/product/variation_controller.dart';

import '../features/shop/controllers/checkout/checkout_controller.dart';
import '../utils/helpers/network_manager.dart';

class UBindings extends Bindings{
  @override
  void dependencies() {
    Get.put(NetworkManager());
    Get.put(VariationController());
    Get.put(CheckoutController());
    Get.put(AddressController());
  }

}