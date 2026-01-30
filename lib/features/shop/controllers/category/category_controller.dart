import 'package:get/get.dart';
import 'package:my_app/data/repositories/category/category_repository.dart';
import 'package:my_app/data/repositories/product/product_repository.dart';
import 'package:my_app/features/shop/models/category_model.dart';
import 'package:my_app/features/shop/models/product_model.dart';
import 'package:my_app/utils/popups/snackbar_helpers.dart';

class CategoryController extends GetxController{
  static CategoryController get instance => Get.find();

  /// Variables
  final _repository = Get.put(CategoryRepository());
  RxList<CategoryModel> allCategories = <CategoryModel>[].obs;
  RxList<CategoryModel> featuredCategories = <CategoryModel>[].obs;

  RxBool isCategoriesLoading = false.obs;



  @override
  void onInit() {
    fetchCategories();
    super.onInit();
  }

  /// fetch to get all categories & featured categories from firebase
  Future<void> fetchCategories() async{
    try{

      // start loading
      isCategoriesLoading.value = true;

      // fetch categories
      List<CategoryModel> categories = await _repository.getAllCategories();
      allCategories.assignAll(categories);

      // get featured categories
      featuredCategories.assignAll(categories.where((categories) => categories.isFeatured && categories.parentId.isEmpty));
    }catch(e){
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
    }finally{
      isCategoriesLoading.value = false;
    }
  }

  /// Get Product Category
  Future<List<ProductModel>> getCategoryProducts({required String categoryId, int limit = 4}) async{
    try{

      final producst = ProductRepository.instance.getProductsForCategory(categoryId: categoryId, limit: limit);

      return producst;

    }catch(e){
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
      return [];
    }
  }

  /// Get Sub Categories of selected Categories
  Future<List<CategoryModel>> getSubCategories(String categoryId) async{
    try{
      final subCategories = await _repository.getSubCategories(categoryId);
      return subCategories;
    }catch(e){
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
      return [];
    }
  }
}