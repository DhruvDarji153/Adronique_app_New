import 'package:my_app/routes/routes.dart';
import 'package:my_app/utils/constants/images.dart';

import 'features/shop/models/banners_model.dart';
import 'features/shop/models/brand_category_model.dart';
import 'features/shop/models/brand_model.dart';
import 'features/shop/models/category_model.dart';
import 'features/shop/models/product_attribute_model.dart';
import 'features/shop/models/product_category_model.dart';
import 'features/shop/models/product_model.dart';
import 'features/shop/models/product_variation_model.dart';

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
        image: 'https://res.cloudinary.com/drtd2vqy6/image/upload/v1768554991/Profile%20Pictures/edbtqv1cismegpxpflq1.webp',
        name: 'Aurora Jewels',
        productsCount: 2,
        isFeatured: true),
    BrandModel(
        id: '2',
        image: 'https://res.cloudinary.com/drtd2vqy6/image/upload/v1768554993/Profile%20Pictures/wipekfeyxnpaxgqhb5ho.webp',
        name: 'Zivara Jewels',
        productsCount: 2,
        isFeatured: true),
    BrandModel(
        id: '3',
        image: 'https://res.cloudinary.com/drtd2vqy6/image/upload/v1768554994/Profile%20Pictures/zmxswburvmhaf1zovjat.png',
        name: 'Elara Gold',
        productsCount: 8,
        isFeatured: true),
    BrandModel(
        id: '4',
        image: 'https://res.cloudinary.com/drtd2vqy6/image/upload/v1768554996/Profile%20Pictures/qfq2w6dnocylqxmgjvhs.avif',
        name: 'RoyalKundal',
        productsCount: 4,
        isFeatured: true),
    BrandModel(
        id: '5',
        image: 'https://res.cloudinary.com/drtd2vqy6/image/upload/v1768554998/Profile%20Pictures/emsxolzjn1gb2mf80qgq.jpg',
        name: 'Swarnaa',
        productsCount: 9,
        isFeatured: false),
    BrandModel(
        id: '6',
        image: 'https://res.cloudinary.com/drtd2vqy6/image/upload/v1768554999/Profile%20Pictures/tvdhfykzhvnv6sioapud.png',
        name: 'Viraaya Jewels',
        productsCount: 7,
        isFeatured: true),
    BrandModel(
        id: '7',
        image: 'https://res.cloudinary.com/drtd2vqy6/image/upload/v1768555000/Profile%20Pictures/phawusl9mqgzo8rffwnh.jpg',
        name: 'HeeraHaus',
        productsCount: 4,
        isFeatured: true),
    BrandModel(
        id: '8',
        image: 'https://res.cloudinary.com/drtd2vqy6/image/upload/v1768555002/Profile%20Pictures/bqifgamt5eeiyus5vss4.jpg',
        name: 'Nakshatraa',
        productsCount: 9,
        isFeatured: false),

  ];


  /// List of all products - 68 Products
  static final List<ProductModel> products = [
    // 001
    ProductModel(
        id: '1',
        title: 'Royal Pearl Necklace',
        stock: 15,
        price: 115,
        thumbnail: UImages.productImage1,
        description:
        "Elegant pearl necklace perfect for wedding and party wear.",
        brand: brands[1],
        salePrice: 100,
        sku: 'JWL-1001',
        categoryId: '7',
        productType: 'Necklace'),

    // 002
    ProductModel(
        id: '2',
        title: 'Golden Charm Bangles',
        stock: 15,
        price: 30,
        isFeatured: true,
        thumbnail: UImages.productImage2,
        description:
        'Traditional gold-plated bangles with fine carving design.',
        brand: brands[1],
        salePrice: 24,
        sku: 'JWL-1002',
        categoryId: '23',
        productType: 'Bangles'),

    // 003
    ProductModel(
        id: '3',
        title: 'Diamond Spark Ring',
        stock: 15,
        price: 700,
        isFeatured: false,
        thumbnail: UImages.productImage3,
        description:
        'Brilliant diamond ring for engagement and special occasions.',
        brand: brands[2],
        salePrice: 679,
        sku: 'ABR4568',
        categoryId: '19',
        productAttributes: [
          ProductAttributeModel(name: 'Type', values: ['Gold', 'Silver', 'Rose']),
        ],
        productVariations: [
          ProductVariationModel(
              id: '1',
              attributeValues: {'Type': '12K Gold'},
              price: 600,
              description: 'This is description of Gold',
              sku: 'iPhoneSKU',
              stock: 10),
          ProductVariationModel(
              id: '2',
              attributeValues: {'Type': '12K Silver'},
              price: 650,
              description: 'This is description of Silver',
              sku: 'iPhoneSKU',
              stock: 20),
          ProductVariationModel(
              id: '3',
              attributeValues: {'Type': '12K Rose'},
              price: 700,
              description: 'This is description of Rose',
              sku: 'iPhoneSKU',
              stock: 10)
        ],
        productType: 'Ring'),

    // 004
    ProductModel(
        id: '4',
        title: 'Silver Leaf Pendant',
        stock: 15,
        price: 350,
        isFeatured: true,
        thumbnail: UImages.productImage3,
        description:
        'Heavy kundan necklace set designed for bridal wear.',
        brand: brands[2],
        images: [UImages.productImage3a, UImages.productImage3b],
        sku: 'ABR4568',
        categoryId: '19',
        productAttributes: [
          ProductAttributeModel(name: 'Storage', values: ['64GB', '128GB', '256GB']),
          ProductAttributeModel(name: 'Color', values: ['Black', 'Silver'])
        ],
        productVariations: [
          ProductVariationModel(
              id: '1',
              stock: 5,
              price: 250,
              image: UImages.productImage4a,
              description: 'Minimal rose gold studs for daily and office wear.',
              attributeValues: {'Storage': '64GB', 'Color': 'Black'}),
          ProductVariationModel(
              id: '2',
              stock: 15,
              price: 290,
              image: UImages.productImage4b,
              attributeValues: {'Color': 'Black', 'Storage': '128GB'}),
          ProductVariationModel(
              id: '3',
              stock: 0,
              price: 350,
              image: UImages.productImage4a,
              attributeValues: {'Color': 'Black', 'Storage': '256GB'}),
          ProductVariationModel(
              id: '4',
              stock: 222,
              price: 250,
              image: UImages.productImage4a,
              attributeValues: {'Color': 'Silver', 'Storage': '64GB'}),
          ProductVariationModel(
              id: '5',
              stock: 0,
              price: 290,
              image: UImages.productImage4b,
              attributeValues: {'Color': 'Silver', 'Storage': '128GB'}),
          ProductVariationModel(
              id: '6',
              stock: 11,
              price: 350,
              image: UImages.productImage4a,
              attributeValues: {'Color': 'Silver', 'Storage': '256GB'}),
        ],
        productType: 'ProductType.variable'),

    // 005
    ProductModel(
        id: '5',
        title: 'Kundan Bridal Set',
        stock: 15,
        price: 60,
        isFeatured: false,
        thumbnail: UImages.productImage5,
        description:
        'Green emerald stone drop earrings for party wear.',
        brand: brands[4],
        salePrice: 58.99,
        sku: 'ABR4568',
        categoryId: '15',
        productType: 'ProductType.single'),

    // 006
    ProductModel(
        id: '6',
        title: 'Rose Gold Stud Earrings',
        stock: 0,
        price: 50,
        thumbnail: UImages.productImage6,
        description:
        'South Indian temple-style antique gold necklace.',
        brand: brands[1],
        salePrice: 48.99,
        sku: 'ABR4568',
        categoryId: '15',
        productType: 'ProductType.single'),

    // 007
    ProductModel(
      id: '7',
      title: 'Emerald Drop Earrings',
      stock: 10,
      price: 70,
      isFeatured: true,
      thumbnail: UImages.productImage7,
      //16/512
      description:
      'Thick gold chain for men with premium polish.',
      brand: brands[5],
      salePrice: 64.99,
      sku: 'SKU-PERFUME',
      categoryId: '15',
      productType: 'ProductType.single',
    ),

    // 008
    ProductModel(
      id: '8',
      title: 'Antique Temple Necklace',
      stock: 50,
      price: 55.99,
      thumbnail: UImages.productImage8,
      description:
      'Traditional silver toe rings with floral design.',
      salePrice: 49.99,
      brand: brands[6],
      sku: 'SKU-PERFUME',
      categoryId: '15',
      productType: 'ProductType.single',
    ),

    // 009
    ProductModel(
      id: '9',
      title: 'Men’s Gold Chain',
      stock: 30,
      salePrice: 7.99,
      price: 8.99,
      thumbnail: UImages.productImage9,
      description:
      "Heart-shaped ruby pendant for romantic gifting.",
      brand: brands[7],
      sku: 'NDURE_SOCKS',
      categoryId: '9',
      productType: 'ProductType.single',
    ),

    // 010
    ProductModel(
        id: '10',
        title: 'Silver Toe Ring Pair',
        brand: brands[3],
        thumbnail: UImages.productImage10,
        description:
        "Smooth platinum band for wedding ceremonies.",
        price: 59.99,
        stock: 10,
        categoryId: '11',
        sku: 'BATA-SHOES',
        productAttributes: [
          ProductAttributeModel(name: 'Size', values: ['40', '41', '42'])
        ],
        productType: 'ProductType.variable',
        productVariations: [
          ProductVariationModel(
              id: '1',
              description: 'This is description of Blue 4 Size Ring',
              price: 59.99,
              stock: 10,
              image: UImages.productImage10,
              attributeValues: {'Size': '40'}),
          ProductVariationModel(
              id: '2',
              description: 'This is description of Blue 5 Size Ring',
              price: 59.99,
              stock: 10,
              image: UImages.productImage10,
              attributeValues: {'Size': '41'}),
          ProductVariationModel(
              id: '3',
              description: 'This is description of Blue 6 Size Ring',
              price: 59.99,
              stock: 10,
              image: UImages.productImage10,
              attributeValues: {'Size': '42'}),
        ]),

    // 011
    ProductModel(
      id: '11',
      title: 'Ruby Heart Pendant',
      stock: 200,
      price: 4,
      description:
      "Mangalsutra with pearl drops and gold beads.",
      thumbnail: UImages.productImage11,
      sku: 'BATA-SOCKS',
      categoryId: '9',
      isFeatured: true,
      brand: brands[3],
      productType: 'ProductType.single',
    ),

    // 012
    ProductModel(
        id: '12',
        title: 'Platinum Wedding Band',
        stock: 10,
        price: 4.99,
        thumbnail: UImages.productImage12,
        description:
        "Traditional oxidized jhumkas with ethnic detailing.",
        sku: "BATA-SOCKS",
        brand: brands[3],
        categoryId: '9',
        productType: 'ProductType.single'),

    // 013
    ProductModel(
        id: '13',
        title: 'Pearl Drop Mangalsutra',
        price: 39.99,
        stock: 23,
        thumbnail: UImages.productImage13,
        description:
        "Sparkling crystal bracelet for modern outfits.",
        sku: 'J.-BAGS',
        brand: brands[0],
        categoryId: '14',
        productType: 'ProductType.single'),

    // 014
    ProductModel(
        id: '14',
        title: 'Oxidized Jhumka Earrings',
        price: 99.99,
        stock: 3,
        salePrice: 87.99,
        thumbnail: UImages.productImage14,
        description:
        "Ring with nine lucky gemstones set in gold finish.",
        sku: 'NDURE-FORMAL',
        brand: brands[0],
        categoryId: '10',
        productType: 'ProductType.single'),

    // 015
    ProductModel(
        id: '15',
        title: 'Crystal Tennis Bracelet',
        price: 54.99,
        stock: 54,
        salePrice: 47.99,
        thumbnail: UImages.productImage15,
        description:
        "Royal polki choker with matching earrings.",
        sku: 'SPORTS-SHOES',
        brand: brands[7],
        categoryId: '11',
        productType: 'ProductType.single'),

    // 016
    ProductModel(
      id: '16',
      title: 'Navratna Stone Ring',
      price: 79.99,
      salePrice: 71.99,
      thumbnail: UImages.productImage16a,
      images: [UImages.productImage16b],
      stock: 153,
      description:
      "Lightweight silver anklet for daily wear.",
      sku: 'JACKET-BREAKOUT',
      categoryId: '8',
      brand: brands[5],
      productType: 'ProductType.single',
    ),

    // 017
    ProductModel(
      id: '17',
      title: 'Polki Choker Set',
      price: 34.99,
      salePrice: 31.99,
      stock: 19,
      brand: brands[5],
      thumbnail: UImages.productImage17,
      description:
      "Blue sapphire stone studs with silver base.",
      sku: "SHORT-BREAKOUT",
      productType: 'ProductType.single',
      categoryId: '7',
    ),

    // 018
    ProductModel(
        id: '18',
        title: 'Minimal Silver Anklet',
        price: 29.99,
        salePrice: 23.99,
        thumbnail: UImages.productImage18,
        stock: 12,
        brand: brands[5],
        categoryId: '7',
        description:
        "Colorful meenakari necklace for bridal functions.",
        sku: "SHORT-WHITE-BREAKOUT",
        productType: 'ProductType.single'),

    // 019
    ProductModel(
      id: '19',
      title: 'Blue Sapphire Studs',
      price: 59.99,
      salePrice: 49.99,
      thumbnail: UImages.productImage19a,
      images: [UImages.productImage19b],
      stock: 12,
      brand: brands[6],
      categoryId: '10',
      description:
      "Cute heart charm bracelet for gifting.",
      sku: "FORMAL-BROWN-NDURE",
      productType: 'ProductType.single',
    ),

    // 020
    ProductModel(
      id: '20',
      title: 'Bridal Meenakari Necklace',
      thumbnail: UImages.productImage20,
      price: 44.99,
      salePrice: 39.99,
      stock: 43,
      brand: brands[3],
      categoryId: '11',
      description:
      "Small gold nose pin with diamond cut finish.",
      sku: "COFFEE-BROWN-BATA",
      productType: 'ProductType.single',
    ),

    // 021
    ProductModel(
        id: '21',
        title: 'Heart Charm Bracelet',
        thumbnail: UImages.productImage21,
        price: 89.99,
        salePrice: 78.87,
        categoryId: '7',
        brand: brands[1],
        stock: 23,
        description:
        "Heavy designer kada with engraved patterns.",
        sku: 'ADIDAS-COMBO',
        productType: 'ProductType.single'),

    // 022
    ProductModel(
        id: '22',
        title: 'Classic Gold Nose Pin',
        price: 999.99,
        salePrice: 969.99,
        stock: 2,
        thumbnail: UImages.productImage22,
        brand: brands[0],
        categoryId: '18',
        productType: 'ProductType.variable',
        description:
        'Multi-layer pearl necklace for elegant look.',
        sku: "LAPTOP-HP",
        productAttributes: [
          ProductAttributeModel(name: 'Type', values: ['Gold', 'Silver'])
        ],
        productVariations: [
          ProductVariationModel(
              id: '1',
              attributeValues: {'Type': 'Gold'},
              stock: 23,
              description: 'This is description of Gold Ring',
              sku: 'SKU-HP',
              price: 899.99,
              salePrice: 869.99,
              image: UImages.productImage22),
          ProductVariationModel(
              id: '2',
              attributeValues: {'Type': 'Silver'},
              stock: 23,
              description: 'This is description of Silver ring',
              sku: 'SKU-HP',
              price: 999.99,
              salePrice: 969.99,
              image: UImages.productImage22)
        ]),

    // 023
    ProductModel(
        id: '23',
        title: 'Designer Kada',
        price: 1099,
        salePrice: 999.99,
        thumbnail: UImages.productImage23,
        description:
        "Flower-shaped studs with sparkling stones.",
        sku: "HP-LAPTOP",
        stock: 2,
        categoryId: '18',
        brand: brands[0],
        productType: 'ProductType.single'),

    // 024
    ProductModel(
      id: '24',
      title: 'Pearl Layered Necklace',
      thumbnail: UImages.productImage24,
      price: 59.99,
      salePrice: 48.99,
      stock: 43,
      brand: brands[4],
      description:
      "Traditional black bead mangalsutra with gold pendant.",
      sku: 'BAGS-J.',
      categoryId: '14',
      productType: 'ProductType.single',
      productAttributes: [
        ProductAttributeModel(name: 'Color', values: ['White', 'Red'])
      ],
    ),

    // 025
    ProductModel(
      id: '25',
      title: 'Floral Stud Earrings',
      price: 29.99,
      salePrice: 26.99,
      thumbnail: UImages.productImage25,
      stock: 23,
      brand: brands[5],
      description:
      "Gold bangle with embedded ruby stones.",
      sku: 'JACKET-Breakout',
      categoryId: '8',
      productType: 'ProductType.single',
    ),

    // 026
    ProductModel(
      id: '26',
      title: 'Black Bead Mangalsutra',
      price: 49.99,
      salePrice: 44.99,
      thumbnail: UImages.productImage26,
      stock: 23,
      brand: brands[7],
      description:
      "Matching silver rings set for couples.",
      sku: 'CRICKET-BALL-BAT',
      categoryId: '22',
      productType: 'ProductType.single',
    ),

    // 027
    ProductModel(
        id: '27',
        title: 'Ruby Gold Bangle',
        price: 12.99,
        thumbnail: UImages.productImage27,
        brand: brands[6],
        description:
        'Artistic peacock pendant in antique finish.',
        stock: 10,
        categoryId: '27',
        productType: 'ProductType.single',
        sku: 'DARIMOOCH-OIL'),

    // 028
    ProductModel(
        id: '28',
        title: 'Silver Couple Rings',
        thumbnail: UImages.productImage28,
        stock: 3,
        price: 8.99,
        salePrice: 7.76,
        description:
        'Gold chain with single diamond stud.',
        brand: brands[6],
        categoryId: '12',
        productType: 'ProductType.single',
        sku: "DARIMOOCH-FACEWASH"),

    // 029
    ProductModel(
      id: '29',
      title: 'Peacock Design Pendant',
      thumbnail: UImages.productImage29,
      stock: 3,
      price: 9.99,
      salePrice: 7.56,
      description:
      'Trendy hoop earrings with gold plating.',
      brand: brands[6],
      categoryId: '13',
      productType: 'ProductType.single',
      sku: "DARIMOOCH-HAIRWAX",
    ),

    // 030
    ProductModel(
        id: '30',
        title: 'Diamond Stud Chain',
        thumbnail: UImages.productImage30,
        stock: 3,
        price: 29.99,
        salePrice: 27.99,
        description: '',
        brand: brands[6],
        categoryId: '13',
        productType: 'ProductType.single',
        sku: "BEARDOIL-KIT-DARIMOOCH"),

    // 031
    ProductModel(
      id: '31',
      title: 'Gold Plated Hoop Earrings',
      thumbnail: UImages.productImage31,
      price: 69.99,
      salePrice: 52.99,
      stock: 2,
      description:
      'Traditional armlet worn by brides.',
      brand: brands[4],
      productType: 'ProductType.single',
      sku: "RGB-HEADPHONES-BLOODY",
      categoryId: '17',
    ),

    // 032
    ProductModel(
        id: '32',
        title: 'Bridal Armlet',
        thumbnail: UImages.productImage32,
        price: 499.99,
        salePrice: 475.99,
        stock: 3,
        productType: 'ProductType.variable',
        brand: brands[2],
        categoryId: '19',
        description:
        'Necklace with emerald stones and gold finish.',
        sku: "iPHONE-11",
        productAttributes: [
          ProductAttributeModel(name: 'Subscribe', values: ['Subscribe 1 Month', 'Subscribe 2 Month', 'Subscribe 3 Month'])
        ],
        productVariations: [
          ProductVariationModel(
              id: '1',
              attributeValues: {'Subscribe': 'Subscribe 1 Month'},
              image: UImages.productImage32,
              stock: 3,
              price: 499.99,
              salePrice: 475.99,
              description: 'This is description of Subscribe 1 Month'),
          ProductVariationModel(
              id: '2',
              attributeValues: {'Subscribe': 'Subscribe 2 Months'},
              image: UImages.productImage32,
              stock: 3,
              price: 566.99,
              salePrice: 499.99,
              description: 'This is description of Subscribe 2 Month'),
          ProductVariationModel(
              id: '3',
              attributeValues: {'Subscribe': 'Subscribe 3 Months'},
              image: UImages.productImage32,
              stock: 3,
              price: 699.99,
              salePrice: 599.99,
              description: 'This is description of Subscribe 3 Month')
        ]),

    // 033
    ProductModel(
        id: '33',
        title: 'Emerald Stone Necklace',
        price: 849,
        thumbnail: UImages.productImage33a,
        images: [UImages.productImage33b, UImages.productImage33c],
        description:
        'Sparkling crystal hair pin for weddings.',
        brand: brands[2],
        stock: 3,
        productType: 'ProductType.variable',
        categoryId: '19',
        sku: "iPHONE-12",
        productAttributes: [
          ProductAttributeModel(name: 'Storage', values: ['64GB', '128GB', '512GB']),
          ProductAttributeModel(name: 'Color', values: ['Green', 'Blue', 'Red', 'Black'])
        ],
        productVariations: [
          ProductVariationModel(
              id: '1',
              attributeValues: {'Type': 'Gold', 'Color': 'Green'},
              image: UImages.productImage33b,
              stock: 3,
              price: 849,
              salePrice: 799,
              description: 'This is description of gold Green'),
          ProductVariationModel(
              id: '2',
              attributeValues: {'Type': 'Silver', 'Color': 'Blue'},
              image: UImages.productImage33c,
              stock: 3,
              price: 849,
              salePrice: 799,
              description: 'This is description of Silver Blue'),
          ProductVariationModel(
              id: '3',
              attributeValues: {'Type': 'Rose', 'Color': 'Red'},
              image: UImages.productImage33c,
              stock: 3,
              price: 849,
              salePrice: 799,
              description: 'This is description of Rose Red'),

        ]),

    // 034
    ProductModel(
      id: '34',
      title: 'Crystal Hair Accessory',
      thumbnail: UImages.productImage34,
      price: 1399.99,
      salePrice: 1268.99,
      stock: 76,
      description:
      'Experience the power of pro with the Pro. Featuring a stunning 6.1” ,  The advanced triple 12MP Pro camera system brings cinematic mode, macro photography, and night mode to life — making it the ultimate choice for creators and pros alike.',
      brand: brands[2],
      sku: 'iPHONE-13PRO',
      categoryId: '19',
      productType: 'ProductType.single',
    ),

    // 035
    ProductModel(
      id: '35',
      title: 'Gold Plated Payal',
      price: 1599,
      thumbnail: UImages.productImage35,
      salePrice: 1497.99,
      stock: 29,
      description:
      'The iPhone 14 Pro redefines what a smartphone can do. With the all-new Dynamic Island, a 48MP main camera, and the powerful A16 Bionic chip, it’s built for users who demand excellence. Enjoy cinematic 4K video, a super bright 6.1” ProMotion display, and industry-leading safety features like Crash Detection and Emergency SOS via satellite — all in a bold Space Black finish.',
      brand: brands[2],
      productType: 'ProductType.single',
      categoryId: '19',
      sku: 'iPHONE-14PRO',
    ),

    // 036
    ProductModel(
        id: '36',
        title: 'Traditional Nath',
        price: 14.99,
        thumbnail: UImages.productImage36,
        stock: 3,
        productType: 'ProductType.single',
        sku: "SUN-PROTECTION-J-LA",
        categoryId: '12',
        brand: brands[7],
        description:
        "J. LA PROTECTION is your all-in-one solution for everyday skincare. This luxurious cream hydrates your skin, brightens your complexion, and provides essential sun protection — all in a smooth, non-greasy formula. Perfect for daily use, it keeps your skin fresh, protected, and radiant all day long."),

    // 037
    ProductModel(
      id: '37',
      title: 'Stone Studded Choker',
      productType: 'ProductType.single',
      stock: 12,
      price: 109.99,
      description:
      'The Neon Blaze mechanical keyboard combines performance and personality with its striking color scheme and compact 60% layout. Designed for gamers, coders, and creative professionals, it features hot-swappable keys, smooth tactile switches, and dynamic RGB backlighting. The transparent casing adds a futuristic edge to your desk setup.',
      thumbnail: UImages.productImage37,
      brand: brands[4],
      categoryId: '17',
      sku: "KEYBOARD-BLOODY",
    ),

    // 038
    ProductModel(
        id: '38',
        title: 'Kids Gold Bracelet',
        price: 1299,
        salePrice: 1133.99,
        stock: 34,
        thumbnail: UImages.productImage38a,
        images: [UImages.productImage38b, UImages.productImage38c],
        productType: 'ProductType.variable',
        categoryId: '18',
        sku: "LAPTOP-HP",
        brand: brands[0],
        description:
        'Elevate your workflow with this elegant space gray TouchBar laptop. Featuring a responsive TouchBar, retina-quality display, and a backlit keyboard, it’s ideal for creatives, developers, and professionals. The slim design paired with top-tier performance makes it a premium choice for multitasking on the go.',
        productAttributes: [
          ProductAttributeModel(name: 'Storage', values: ['512GB', '1TB'])
        ],
        productVariations: [
          ProductVariationModel(
              id: '1',
              attributeValues: {'Storage': '512GB'},
              stock: 23,
              description: 'This is description of 512GB',
              sku: 'SKU-HP',
              price: 899.99,
              salePrice: 869.99,
              image: UImages.productImage38b),
          ProductVariationModel(
              id: '2',
              attributeValues: {'Storage': '1TB'},
              stock: 23,
              description: 'This is description of 1TB',
              sku: 'SKU-HP',
              price: 999.99,
              salePrice: 969.99,
              image: UImages.productImage38c)
        ]),

    // 039
    ProductModel(
        id: '39',
        title: 'Silver Om Pendant',
        price: 999,
        salePrice: 899,
        stock: 2,
        thumbnail: UImages.productImage39,
        productType: 'ProductType.variable',
        categoryId: '18',
        sku: "LAPTOP-HP",
        brand: brands[0],
        description:
        'Engineered for elegance and efficiency, this matte black UltraBook delivers premium performance in a sleek, minimalist design. With its edge-to-edge 15.6” Full HD display, whisper-quiet keyboard, and slim form factor, it’s perfect for professionals, students, and power users on the go.',
        productAttributes: [
          ProductAttributeModel(name: 'Storage', values: ['512GB', '1TB'])
        ],
        productVariations: [
          ProductVariationModel(
              id: '1',
              attributeValues: {'Storage': '512GB'},
              stock: 23,
              description: 'This is description of 512GB',
              sku: 'SKU-HP',
              price: 899.99,
              salePrice: 869.99,
              image: UImages.productImage22),
          ProductVariationModel(
              id: '2',
              attributeValues: {'Storage': '1TB'},
              stock: 23,
              description: 'This is description of 1TB',
              sku: 'SKU-HP',
              price: 999.99,
              salePrice: 969.99,
              image: UImages.productImage22)
        ]),
    // 040
    ProductModel(
        id: '40',
        title: 'Bridal Waist Belt',
        thumbnail: UImages.productImage40,
        productType: 'ProductType.single',
        stock: 2,
        price: 399.99,
        salePrice: 375.99,
        brand: brands[4],
        description:
        'Dive into stunning visuals and lightning-fast gameplay with the VortexEdge 27” Gaming Monitor. Featuring a frameless QHD display with a blazing 165Hz refresh rate, 1ms response time, and adaptive sync technology, it’s built for serious gamers who demand precision, speed, and visual clarity.',
        sku: "MONITOR-LCD-BLOODY",
        categoryId: '17'),

    // 041
    ProductModel(
      id: '41',
      title: 'Diamond Nose Stud',
      price: 179.99,
      salePrice: 144.99,
      stock: 22,
      thumbnail: UImages.productImage41,
      description:
      "Bring elegance and creativity to your workspace with the BlushView 24” Designer Monitor. This pastel pink display combines modern design with everyday performance. With a crisp full HD screen and anti-glare coating, it’s perfect for designers, students, and anyone who loves an aesthetically pleasing setup.",
      productType: 'ProductType.single',
      categoryId: '17',
      isFeatured: false,
      sku: "MONITOR-BLUE-BLOODY",
      brand: brands[4],
    ),

    // 042
    ProductModel(
      id: '42',
      title: 'Ruby Drop Necklace',
      price: 179.99,
      thumbnail: UImages.productImage42,
      stock: 23,
      brand: brands[4],
      description:
      "The AquaLite 24” Ultra-Slim Monitor blends soothing aesthetics with everyday performance. Designed for creators, remote workers, and minimalists, its ocean-inspired frame and Full HD display offer an immersive visual experience while complementing any modern workspace.",
      sku: "MONITOR-LCD-BLOODY-BLUE",
      productType: 'ProductType.single',
      categoryId: '17',
    ),

    // 043
    ProductModel(
        id: '43',
        title: 'Antique Silver Ring',
        thumbnail: UImages.productImage43,
        stock: 21,
        price: 479.99,
        salePrice: 452.99,
        productType: 'ProductType.single',
        categoryId: '17',
        isFeatured: false,
        brand: brands[4],
        sku: "MONITOR-GAMING-BLOODY",
        description:
        "The ShadowCore 27” Gaming Monitor is crafted for elite gamers who demand precision and immersion. Featuring a breathtaking curved 240Hz display, ultra-low 1ms response time, and G-SYNC/FreeSync compatibility, every frame is fluid, fast, and flawless. Its aggressive stand design adds a commanding presence to your battle station."),

    // 044
    ProductModel(
        id: '44',
        title: 'Bridal Hand Harness',
        thumbnail: UImages.productImage44,
        stock: 21,
        price: 49.99,
        productType: 'ProductType.single',
        categoryId: '17',
        isFeatured: false,
        brand: brands[4],
        sku: "MOUSE-BLOODY",
        description:
        "The StrikeBlade X7 delivers responsive, lag-free performance with bold aesthetics. Its ergonomic grip ensures comfort during long sessions, while high-DPI tracking and customizable buttons make it perfect for gamers, designers, and power users. The vibrant blue & gray color combo adds futuristic flair to your setup."),

    // 045
    ProductModel(
        id: '45',
        title: 'Gold Coin Necklace',
        thumbnail: UImages.productImage45a,
        images: [UImages.productImage45b],
        stock: 21,
        price: 29.99,
        salePrice: 28.99,
        productType: 'ProductType.variable',
        categoryId: '14',
        brand: brands[3],
        sku: "NORTHSTAR_BAG",
        description:
        "Step out in style with the North Star Classic Backpack, featuring a striking red-and-black design and practical layout for everyday use. Whether you’re heading to school, work, or a weekend trip, this durable backpack keeps your essentials organized and secure.",
        productAttributes: [
          ProductAttributeModel(name: 'Color', values: ['Red', 'Green'])
        ],
        productVariations: [
          ProductVariationModel(
              id: '1',
              attributeValues: {'Color': 'Red'},
              stock: 23,
              description: 'This is description of Red',
              sku: 'SKU-NORTHSTAR',
              price: 29.99,
              salePrice: 28.99,
              image: UImages.productImage45a),
          ProductVariationModel(
              id: '2',
              attributeValues: {'Color': 'Green'},
              stock: 23,
              description: 'This is description of Green',
              sku: 'SKU-NORTHSTAR',
              price: 29.99,
              salePrice: 28.99,
              image: UImages.productImage45b),
        ]),

    // 046
    ProductModel(
      id: '46',
      title: 'Pearl Stud Earrings',
      thumbnail: UImages.productImage46,
      stock: 21,
      price: 39.99,
      salePrice: 37.99,
      productType: 'ProductType.single',
      categoryId: '14',
      brand: brands[2],
      sku: "NORTHSTAR_BAG",
      description:
      "The North Star UrbanTech Backpack combines sleek aesthetics with practical performance. Designed for students, professionals, and travelers, this modern grey backpack features a clean look with thoughtful storage, making it ideal for commuting, tech gear, or daily essentials.",
    ),

    // 047
    ProductModel(
      id: '47',
      title: 'Men Silver Kada',
      thumbnail: UImages.productImage47,
      stock: 21,
      price: 39.99,
      productType: 'ProductType.single',
      categoryId: '11',
      brand: brands[1],
      sku: "NIKE-SPORTS-SHOES",
      description:
      "Step into effortless fashion with the BlushSprint Women’s Sneakers, featuring a vibrant pink body, striking gold lace eyelets, and soft white laces. These casual yet stylish shoes are perfect for pairing with jeans, skirts, or athleisure wear—ideal for everything from brunch to weekend strolls.",
    ),

    // 048
    ProductModel(
      id: '48',
      title: 'Zirconia Stone Ring',
      thumbnail: UImages.productImage48,
      stock: 21,
      price: 59.99,
      salePrice: 52.99,
      productType: 'ProductType.single',
      categoryId: '14',
      brand: brands[6],
      sku: "J.-BAG",
      description:
      "Add timeless charm to your collection with the BlushMode Luxe Handbag. Crafted with premium faux leather in a soft blush tone, this structured bag features a stylish gold-lock clasp and a stunning marble-textured tag charm. It’s the perfect fusion of sophistication and practicality for everyday or occasional wear.",
    ),

    // 049
    ProductModel(
        id: '49',
        title: 'Layered Gold Chain',
        thumbnail: UImages.productImage49a,
        images: [UImages.productImage49b],
        stock: 21,
        price: 89.99,
        salePrice: 84.99,
        productType: 'ProductType.variable',
        categoryId: '8',
        brand: brands[5],
        sku: "BREAKOUT-JACKET-RED",
        description:
        "Make a statement with this retro-inspired Varsity Bomber Jacket, featuring a bold red body, contrasting white leather-look sleeves, and a stitched S emblem on the chest. Whether you’re channeling school spirit or street-style cool, this jacket brings timeless edge and warmth in one fresh fit.",
        productAttributes: [
          ProductAttributeModel(name: 'Color', values: ['Blue', 'Red'])
        ],
        productVariations: [
          ProductVariationModel(
              id: '1',
              attributeValues: {'Color': 'Blue'},
              stock: 23,
              description: 'This is description of Blue',
              sku: 'SKU-BREAKOUT',
              price: 89.99,
              salePrice: 84.99,
              image: UImages.productImage49a),
          ProductVariationModel(
              id: '2',
              attributeValues: {'Color': 'Red'},
              stock: 23,
              description: 'This is description of Red',
              sku: 'SKU-BREAKOUT',
              price: 89.99,
              salePrice: 84.99,
              image: UImages.productImage49b),
        ]),

    // 050
    ProductModel(
      id: '50',
      title: 'Bridal Pearl Choker',
      thumbnail: UImages.productImage50,
      stock: 21,
      price: 499.99,
      salePrice: 456.99,
      productType: 'ProductType.single',
      categoryId: '20',
      brand: brands[7],
      sku: "INTERWOOD-SOFA",
      description:
      "Brighten your living space with the SunGlow Modern Tufted Sofa, featuring a bold mustard yellow velvet finish and sleek mid-century silhouette. Designed with deep cushions, wooden tapered legs, and a tufted backrest, it’s the perfect blend of retro charm and modern luxury.",
    ),

    // 051
    ProductModel(
      id: '51',
      title: 'Antique Gold Earrings',
      thumbnail: UImages.productImage51,
      stock: 21,
      price: 599.99,
      salePrice: 576.99,
      productType: 'ProductType.single',
      categoryId: '20',
      brand: brands[7],
      sku: "INTERWOOD-SOFA",
      description:
      "Transform your space with the Velvet Luxe Teal Sofa, boasting rich velvet upholstery and vertical channel tufting for a truly upscale look. With its curved silhouette, plush cushions, and sleek gold-tipped legs, it brings a pop of luxury and modern flair to any room.",
    ),

    // 052
    ProductModel(
      id: '52',
      title: 'Diamond Bracelet',
      thumbnail: UImages.productImage52,
      stock: 21,
      price: 89.99,
      salePrice: 75.99,
      productType: 'ProductType.single',
      categoryId: '16',
      brand: brands[2],
      sku: "APPLE-WATCH",
      description:
      "Stay connected and track your wellness goals in style with the SmartFit Pro. Featuring a minimalist black silicone strap and a bold, edge-to-edge display, this smartwatch is designed for both everyday wear and active lifestyles. Whether you’re on a run or in a meeting, its versatile look and functionality make it your perfect companion.",
    ),

    // 053
    ProductModel(
      id: '53',
      title: 'Gold Plated Maang Tikka',
      thumbnail: UImages.productImage53,
      stock: 21,
      price: 399.99,
      salePrice: 376.99,
      productType: 'ProductType.single',
      categoryId: '16',
      brand: brands[2],
      sku: "APPLE-WATCH",
      description:
      "The Apple Watch Pink Edition is where sophistication and technology unite. With its beautiful blush-toned silicone band and a sleek aluminum case, it’s designed for those who love to stay connected in style. Perfect for tracking health goals, receiving real-time notifications, and navigating your day with ease – all from your wrist.",
    ),

    // 054
    ProductModel(
      id: '54',
      title: 'Silver Charm Necklace',
      thumbnail: UImages.productImage54,
      stock: 2,
      price: 60,
      productType: 'ProductType.single',
      categoryId: '17',
      brand: brands[4],
      sku: "BLOODY-TRIPOD",
      description:
      "Take your content creation to the next level with this LED Ring Light featuring a universal phone holder and a stable tripod stand. Whether you’re recording TikToks, going live on Instagram, joining a Zoom meeting, or taking selfies, this ring light ensures you always shine bright.",
    ),

    // 055
    ProductModel(
      id: '55',
      title: 'Bridal Anklet Set',
      thumbnail: UImages.productImage55,
      stock: 2,
      price: 299.99,
      salePrice: 275.99,
      productType: 'ProductType.single',
      categoryId: '16',
      brand: brands[2],
      sku: "APPLE-WATCH",
      description:
      "Stay connected, organized, and stylish with this premium Apple Watch featuring a clean white sport band. The sleek silver aluminum case houses a sharp Retina display with a classic analog watch face, combining traditional aesthetics with smart functionality.",
    ),

    // 056
    ProductModel(
      id: '56',
      title: 'Ruby Stone Mangalsutra',
      thumbnail: UImages.productImage56,
      stock: 2,
      price: 180,
      salePrice: 177,
      productType: 'ProductType.single',
      categoryId: '8',
      brand: brands[5],
      sku: "BREAKOUT-COAT",
      description:
      "Step out in style with this timeless gray overcoat. Made with a premium wool-blend fabric, this coat is designed to keep you warm without compromising on sophistication. Its minimalist design, single-button closure, and structured shoulders make it perfect for both formal and smart-casual looks.",
    ),

    // 057
    ProductModel(
      id: '57',
      title: 'Gold Plated Cuff Bracelet',
      thumbnail: UImages.productImage57,
      stock: 2,
      price: 49,
      productType: 'ProductType.single',
      categoryId: '8',
      brand: brands[5],
      sku: "BREAKOUT-COAT",
      description:
      "Embrace simplicity with a modern edge in this unisex white hoodie, designed for both comfort and style. With its clean aesthetic and relaxed fit, this hoodie is a staple for minimalist wardrobes, streetwear lovers, or anyone who appreciates cozy fashion with an urban twist.",
    ),

    // 058
    ProductModel(
      id: '58',
      title: 'Traditional Bichiya',
      thumbnail: UImages.productImage58,
      stock: 2,
      price: 799.99,
      salePrice: 743.99,
      productType: 'ProductType.single',
      categoryId: '20',
      brand: brands[7],
      sku: "INTERWOOD-BED",
      description:
      "Redefine your bedroom space with this contemporary wooden bed, featuring a smooth, natural wood finish and a soft upholstered headboard for extra comfort. Perfect for a minimalist or modern decor theme, it offers a cozy and elegant centerpiece for any room.",
    ),

    // 059
    ProductModel(
      id: '59',
      title: 'Designer Ear Cuff',
      thumbnail: UImages.productImage59,
      stock: 2,
      price: 1299,
      salePrice: 743.99,
      productType: 'ProductType.single',
      categoryId: '20',
      brand: brands[7],
      sku: "INTERWOOD-BED",
      description:
      "Elevate your bedroom with this Luxurious Wingback Bed, wrapped in elegant black faux leather and detailed with deep button tufting. The curved high-back headboard adds drama and sophistication, while the plush cushioning ensures ultimate comfort and style.",
    ),

    // 060
    ProductModel(
      id: '60',
      title: 'Royal Kundan Ring',
      thumbnail: UImages.productImage60,
      stock: 2,
      price: 999,
      productType: 'ProductType.single',
      categoryId: '20',
      brand: brands[7],
      sku: "INTERWOOD-BED",
      description:
      "Indulge in the perfect blend of style and serenity with this Modern Upholstered Bed, featuring a clean-lined silhouette and wrapped in luxurious taupe linen fabric. The plush, layered bedding and multiple cushions create a relaxed yet refined aesthetic—ideal for minimalist, Scandinavian, or contemporary bedrooms.",
    ),

    // 061
    ProductModel(
      id: '61',
      title: 'Gold Plated Chain Pendant',
      thumbnail: UImages.productImage61,
      stock: 2,
      price: 129,
      salePrice: 127,
      productType: 'ProductType.single',
      categoryId: '21',
      brand: brands[7],
      sku: "INTERWOOD-LAMP",
      description:
      "Bring timeless charm and soft ambiance to your home with this Classic Ceramic Table Lamp. Featuring a beautifully glazed ivory ceramic base accented with antique brass details, and topped with a linen-textured fabric shade, this piece is a perfect blend of elegance and function. Ideal for bedrooms, living rooms, or entryway consoles.",
    ),

    // 062
    ProductModel(
      id: '62',
      title: 'Sapphire Stud Earrings',
      thumbnail: UImages.productImage62,
      stock: 2,
      price: 259,
      productType: 'ProductType.single',
      categoryId: '21',
      brand: brands[7],
      sku: "INTERWOOD-LAMP",
      description:
      "Elevate your living space with this Classic Wooden Floor Lamp, featuring a beautifully carved solid wood base and a pleated fabric shade that emits a warm, inviting glow. Perfect for living rooms, bedrooms, or study areas, this lamp combines traditional craftsmanship with timeless elegance.",
    ),

    // 063
    ProductModel(
      id: '63',
      title: 'Antique Waist Chain',
      thumbnail: UImages.productImage63,
      stock: 2,
      price: 249,
      salePrice: 212,
      productType: 'ProductType.single',
      categoryId: '20',
      brand: brands[7],
      sku: "INTERWOOD-LAMP",
      description:
      "Experience luxury with our Velvet Dream Tufted Bed, designed with a tall, wingback headboard and deep button detailing. Upholstered in premium teal velvet, it brings both elegance and comfort to your bedroom. Comes with plush cushions and a sturdy wooden frame for ultimate support. Perfect for modern and chic interiors.",
    ),

    // 064
    ProductModel(
      id: '64',
      title: 'Bridal Jadau Necklace',
      thumbnail: UImages.productImage64,
      stock: 2,
      price: 155,
      salePrice: 128,
      productType: 'ProductType.single',
      categoryId: '17',
      brand: brands[4],
      sku: "BLOODY-GAMING-CHAIR",
      description:
      "Level up your gaming with the InfernoX Pro – an ergonomic racing-style chair built for peak comfort and performance. Featuring a high backrest, adjustable armrests, lumbar and neck support, and PU leather finish in a sleek black & red combo. Ideal for gamers, streamers, and long work sessions.",
    ),

    // 065
    ProductModel(
      id: '65',
      title: 'Men’s Gold Ring',
      thumbnail: UImages.productImage65,
      stock: 2,
      price: 620,
      salePrice: 615,
      productType: 'Ring',
      categoryId: '20',
      brand: brands[7],
      sku: "INTERWOOD-LAMP",
      description:
      "Experience the grandeur of royalty with the Royal Elegance King Bed. Featuring a hand-tufted golden velvet headboard with intricate carving and a sleek padded frame, this bed brings unmatched luxury and comfort to your bedroom. Ideal for master suites and high-end interiors.",
    ),

    // 066
    ProductModel(
      id: '66',
      title: 'Silver Plated Bracelet',
      thumbnail: UImages.productImage66,
      stock: 2,
      price: 15,
      productType: 'Bracelet',
      categoryId: '8',
      brand: brands[5],
      sku: "BREAKOUT-JACKET",
      description:
      "Stay warm in style with the Shadow Luxe Black Hoodie – crafted from premium fleece and designed with a sleek matte finish. Its minimalist aesthetic and durable stitching make it perfect for both casual wear and outdoor adventures. Comes with a kangaroo pocket and adjustable hood for added comfort.",
    ),

    // 067
    ProductModel(
        id: '67',
        title: 'Diamond Pendant Set',
        thumbnail: UImages.productImage67a,
        images: [UImages.productImage68, UImages.productImage66],
        stock: 2,
        price: 8,
        productType: 'ProductType.variable',
        categoryId: '7',
        brand: brands[6],
        sku: "POLO-SHIRT",
        description:
        "Add a splash of freshness to your wardrobe with the AquaCore Classic Polo. Made from breathable cotton, it features a sleek collar, button placket, and a perfect slim fit for all-day comfort. Ideal for both casual outings and semi-formal looks.",
        productAttributes: [
          ProductAttributeModel(name: 'Color', values: ['Blue', 'Dark Blue', 'Green']),
          ProductAttributeModel(name: 'Size', values: ['Medium', 'Large'])
        ],
        productVariations: [
          ProductVariationModel(
              id: '1',
              attributeValues: {'Color': 'Blue', 'Size': 'Medium'},
              stock: 23,
              description: 'This is description of Blue',
              sku: 'SKU-BREAKOUT',
              price: 8,
              image: UImages.productImage67a),

          ProductVariationModel(
              id: '4',
              attributeValues: {'Color': 'Dark Blue', 'Size': 'Large'},
              stock: 23,
              description: 'This is description of Blue',
              sku: 'SKU-BREAKOUT',
              price: 8,
              image: UImages.productImage67a),
          ProductVariationModel(
              id: '5',
              attributeValues: {'Color': 'Green', 'Size': 'Medium'},
              stock: 23,
              description: 'This is description of Blue',
              sku: 'SKU-BREAKOUT',
              price: 8,
              image: UImages.productImage68),
          ProductVariationModel(
              id: '6',
              attributeValues: {'Color': 'Green', 'Size': 'Large'},
              stock: 23,
              description: 'This is description of Blue',
              sku: 'SKU-BREAKOUT',
              price: 8,
              image: UImages.productImage67a)
        ]),

    // 068
    ProductModel(
      id: '68',
      title: 'Bridal Polki Earrings',
      thumbnail: UImages.productImage68,
      stock: 2,
      price: 27,
      productType: 'Earrings',
      categoryId: '9',
      brand: brands[5],
      sku: "POLO-JACKET",
      description: "Blue Polo Jeans with white Shades of one size only",
    ),
  ];

  ///
  static final List<BrandCategoryModel> brandCategory = [
    BrandCategoryModel(categoryId: '1', brandId: '1'), // Clothes - Nike
    BrandCategoryModel(categoryId: '1', brandId: '2'), // Clothes - Adidas
    BrandCategoryModel(categoryId: '1', brandId: '6'), // Clothes - Breakout
    BrandCategoryModel(categoryId: '1', brandId: '13'), // Clothes - Polo

    BrandCategoryModel(categoryId: '2', brandId: '1'), // Shoes - Nike
    BrandCategoryModel(categoryId: '2', brandId: '11'), // Shoes - NDURE
    BrandCategoryModel(categoryId: '2', brandId: '4'), // Shoes - Bata
    BrandCategoryModel(categoryId: '2', brandId: '2'), // Shoes - Adidas

    BrandCategoryModel(categoryId: '3', brandId: '7'), // Cosmetics - Dari mooch
    BrandCategoryModel(categoryId: '3', brandId: '10'), // Cosmetics - j.
    BrandCategoryModel(categoryId: '3', brandId: '12'), // Cosmetics - North Star

    BrandCategoryModel(categoryId: '4', brandId: '3'), // Electronics - Apple
    BrandCategoryModel(categoryId: '4', brandId: '5'), // Electronics - Bloody
    BrandCategoryModel(categoryId: '4', brandId: '9'), // Electronics - HP

    BrandCategoryModel(categoryId: '5', brandId: '8'), // Furniture - InterWood

    BrandCategoryModel(categoryId: '6', brandId: '1'), // Sports - Nike
  ];

  static final List<ProductCategoryModel> productCategory = [
    // Clothes Category
    ProductCategoryModel(categoryId: '1', productId: '1'),
    ProductCategoryModel(categoryId: '1', productId: '17'),
    ProductCategoryModel(categoryId: '1', productId: '18'),
    ProductCategoryModel(categoryId: '1', productId: '21'),
    ProductCategoryModel(categoryId: '1', productId: '67'),
    ProductCategoryModel(categoryId: '1', productId: '16'),
    ProductCategoryModel(categoryId: '1', productId: '25'),
    ProductCategoryModel(categoryId: '1', productId: '49'),
    ProductCategoryModel(categoryId: '1', productId: '56'),
    ProductCategoryModel(categoryId: '1', productId: '57'),
    ProductCategoryModel(categoryId: '1', productId: '66'),
    ProductCategoryModel(categoryId: '1', productId: '9'),
    ProductCategoryModel(categoryId: '1', productId: '11'),
    ProductCategoryModel(categoryId: '1', productId: '68'),

    // Shoes Category
    ProductCategoryModel(categoryId: '2', productId: '14'),
    ProductCategoryModel(categoryId: '2', productId: '19'),
    ProductCategoryModel(categoryId: '2', productId: '10'),
    ProductCategoryModel(categoryId: '2', productId: '15'),
    ProductCategoryModel(categoryId: '2', productId: '20'),

    // Cosmetics Category
    ProductCategoryModel(categoryId: '3', productId: '28'),
    ProductCategoryModel(categoryId: '3', productId: '36'),
    ProductCategoryModel(categoryId: '3', productId: '27'),
    ProductCategoryModel(categoryId: '3', productId: '29'),
    ProductCategoryModel(categoryId: '3', productId: '30'),
    ProductCategoryModel(categoryId: '3', productId: '13'),
    ProductCategoryModel(categoryId: '3', productId: '24'),
    ProductCategoryModel(categoryId: '3', productId: '14'),
    ProductCategoryModel(categoryId: '3', productId: '45'),
    ProductCategoryModel(categoryId: '3', productId: '46'),
    ProductCategoryModel(categoryId: '3', productId: '48'),
    ProductCategoryModel(categoryId: '3', productId: '5'),
    ProductCategoryModel(categoryId: '3', productId: '6'),
    ProductCategoryModel(categoryId: '3', productId: '7'),
    ProductCategoryModel(categoryId: '3', productId: '8'),
    ProductCategoryModel(categoryId: '3', productId: '52'),
    ProductCategoryModel(categoryId: '3', productId: '53'),

    // Electronics Category
    ProductCategoryModel(categoryId: '4', productId: '31'),
    ProductCategoryModel(categoryId: '4', productId: '37'),
    ProductCategoryModel(categoryId: '4', productId: '40'),
    ProductCategoryModel(categoryId: '4', productId: '41'),
    ProductCategoryModel(categoryId: '4', productId: '42'),
    ProductCategoryModel(categoryId: '4', productId: '43'),
    ProductCategoryModel(categoryId: '4', productId: '44'),
    ProductCategoryModel(categoryId: '4', productId: '54'),
    ProductCategoryModel(categoryId: '4', productId: '55'),
    ProductCategoryModel(categoryId: '4', productId: '64'),
    ProductCategoryModel(categoryId: '4', productId: '22'),
    ProductCategoryModel(categoryId: '4', productId: '23'),
    ProductCategoryModel(categoryId: '4', productId: '38'),
    ProductCategoryModel(categoryId: '4', productId: '39'),
    ProductCategoryModel(categoryId: '4', productId: '3'),
    ProductCategoryModel(categoryId: '4', productId: '4'),
    ProductCategoryModel(categoryId: '4', productId: '32'),
    ProductCategoryModel(categoryId: '4', productId: '33'),
    ProductCategoryModel(categoryId: '4', productId: '34'),
    ProductCategoryModel(categoryId: '4', productId: '35'),

    // Furniture Category
    ProductCategoryModel(categoryId: '5', productId: '50'),
    ProductCategoryModel(categoryId: '5', productId: '51'),
    ProductCategoryModel(categoryId: '5', productId: '58'),
    ProductCategoryModel(categoryId: '5', productId: '59'),
    ProductCategoryModel(categoryId: '5', productId: '60'),
    ProductCategoryModel(categoryId: '5', productId: '63'),
    ProductCategoryModel(categoryId: '5', productId: '65'),
    ProductCategoryModel(categoryId: '5', productId: '61'),
    ProductCategoryModel(categoryId: '5', productId: '62'),

    // Shoes Category
    ProductCategoryModel(categoryId: '6', productId: '26'),
    ProductCategoryModel(categoryId: '6', productId: '2'),

    // Shirts
    ProductCategoryModel(categoryId: '7', productId: '1'),
    ProductCategoryModel(categoryId: '7', productId: '17'),
    ProductCategoryModel(categoryId: '7', productId: '18'),
    ProductCategoryModel(categoryId: '7', productId: '21'),
    ProductCategoryModel(categoryId: '7', productId: '67'),

    // Jackets
    ProductCategoryModel(categoryId: '8', productId: '16'),
    ProductCategoryModel(categoryId: '8', productId: '25'),
    ProductCategoryModel(categoryId: '8', productId: '49'),
    ProductCategoryModel(categoryId: '8', productId: '56'),
    ProductCategoryModel(categoryId: '8', productId: '57'),
    ProductCategoryModel(categoryId: '8', productId: '66'),

    // Shorts
    ProductCategoryModel(categoryId: '9', productId: '9'),
    ProductCategoryModel(categoryId: '9', productId: '11'),
    ProductCategoryModel(categoryId: '9', productId: '68'),

    // Formal Shoes
    ProductCategoryModel(categoryId: '10', productId: '14'),
    ProductCategoryModel(categoryId: '10', productId: '19'),

    // Sports Shoes
    ProductCategoryModel(categoryId: '11', productId: '10'),
    ProductCategoryModel(categoryId: '11', productId: '15'),
    ProductCategoryModel(categoryId: '11', productId: '20'),

    // Face
    ProductCategoryModel(categoryId: '12', productId: '28'),
    ProductCategoryModel(categoryId: '12', productId: '36'),

    // Hair Oils
    ProductCategoryModel(categoryId: '13', productId: '27'),
    ProductCategoryModel(categoryId: '13', productId: '29'),
    ProductCategoryModel(categoryId: '13', productId: '30'),

    // Bags
    ProductCategoryModel(categoryId: '14', productId: '13'),
    ProductCategoryModel(categoryId: '14', productId: '24'),
    ProductCategoryModel(categoryId: '14', productId: '14'),
    ProductCategoryModel(categoryId: '14', productId: '45'),
    ProductCategoryModel(categoryId: '14', productId: '46'),
    ProductCategoryModel(categoryId: '14', productId: '48'),

    // Perfumes
    ProductCategoryModel(categoryId: '15', productId: '5'),
    ProductCategoryModel(categoryId: '15', productId: '6'),
    ProductCategoryModel(categoryId: '15', productId: '7'),
    ProductCategoryModel(categoryId: '15', productId: '8'),

    // Watch
    ProductCategoryModel(categoryId: '16', productId: '52'),
    ProductCategoryModel(categoryId: '16', productId: '53'),

    // Gadgets
    ProductCategoryModel(categoryId: '17', productId: '31'),
    ProductCategoryModel(categoryId: '17', productId: '37'),
    ProductCategoryModel(categoryId: '17', productId: '40'),
    ProductCategoryModel(categoryId: '17', productId: '41'),
    ProductCategoryModel(categoryId: '17', productId: '42'),
    ProductCategoryModel(categoryId: '17', productId: '43'),
    ProductCategoryModel(categoryId: '17', productId: '44'),
    ProductCategoryModel(categoryId: '17', productId: '54'),
    ProductCategoryModel(categoryId: '17', productId: '55'),
    ProductCategoryModel(categoryId: '17', productId: '64'),

    // Laptops
    ProductCategoryModel(categoryId: '18', productId: '22'),
    ProductCategoryModel(categoryId: '18', productId: '23'),
    ProductCategoryModel(categoryId: '18', productId: '38'),
    ProductCategoryModel(categoryId: '18', productId: '39'),

    // Mobiles
    ProductCategoryModel(categoryId: '19', productId: '3'),
    ProductCategoryModel(categoryId: '19', productId: '4'),
    ProductCategoryModel(categoryId: '19', productId: '32'),
    ProductCategoryModel(categoryId: '19', productId: '33'),
    ProductCategoryModel(categoryId: '19', productId: '34'),
    ProductCategoryModel(categoryId: '19', productId: '35'),

    // Bed
    ProductCategoryModel(categoryId: '20', productId: '50'),
    ProductCategoryModel(categoryId: '20', productId: '51'),
    ProductCategoryModel(categoryId: '20', productId: '58'),
    ProductCategoryModel(categoryId: '20', productId: '59'),
    ProductCategoryModel(categoryId: '20', productId: '60'),
    ProductCategoryModel(categoryId: '20', productId: '63'),
    ProductCategoryModel(categoryId: '20', productId: '65'),

    // Lamp
    ProductCategoryModel(categoryId: '21', productId: '61'),
    ProductCategoryModel(categoryId: '21', productId: '62'),

    // Cricket
    ProductCategoryModel(categoryId: '22', productId: '26'),

    // Soccer
    ProductCategoryModel(categoryId: '23', productId: '2'),
  ];
}
