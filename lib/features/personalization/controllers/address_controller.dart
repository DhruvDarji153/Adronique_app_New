import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/common/widgets/texts/section_heading.dart';
import 'package:my_app/data/repositories/address/address_repository.dart';
import 'package:my_app/features/personalization/models/address_model.dart';
import 'package:my_app/features/personalization/screens/address/widgets/single_address.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/helpers/cloud_helper_functions.dart';
import 'package:my_app/utils/helpers/network_manager.dart';
import 'package:my_app/utils/popups/full_screen_loader.dart';
import 'package:my_app/utils/popups/snackbar_helpers.dart';

import '../../../common/widgets/loaders/circular_loader.dart';

class AddressController extends GetxController {
  static AddressController get instance => Get.find();

  /// Vareiables
  final _repository = Get.put(AddressRepository());
  Rx<AddressModel> selectedAddress = AddressModel.empty().obs;
  RxBool refreshData = false.obs;

  final name = TextEditingController();
  final phoneNumber = TextEditingController();
  final street = TextEditingController();
  final postalCode = TextEditingController();
  final city = TextEditingController();
  final state = TextEditingController();
  final country = TextEditingController();

  GlobalKey<FormState> addressFormKey = GlobalKey<FormState>();

  /// Function to add new address of the user
  Future<void> addNewAddress() async {
    try {
      // start loading
      UFullScreenLoader.openLoadingDialog(
          'Storing Address...', 'assets/animations/loading.json');

      // check internet connection
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        UFullScreenLoader.stopLoading();
        return;
      }

      // Form Validation
      if (!addressFormKey.currentState!.validate()) {
        UFullScreenLoader.stopLoading();
        return;
      }

      // create Address Model
      AddressModel address = AddressModel(
          id: '',
          name: name.text.trim(),
          phoneNumber: phoneNumber.text.trim(),
          street: street.text.trim(),
          postalCode: postalCode.text.trim(),
          city: city.text.trim(),
          state: state.text.trim(),
          country: country.text.trim(),
          dateTime: DateTime.now(),

      );

      // Save Address
      String addressId = await _repository.addAddress(address);

      // update address id
      address.id = addressId;

      // Update selected address
      selectedAddress(address);

      // Stop Loading
      UFullScreenLoader.stopLoading();

      // Show Success message
      USnackBarHelpers.successSnackBar(title: 'Congratulations', message: 'Your Address has been save Successfully.');

      // Refresh Address Data
      refreshData.toggle();

      // reset field
      resetFormFields();

      // Go Back
      Navigator.pop(Get.context!);
      Navigator.pop(Get.context!);

    } catch (e) {
      UFullScreenLoader.stopLoading();
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
    }
  }

  /// Function to get all address of specific user
  Future<List<AddressModel>> getAllAddresses() async{
    try{

      List<AddressModel> addresses = await _repository.fetchUserAddresses();
      selectedAddress.value = addresses.firstWhere((address) => address.selectedAddress, orElse: () => AddressModel.empty());
      return addresses;
    }catch(e){
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
      return [];
    }
  }

  /// Function to select address
  Future<void> selectAddress(AddressModel newSelectedAddress) async{
    try{
      // start loading
      Get.defaultDialog(
        title: '',
        onWillPop: () async => false,
        barrierDismissible: false,
        backgroundColor: Colors.transparent,
        content: UCircularLoader()
      );

      // unselected the already selected address
      if(selectedAddress.value.id.isNotEmpty){
        await _repository.updateSelectedField(selectedAddress.value.id, false);
      }

      // assign selected address
      newSelectedAddress.selectedAddress = true;
      selectedAddress.value = newSelectedAddress;

      // Set the Selected Address to true in the firebase
      await _repository.updateSelectedField(selectedAddress.value.id, true);

      // Go Back
      Get.back();

    }catch(e){
      Get.back();
      USnackBarHelpers.errorSnackBar(title: 'failed!', message: e.toString());
    }
  }

  /// Function to show Bottom Sheet to select address
  Future<void> selectNewAddressBottomSheet(BuildContext context){
    return showModalBottomSheet(context: context, builder: (context) => SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.all(USizes.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            USectionHeading(title: 'Select Address', showActionButton: false),
            SizedBox(height: USizes.spaceBtwItems),
            FutureBuilder(
                future: getAllAddresses(),
                builder: (context, snapshot) {

                  /// Handle Error, Loading, Empty State
                  final widget = UCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot);
                  if(widget != null) return widget;

                  return ListView.separated(
                      physics: NeverScrollableScrollPhysics(),
                      separatorBuilder: (context, index) => SizedBox(height: USizes.spaceBtwItems),
                    shrinkWrap: true,
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, index) => USingleAddress(address: snapshot.data![index], onTap: (){
                      selectedAddress(snapshot.data![index]);
                      Get.back();
                    }),
                  );
                },
            ),
          ],
        ),
      ),
    ));
  }

  /// Function to reset all field of the form
  void resetFormFields(){
    name.clear();
    phoneNumber.clear();
    street.clear();
    postalCode.clear();
    city.clear();
    state.clear();

    addressFormKey.currentState!.reset();
  }
}