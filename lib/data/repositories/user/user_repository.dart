import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:my_app/data/repositories/authentication_repository.dart';
import 'package:my_app/data/services/cloudinary_services.dart';
import 'package:my_app/features/authentication/models/user_model.dart';
import 'package:my_app/utils/constants/apis.dart';
import 'package:my_app/utils/constants/keys.dart';
import 'package:my_app/utils/exceptions/format_exceptions.dart';
import '../../../utils/exceptions/firebase_auth_exceptions.dart';
import '../../../utils/exceptions/firebase_exceptions.dart';
import '../../../utils/exceptions/platform_exceptions.dart';
import 'package:dio/dio.dart' as dio;

class UserRepository extends GetxController{
  static UserRepository get instance => Get.find();

  ///  variable for db
  final _db = FirebaseFirestore.instance;
  final _cloudinaryServices = Get.put(CloudinaryServices());


  /// function to data store user register
  Future<void> saveUserRecord(UserModel user) async{
    try{

     await _db.collection(UKeys.userCollection).doc(user.id).set(user.toJson());

    } on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    } catch(e){
      throw 'Something went Wrong. Please Try Again';
    }
  }

  /// Fetch User details from the firebase
  Future<UserModel> fetchUserDetails() async{
    try{

    final documentSnapshot = await _db.collection(UKeys.userCollection).doc(AuthenticationRepository.instance.currentUser!.uid).get();

    if(documentSnapshot.exists){
      UserModel user = UserModel.fromSnapshot(documentSnapshot);
      return user;
    }

    return UserModel.empty();


    } on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    } catch(e){
      throw 'Something went Wrong. Please Try Again';
    }
  }

  /// Function to update user single field
  Future<void> updateSingleField(Map<String, dynamic> map) async{
    try{
     await _db.collection(UKeys.userCollection).doc(AuthenticationRepository.instance.currentUser!.uid).update(map);
    }  on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on FormatException catch(_){
      throw UFormatException();
    } on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    } catch(e){
      throw 'Something went Wrong. Please Try Again';
    }
  }

  /// Function to Delete user single field
  Future<void> removeUserRecord(String userId) async{
    try{
     await _db.collection(UKeys.userCollection).doc(userId).delete();
    }  on FirebaseAuthException catch(e){
      throw UFirebaseAuthException(e.code).message;
    } on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on FormatException catch(_){
      throw UFormatException();
    } on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    } catch(e){
      throw 'Something went Wrong. Please Try Again';
    }
  }

  /// Function to upload user profile picture
  Future<dio.Response> uploadImage(File image) async{
    try{

      dio.Response response = await _cloudinaryServices.uploadImage(image, UKeys.profileFolder);

      return response;

    }catch(e){
      throw 'Failed to upload Profile Picture. Please try again.';
    }
  }

  /// Delete image for save storage
  Future<dio.Response> deleteProfilePicture (String publicId) async{
    try{

      dio.Response response = await _cloudinaryServices.deleteImage(publicId);

      return response;
    }catch(e){
      throw 'Something went Wrong. Please try again';
    }
  }
}