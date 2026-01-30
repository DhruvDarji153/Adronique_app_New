import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:my_app/data/repositories/authentication_repository.dart';
import 'package:my_app/data/repositories/product/product_repository.dart';
import 'package:my_app/features/shop/models/product_model.dart';
import 'package:my_app/utils/popups/snackbar_helpers.dart';

class FavouriteController extends GetxController{
  static FavouriteController instance = Get.find();

  /// Variables
  RxMap<String, bool> favourites = <String, bool>{}.obs;
  final _storage = GetStorage(AuthenticationRepository.instance.currentUser!.uid);


  @override
  void onInit() {
    initFavourites();
    super.onInit();
  }


  Future<void> initFavourites() async{
    String? encodedFavourites = _storage.read('favourites');
    if(encodedFavourites == null) return;
    Map<String, dynamic> storedFavourites = jsonDecode(encodedFavourites) as Map<String, dynamic>;
    favourites.assignAll(storedFavourites.map((key, value) => MapEntry(key, value as bool)));
  }

  /// Function to add or Remove Product from wishlist
  void toggleFavouriteProduct(String productId){
    if(favourites.containsKey(productId)){
      favourites.remove(productId);
      saveFavouritesToStorage();
      USnackBarHelpers.customToast(message: 'Product has been removed from the Wishlist');
    }else{
      favourites[productId] = true;
      saveFavouritesToStorage();
      USnackBarHelpers.customToast(message: 'Product has been added to the Wishlist');
    }
  }

 /// Function to store favourites in local storage
  void saveFavouritesToStorage(){
    String encodedFavourites = jsonEncode(favourites);
    _storage.write('favourites', encodedFavourites);
  }

  bool isFavourite(String productId){
    return favourites[productId] ?? false;
  }

  Future<List<ProductModel>> getFavouriteProducts() async{
    final productsIds = favourites.keys.toList();
    return await ProductRepository.instance.getFavouriteProducts(productsIds);
  }
}