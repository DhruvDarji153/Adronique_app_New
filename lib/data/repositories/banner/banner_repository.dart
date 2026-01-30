import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:my_app/data/services/cloudinary_services.dart';
import 'package:my_app/features/shop/models/banners_model.dart';
import 'package:my_app/utils/constants/keys.dart';
import 'package:my_app/utils/helpers/helper_functions.dart';

import '../../../dummy_data.dart';
import '../../../utils/exceptions/firebase_exceptions.dart';
import '../../../utils/exceptions/platform_exceptions.dart';
import 'package:dio/dio.dart' as dio;

class BannerRepository extends GetxController{
  static BannerRepository get instance => Get.find();

  /// Variables
  final _db = FirebaseFirestore.instance;
  final _cloudinaryServices = Get.put(CloudinaryServices());


  Future<void> uploadBanners(List<BannerModel> banners) async{
    try{

      for(final banner in banners){

        // convert assetPath to File
        File image = await UHelperFunctions.assetToFile(banner.imageUrl);

        // upload banner to cloudinary
        dio.Response response = await _cloudinaryServices.uploadImage(image, UKeys.bannersFolder);
        if(response.statusCode == 200){
          banner.imageUrl = response.data['url'];
        }

        await _db.collection(UKeys.bannerCollection).doc().set(banner.toJson());

        print('Banner Uploaded: ${banner.targetScreen}');
      }


    }on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    } catch(e){
      throw 'Something went Wrong. Please Try Again';
    }
  }

  /// Fetch active banners
  Future<List<BannerModel>> fetchActiveBanners() async{
    try{

      final query = await _db.collection(UKeys.bannerCollection).where('active', isEqualTo: true).get();

      if(query.docs.isNotEmpty){
        List<BannerModel> banners = query.docs.map((document) => BannerModel.fromDocument(document)).toList();
        return banners;
      }

      return [];

    }on FirebaseException catch(e){
      throw UFirebaseException(e.code).message;
    } on PlatformException catch(e){
      throw UPlatformException(e.code).message;
    } catch(e){
      throw 'Something went Wrong. Please Try Again';
    }
  }

  Future<void> uploadDummyBannersOnce() async {
    final snapshot = await _db.collection(UKeys.bannerCollection).get();

    // Upload only if collection is empty
    if (snapshot.docs.isEmpty) {
      await uploadBanners(UDummyData.banner);
      print('All dummy banners uploaded to Cloudinary & Firestore.');
    } else {
      print('Banners already exist in Firestore.');
    }
  }

}