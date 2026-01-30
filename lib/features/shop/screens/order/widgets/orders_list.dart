import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_app/common/widgets/custom_shapes/rounded_container.dart';
import 'package:my_app/common/widgets/loaders/animation_loader.dart';
import 'package:my_app/features/shop/controllers/order/order_controller.dart';
import 'package:my_app/features/shop/models/order_model.dart';
import 'package:my_app/navigation_menu.dart';
import 'package:my_app/utils/constants/colors.dart';
import 'package:my_app/utils/constants/images.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/helpers/cloud_helper_functions.dart';
import 'package:my_app/utils/helpers/helper_functions.dart';

class UOrdersListItems extends StatelessWidget {
  const UOrdersListItems({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    final controller = Get.put(OrderController());
    return FutureBuilder(
        future: controller.fetchUserOrders(),
        builder: (context, snapshot) {

          /// Handle Error, Loading and Empty State
          final nothingFound = UAnimationLoader(text: 'No Order Yet!',
              showActionButton: true,
              actionText: "Let's Fill it",
              animation: UImages.pencilAnimation,
              onActionPressed: () => Get.offAll(() => NavigationMenu()),
          );
          final widget = UCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot,nothingFound: nothingFound);
          if(widget != null) return widget;


          List<OrderModel> orders = snapshot.data!;

          return ListView.separated(
            separatorBuilder: (context, index) => SizedBox(height: USizes.spaceBtwItems),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              OrderModel order = orders[index];
              return URoundedContainer(
                showBorder: true,
                backgroundColor: dark ? UColors.dark : UColors.light,
                padding: EdgeInsets.all(USizes.md),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// Row - 1
                    Row(
                      children: [

                        /// Ship Icon
                        Icon(Iconsax.ship),
                        SizedBox(width: USizes.spaceBtwItems / 2),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// Title
                              Text(order.orderStatusText, style: Theme.of(context).textTheme.bodyLarge!.apply(color: UColors.primary, fontWeightDelta: 1)),

                              /// Book Date
                              Text(order.formattedOrderDate, style: Theme.of(context).textTheme.titleMedium),
                            ],
                          ),
                        ),
                        IconButton(onPressed: (){}, icon: Icon(Iconsax.arrow_right_34,size: USizes.iconSm)),
                      ],
                    ),
                    SizedBox(height: USizes.spaceBtwItems),

                    /// Row - 2
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [

                              /// Tag Icons
                              Icon(Iconsax.tag),
                              SizedBox(width: USizes.spaceBtwItems / 2),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [

                                    /// order and order number
                                    Text('Order', style: Theme.of(context).textTheme.labelMedium),
                                    Text(order.id, style: Theme.of(context).textTheme.titleMedium),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        Expanded(
                          child: Row(
                            children: [

                              /// Calender Icon
                              Icon(Iconsax.calendar),
                              SizedBox(width: USizes.spaceBtwItems / 2),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [

                                    /// Shipping date and deliverd date
                                    Text('Shipping Date', style: Theme.of(context).textTheme.labelMedium),
                                    Text(order.formattedDeliveryDate, style: Theme.of(context).textTheme.titleMedium),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                      ],
                    ),
                  ],
                ),
              );
            },);
        },
    );
  }
}
