import 'package:carousel_slider/carousel_controller.dart';
import 'package:get/get.dart';
import 'package:my_app/data/repositories/banner/banner_repository.dart';
import 'package:my_app/features/shop/models/banners_model.dart';
import 'package:my_app/utils/popups/snackbar_helpers.dart';

class BannerController extends GetxController{
  static BannerController get instance => Get.find();

  /// Variables
  final _repository = Get.put(BannerRepository());
  RxList<BannerModel> banners = <BannerModel>[].obs;
  RxBool isLoading = false.obs;

  ///variables
  final carouselController = CarouselSliderController();
  RxInt currentIndex = 0.obs;

  void onPageChanged(int index){
    currentIndex.value = index;
  }

  @override
  void onInit() {
    _repository.uploadDummyBannersOnce();
    fetchBanners();
    super.onInit();
  }

  /// fetch all banners
  Future<void> fetchBanners() async{
    try{

      // loading
      isLoading.value = true;

      List<BannerModel> activeBanners = await _repository.fetchActiveBanners();
      banners.assignAll(activeBanners);
    }catch(e){
      USnackBarHelpers.errorSnackBar(title: 'Failed!', message: e.toString());
    }finally{
      isLoading.value = false;
    }
  }
}