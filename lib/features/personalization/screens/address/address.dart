import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/appbar/appbar.dart';
import 'package:my_app/features/personalization/controllers/address_controller.dart';
import 'package:my_app/features/personalization/models/address_model.dart';
import 'package:my_app/features/personalization/screens/address/add_new_address.dart';
import 'package:my_app/features/personalization/screens/address/widgets/single_address.dart';
import 'package:my_app/utils/constants/colors.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/helpers/cloud_helper_functions.dart';

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddressController());
    return Scaffold(
      /// Appbar heading
      appBar: UAppBar(
        showBackArrow: true,
        title: Text(
          'Addresses',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),

      /// Body
      body: SingleChildScrollView(
        child: Padding(
          padding: UPadding.screenPadding,
          child: Obx(
              () => FutureBuilder(
                key: Key(controller.refreshData.value.toString()),
                future: controller.getAllAddresses(),
                builder: (context, snapshot) {

                  /// Handle Error, Loading, Empty
                  final widget = UCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot);
                  if(widget != null) return widget;


                  /// Data Found Address
                  List<AddressModel> addresses = snapshot.data!;
                  return ListView.separated(
                    shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return USingleAddress(
                          onTap: () => controller.selectAddress(addresses[index]),
                            address : addresses[index]
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(height: USizes.spaceBtwItems),
                      itemCount: addresses.length,


                  );
                },
            ),
          )
        ),
      ),

      /// Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => AddNewAddressScreen()),
        backgroundColor: UColors.primary,
        child: Icon(Iconsax.add),
      ),
    );
  }
}
