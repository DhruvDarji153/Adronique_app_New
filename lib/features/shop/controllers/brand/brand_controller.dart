import 'package:get/get.dart';
import 'package:my_app/data/repositories/brand/brand_repository.dart';
import 'package:my_app/data/repositories/product/product_repository.dart';
import 'package:my_app/features/shop/models/brand_model.dart';
import 'package:my_app/features/shop/models/product_model.dart';
import 'package:my_app/utils/popups/snackbar_helpers.dart';

class BrandController extends GetxController{
  static BrandController get instance => Get.find();

  /// variables
  final _repository = Get.put(BrandRepository());
  RxList<BrandModel> allBrands = <BrandModel>[].obs;
  RxList<BrandModel> featuredBrands = <BrandModel>[].obs;
  RxBool isLoading = false.obs;


  @override
  void onInit() {
    getBrands();
    super.onInit();
  }

  /// Get all brands and featured brands
  Future<void> getBrands() async{
    try{

      // start loading
      isLoading.value = true;

    List<BrandModel> allBrands = await _repository.fetchBrands();

    this.allBrands.assignAll(allBrands);

    featuredBrands.assignAll(allBrands.where((brand) => brand.isFeatured ?? false).toList());

    }catch(e){
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
    }finally{
      isLoading.value = false;
    }
  }

  /// Get Brand Specific Products
  Future<List<ProductModel>> getBrandProducts(String brandId, {int limit = -1}) async{
    try{

     List<ProductModel> products = await ProductRepository.instance.getProductsForBrand(brandId: brandId, limit: limit);
     return products;

    }catch(e){
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
      return [];
    }
  }

  /// Get Brands for specific Category
  Future<List<BrandModel>> getBrandsForCategory(String categoryId) async{
    try{
      final brands = await _repository.fetchBrandsForCategory(categoryId);
      return brands;
    }catch(e){
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
      return [];
    }
  }
}