import 'package:my_app/routes/routes.dart';
import 'package:my_app/utils/constants/images.dart';

import 'features/shop/models/banners_model.dart';
import 'features/shop/models/brand_model.dart';
import 'features/shop/models/category_model.dart';

class UDummyData {
  /// List of all Banners

  static final List<BannerModel> banner = [
   BannerModel(imageUrl: UImages.homeBanner1, targetScreen: URoutes.order, active: true),
   BannerModel(imageUrl: UImages.homeBanner2, targetScreen: URoutes.cart, active: true),
   BannerModel(imageUrl: UImages.homeBanner3, targetScreen: URoutes.wishlist, active: true),
   ];

  /// List of all Categories
  static final List<CategoryModel> categories = [
    /// Parent Categories
    CategoryModel(id: '1', name: 'Rings', image: UImages.Ring, isFeatured: true),
    CategoryModel(id: '2', name: 'Necklaces', image: UImages.necklace, isFeatured: true),
    CategoryModel(id: '3', name: 'Earrings', image: UImages.earing, isFeatured: true),
    CategoryModel(id: '4', name: 'Bangles & Bracelets', image: UImages.bangle, isFeatured: true),
    CategoryModel(id: '5', name: 'Pendants', image: UImages.pendent, isFeatured: true),
    CategoryModel(id: '6', name: 'Nose Pins', image: UImages.nose, isFeatured: true),

    /// Rings
    CategoryModel(id: '7', name: 'Gold Ring', image: UImages.Ring1, parentId: '1'),
    CategoryModel(id: '8', name: 'Gold Unique Shape Ring', image: UImages.Ring2, parentId: '1'),
    CategoryModel(id: '9', name: 'Gold Plated Adjustable Finger ring', image: UImages.Ring3, parentId: '1'),

    /// Necklace
    CategoryModel(id: '10', name: 'Colourful Stones Necklace', image: UImages.necklace1, parentId: '2'),
    CategoryModel(id: '11', name: 'Black Enamel Necklace', image: UImages.necklace2, parentId: '2'),

    /// Earing
    CategoryModel(id: '12', name: 'Dainty Threader Dangle Earrings', image: UImages.earing1, parentId: '3'),
    CategoryModel(id: '13', name: 'Waterdrop Hoop Earrings', image: UImages.earing2, parentId: '3'),

    /// Bangle
    CategoryModel(id: '14', name: 'Scalloped Gold Bangle Bracelet', image: UImages.bangle1, parentId: '4', isFeatured: false),
    CategoryModel(id: '15', name: 'Stackable Wraparound Gold Bracelet', image: UImages.bangle2, parentId: '4', isFeatured: false),


    /// Pendants
    CategoryModel(id: '16', name: 'Nova Orbit 9KT Gold Lab Grown Diamond Pendant', image: UImages.pendent1, parentId: '5', isFeatured: false),
    CategoryModel(id: '17', name: 'Stellar Bloom 9KT Gold Lab Grown Diamond Pendant', image: UImages.pendent2, parentId: '5', isFeatured: false),

    /// Sports
    CategoryModel(id: '18', name: 'Cricket', image: UImages.nose1, parentId: '6', isFeatured: false),
    CategoryModel(id: '19', name: 'Soccer', image: UImages.nose2, parentId: '6', isFeatured: false),
  ];


  /// List of all Brands
  static final List<BrandModel> brands = [
    BrandModel(
        id: '1',
        image: UImages.b1,
        name: 'Auroria Jewels',
        productsCount: 2,
        isFeatured: true),
    BrandModel(
        id: '2',
        image: UImages.b2,
        name: 'Zivara Jewels',
        productsCount: 2,
        isFeatured: true),
    BrandModel(
        id: '3',
        image: UImages.b3,
        name: 'Elara Gold',
        productsCount: 8,
        isFeatured: true),
    BrandModel(
        id: '4',
        image: UImages.b4,
        name: 'RoyalKundal',
        productsCount: 4,
        isFeatured: true),
    BrandModel(
        id: '5',
        image: UImages.b5,
        name: 'Swarnaa',
        productsCount: 9,
        isFeatured: false),
    BrandModel(
        id: '6',
        image: UImages.b6,
        name: 'Viraaya Jewels',
        productsCount: 7,
        isFeatured: true),
    BrandModel(
        id: '7',
        image: UImages.b7,
        name: 'HeeraHaus',
        productsCount: 4,
        isFeatured: true),
    BrandModel(
        id: '8',
        image: UImages.b8,
        name: 'Nakshatraa',
        productsCount: 9,
        isFeatured: false),

  ];

}
