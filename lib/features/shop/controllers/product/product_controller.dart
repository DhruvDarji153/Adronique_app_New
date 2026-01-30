import 'package:get/get.dart';
import 'package:my_app/data/repositories/product/product_repository.dart';
import 'package:my_app/features/shop/models/product_model.dart';
import 'package:my_app/utils/constants/enums.dart';
import 'package:my_app/utils/constants/texts.dart';
import 'package:my_app/utils/popups/snackbar_helpers.dart';

class ProductController extends GetxController{
  static ProductController get instance => Get.find();


  /// Variables
  final _repository = Get.put(ProductRepository());
  RxList<ProductModel> featuredProducts = <ProductModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    getFeaturedProduct();
    super.onInit();
  }

  /// Function to get all products
  Future<List<ProductModel>> getAllProducts() async{
    try{
      List<ProductModel> products = await _repository.fetchAllProducts();
      return products;
    }catch(e){
      USnackBarHelpers.errorSnackBar(title: 'Error', message: e.toString());
      return [];
    }
  }

  /// Get only 4 featured product
  Future<void> getFeaturedProduct() async{
    try{

      // Start Loading
      isLoading.value = true;

      // Fetch Featured Products
      List<ProductModel> featuredProducts = await _repository.fetchFeaturedProducts();

      // assign product
      this.featuredProducts.assignAll(featuredProducts);

    }catch(e){
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
    }finally{
      isLoading.value = false;
    }
  }

  /// Get all featured product
  Future<List<ProductModel>> getAllFeaturedProduct() async{
    try{

      // Fetch Featured Products
      List<ProductModel> featuredProducts = await _repository.fetchAllFeaturedProducts();

      return featuredProducts;

    }catch(e){
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
      return [];
    }
  }

  /// Calculate Sale Percentage
  String? calculateSalePercentage(double originalPrice, double? salePrice){
    if(salePrice == null || salePrice <= 0.0) return null;
    if(originalPrice <= 0.0) return null;

    double percentage = ((originalPrice - salePrice) / originalPrice) * 100;

    return percentage.toStringAsFixed(1);
  }

  /// Get Product Price or Price range for Variable product
  String getProductPrice(ProductModel product){
    double smallestPrice = double.infinity;
    double largestPrice = 0.0;

    // if not variation exist, return the single price or sale price
    if(product.productType == ProductType.single.toString()){
      return product.salePrice > 0 ? product.salePrice.toString() : product.price.toString();
    }else{

      // calculate the smallest and largest price among variation
      for(final variation in product.productVariations!){
        double variationPrice = variation.salePrice > 0 ? variation.salePrice : variation.price;

        if(variationPrice > largestPrice){
          largestPrice = variationPrice;
        }

        if(variationPrice < smallestPrice){
          smallestPrice = variationPrice;
        }
      }

      if(smallestPrice.isEqual(largestPrice)){
        return largestPrice.toStringAsFixed(0);
      }else{
        return '${largestPrice.toStringAsFixed(0)} - ${UTexts.currency}${smallestPrice.toStringAsFixed(0)}';
      }

    }
  }

  /// Get Product Stock Status
  String getProductStockStatus(int stock){
    return stock > 0 ? 'In Stock' : 'Out of Stock';
  }


}