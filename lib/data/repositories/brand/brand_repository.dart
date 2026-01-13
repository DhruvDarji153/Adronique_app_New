import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../features/shop/models/brand_model.dart';
import '../../../utils/constants/keys.dart';
import '../../../utils/exceptions/firebase_exceptions.dart';
import '../../../utils/exceptions/format_exceptions.dart';
import '../../../utils/exceptions/platform_exceptions.dart';
import 'package:dio/dio.dart' as dio;

import '../../../utils/helpers/helper_functions.dart';
import '../../services/cloudinary_services.dart';

class BrandRepository extends GetxController{
  static BrandRepository get instance => Get.find();

  /// Variables
  final _db = FirebaseFirestore.instance;
  final _cloudinaryServices = Get.put(CloudinaryServices());


  ///  Function to upload all brands
  Future<void> uploadBrands(List<BrandModel> brands) async {
    try{

      for(BrandModel brand in brands){

        // convert asset path to File
        File brandImage = await UHelperFunctions.assetToFile(brand.image);

        // upload brand image to cloudinary
        dio.Response response = await _cloudinaryServices.uploadImage(brandImage, UKeys.brandsFolder);
        if(response.statusCode == 200){
          brand.image = response.data['url'];
        }

        // store data to Firebase Fire store
        await _db.collection(UKeys.brandsCollection).doc(brand.id).set(brand.toJson());

        print('Brand ${brand.name} uploaded successfully');
      }

    }on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on FormatException catch(_){
      throw UFormatException();
    } on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    } catch(e){
      throw 'Something went wrong. Please try again';
    }
  }

}