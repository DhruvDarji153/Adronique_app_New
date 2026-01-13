import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_app/data/repositories/authentication_repository.dart';
import 'package:my_app/data/repositories/user/user_repository.dart';
import 'package:my_app/features/authentication/models/user_model.dart';
import 'package:my_app/features/authentication/screens/login/login.dart';
import 'package:my_app/features/personalization/screens/edit_profile/widgets/re_authenticate_user_form.dart';
import 'package:my_app/utils/constants/sizes.dart';
import 'package:my_app/utils/helpers/network_manager.dart';
import 'package:my_app/utils/popups/full_screen_loader.dart';
import 'package:my_app/utils/popups/snackbar_helpers.dart';
import 'package:dio/dio.dart' as dio;

class UserController extends GetxController {
  static UserController get instance => Get.find();

  /// Variables
  final _userRepository = Get.put(UserRepository());
  Rx<UserModel> user = UserModel.empty().obs;
  RxBool profileLoading = false.obs;
  RxBool isProfileUploading = false.obs;

  /// Reauthentication form variables
  final email = TextEditingController();
  final password = TextEditingController();
  final reAuthFormKey = GlobalKey<FormState>();
  RxBool isPasswordVisible = false.obs;

  @override
  void onInit() {
    fetchUserDetails();
    super.onInit();
  }

  /// Function to save user records
  Future<void> saveUserRecord(UserCredential userCredential) async {
    try {

      await fetchUserDetails();

      if(user.value.id.isEmpty){

        final nameParts = UserModel.nameParts(userCredential.user!.displayName);
        final username = '${userCredential.user!.displayName}23451';

        // create user model
        UserModel userModel = UserModel(
          id: userCredential.user!.uid,
          firstName: nameParts[0],
          lastName: nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '',
          username: username,
          email: userCredential.user!.email ?? '',
          phoneNumber: userCredential.user!.phoneNumber ?? '',
          profilePicture: userCredential.user!.photoURL ?? '',
        );

        // save user record
        await _userRepository.saveUserRecord(userModel);
      }

    } catch (e) {
      USnackBarHelpers.warningSnackBar(
        title: 'Data not Saved',
        message: 'Something went Wrong when Saving your Information.',
      );
    }
  }

  Future<void> fetchUserDetails() async {
    try {
      profileLoading.value = true;
      UserModel user = await _userRepository.fetchUserDetails();
      this.user(user);
    } catch (e) {
      user(UserModel.empty());
    } finally {
      profileLoading.value = false;
    }
  }

  /// Pop up delete account
  void deleteAccountWarningPopup() {
    Get.defaultDialog(
      contentPadding: EdgeInsets.all(USizes.md),
      title: 'Delete Account',
      middleText: 'Are you sure You want Delete an Account Permanently ?',
      confirm: ElevatedButton(
        onPressed: () => deleteUserAccount(),
        style: ElevatedButton.styleFrom(backgroundColor: Colors.red, side: BorderSide(color: Colors.red)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: USizes.lg),
          child: Text('Delete'),
        ),
      ),
      cancel: OutlinedButton(
        onPressed: () => Get.back(),
        child: Text('Cancle'),
      ),
    );
  }

  /// Delete Account
  Future<void> deleteUserAccount() async{
    try{

      // Start Loading
      UFullScreenLoader.openLoadingDialog('Processing...', 'assets/animations/loading.json');

      // Re Authentication before delete
      final authRepository = AuthenticationRepository.instance;
      final provider = authRepository.currentUser!.providerData.map((e) => e.providerId).first;

      // if login using gmail
      if(provider == 'google.com'){
        await authRepository.signInWithGoogle();
        await authRepository.deleteAccount();
        UFullScreenLoader.stopLoading();
        Get.offAll(() => LoginScreen());

      }
      // if manually add email and password
      else if(provider == 'password'){
        UFullScreenLoader.stopLoading();
        Get.to(() => ReAuthenticateUserForm());
      }

    } catch(e){
      UFullScreenLoader.stopLoading();
      USnackBarHelpers.errorSnackBar(title: 'Error', message: e.toString());
    }
  }

  /// ReAuthentication
  Future<void> reAuthenticateUser() async{
    try{
      // start loading
      UFullScreenLoader.openLoadingDialog('Processing', 'assets/animations/loading.json');

      // Check Connectivity
      bool isConnected= await NetworkManager.instance.isConnected();
      if(!isConnected){
        UFullScreenLoader.stopLoading();
        return;
      }

      // form validation
      if(!reAuthFormKey.currentState!.validate()){
        UFullScreenLoader.stopLoading();
        return;
      }

      // Re authenticate user and password
      await AuthenticationRepository.instance.reAuthenticateUserWithEmailAndPassword(email.text.trim(), password.text.trim());

      // Delete Account
      await AuthenticationRepository.instance.deleteAccount();

      //stop loading
      UFullScreenLoader.stopLoading();

      // Redirect
      Get.offAll(() => LoginScreen());

    }catch(e){
      //stop loading
      UFullScreenLoader.stopLoading();
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
    }
  }

  /// Update user profile from the gallary
  Future<void> updateUserProfilePicture() async{
    try{

      // start loading
      isProfileUploading.value = true;

      // pick image from the media
      XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery, maxHeight: 512, maxWidth: 512);
      if(image == null) return;

      // convert XFile to file
      File file = File(image.path);

      // delete user current profile picture
      if(user.value.publicId.isNotEmpty){
        await _userRepository.deleteProfilePicture(user.value.publicId);
      }

      // Upload Profile Picture to Cloudinary
     dio.Response response = await _userRepository.uploadImage(file);
     if(response.statusCode == 200){

       // Get Data
       final data = response.data;
       final imageUrl = data['url'];
       final publicId = data['public_id'];

       // update profile picture from Fire Store
       await _userRepository.updateSingleField({'profilePicture' : imageUrl, 'publicId' : publicId});

       // update profile picture and profileid from Rxuser
       user.value.profilePicture = imageUrl;
       user.value.publicId = publicId;
       user.refresh();
       
       // Success message
       USnackBarHelpers.successSnackBar(title: 'Congratulations', message: 'Profile Picture Updated Successfully');

     }else{
       throw 'Failed to Upload profile Picture. Please try Again';
     }

    }catch(e){
      USnackBarHelpers.errorSnackBar(title: 'Failed', message: e.toString());
    }finally{
      isProfileUploading.value = false;
    }
  }


}
