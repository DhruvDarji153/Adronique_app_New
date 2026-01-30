import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:my_app/data/services/cloudinary_services.dart';
import 'package:my_app/features/shop/models/brand_category_model.dart';
import 'package:my_app/features/shop/models/brand_model.dart';
import 'package:my_app/utils/constants/keys.dart';
import 'package:my_app/utils/exceptions/firebase_exceptions.dart';
import 'package:my_app/utils/exceptions/format_exceptions.dart';
import 'package:my_app/utils/exceptions/platform_exceptions.dart';
import 'package:my_app/utils/helpers/helper_functions.dart';
import 'package:dio/dio.dart' as dio;

class BrandRepository extends GetxController{
  static BrandRepository get instance => Get.find();

  /// variables

  final _db = FirebaseFirestore.instance;
  final _cloudinaryServices = Get.put(CloudinaryServices());

  /// function to upload all vendor brand

  Future<void> uploadBrands(List<BrandModel> brands) async{
    try{

      for(BrandModel brand in brands){

        // convert asset path to file
        File brandImage = await UHelperFunctions.assetToFile(brand.image);

       // upload brand image to cloudinary
        dio.Response response = await _cloudinaryServices.uploadImage(brandImage, UKeys.brandsFolder);
       if(response.statusCode == 200){
        brand.image = response.data['url'];
       }

       // store data to Firebase Fire Store
       await _db.collection(UKeys.brandsCollection).doc(brand.id).set(brand.toJson());
       
       print('Brand ${brand.name} uploaded successfully');
      }

    }on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    }on FormatException catch(_){
      throw UFormatException();
    }on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    }catch(e){
      throw 'Something went Wrong! Please try Again';
    }
  }

  /// function to get all vendor brandbra
  Future<List<BrandModel>> fetchBrands() async{
    try{

      final query = await _db.collection(UKeys.brandsCollection).get();
      if(query.docs.isNotEmpty){
        List<BrandModel> brands = query.docs.map((document) => BrandModel.fromSnapshot(document)).toList();
        return brands;
      }

      return [];

    }on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    }on FormatException catch(_){
      throw UFormatException();
    }on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    }catch(e){
      throw 'Something went Wrong! Please try Again';
    }
  }

  /// function to get all vendor brand
  Future<List<BrandModel>> fetchBrandsForCategory(String categoryId) async{
    try{

      // Query to get all documents where categoryId matches the provided categoryId
      final brandCategoryQuery = await _db.collection(UKeys.brandCategoryCollection).where('categoryId', isEqualTo: categoryId).get();

      // Convert documents to Model
      List<BrandCategoryModel> brandCategories = brandCategoryQuery.docs.map((doc) => BrandCategoryModel.fromSnapshot(doc)).toList();

      // Extract brandIds from BrandCategoryModel
      List<String> brandIds = brandCategories.map((brandCategory) => brandCategory.brandId).toList();

      // Query to get brands based on brandIds
      final brandsQuery = await _db.collection(UKeys.brandsCollection).where(FieldPath.documentId, whereIn: brandIds).limit(2).get();

      // convert documents to model
      List<BrandModel> brands = brandsQuery.docs.map((doc) => BrandModel.fromSnapshot(doc)).toList();

      return brands;

    }on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    }on FormatException catch(_){
      throw UFormatException();
    }on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    }catch(e){
      throw 'Something went Wrong! Please try Again';
    }
  }
}