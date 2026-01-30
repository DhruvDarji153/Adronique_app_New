import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:my_app/common/widgets/screen/success_screen.dart';
import 'package:my_app/data/repositories/authentication_repository.dart';
import 'package:my_app/data/repositories/order/order_repository.dart';
import 'package:my_app/features/personalization/controllers/address_controller.dart';
import 'package:my_app/features/shop/controllers/cart/cart_controller.dart';
import 'package:my_app/features/shop/controllers/checkout/checkout_controller.dart';
import 'package:my_app/features/shop/models/order_model.dart';
import 'package:my_app/navigation_menu.dart';
import 'package:my_app/utils/constants/enums.dart';
import 'package:my_app/utils/constants/images.dart';
import 'package:my_app/utils/popups/full_screen_loader.dart';
import 'package:my_app/utils/popups/snackbar_helpers.dart';

class OrderController extends GetxController{
  static OrderController get instance => Get.find();

  /// variables
  final cartController = CartController.instance;
  final checkoutController = CheckoutController.instance;
  final addressController = AddressController.instance;
  final _repository = Get.put(OrderRepository());

  Future<void> processOrder(double totalAmount) async{
    try{
      // start loading
      UFullScreenLoader.openLoadingDialog('Processing your order', 'assets/animations/loading.json');

      // check user existence
      String usedId = AuthenticationRepository.instance.currentUser!.uid;
      if(usedId.isEmpty) return;

      // create order Model
      OrderModel order = OrderModel(
          id: UniqueKey().toString(),
          status: OrderStatus.pending,
          items: cartController.cartItems.toList(),
          totalAmount: totalAmount,
          orderDate: DateTime.now(),
        userId: usedId,
        paymentMethod: checkoutController.selectedPaymentMethod.value.name,
        address: addressController.selectedAddress.value,
        deliveryDate: DateTime.now()
      );

      await _repository.saveOrder(order);

      cartController.clearCart();

      // Show success message
      Get.to(() => SuccessScreen(
          title: 'Payment Success',
          subTitle: 'Your item will be Shipped Soon!',
          image: UImages.successfulPaymentIcon,
          onTap: () => Get.offAll(() => NavigationMenu())));
    }catch(e){
      USnackBarHelpers.errorSnackBar(title: 'Order Failed!', message: e.toString());
    }
  }

  Future<List<OrderModel>> fetchUserOrders() async{
    try{
      final orders = _repository.fetchUserOrders();
      return orders;
    }catch(e){
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
      return [];
    }
  }
}