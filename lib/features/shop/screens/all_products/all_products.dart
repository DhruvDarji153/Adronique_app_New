import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/appbar/appbar.dart';
import 'package:my_app/features/shop/controllers/product/all_products_controller.dart';
import 'package:my_app/utils/helpers/cloud_helper_functions.dart';
import '../../../../common/widgets/products/sortable_products.dart';
import '../../../../common/widgets/shimmer/vertical_product_shimmer.dart';
import '../../models/product_model.dart';

class AllProductsScreen extends StatelessWidget {
  const AllProductsScreen({super.key, this.query, this.futureMethod, required this.title});


  final String title;
  final Future<List<ProductModel>>? futureMethod;
  final Query? query;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AllProductsController());
    return Scaffold(
      appBar: UAppBar(showBackArrow: true,
      title: Text(title, style: Theme.of(context).textTheme.headlineSmall)),

      body: SingleChildScrollView(
        child: Padding(
            padding: UPadding.screenPadding,
        child: FutureBuilder(
            future: futureMethod ?? controller.fetchProductsByQuery(query),
            builder: (context, snapshot) {

              const loader = UVerticalProductShimmer();
             final widget = UCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot, loader: loader);
             if(widget != null) return widget;

             List<ProductModel> products = snapshot.data!;
              return USortableProducts(products: products);
            },
        ),
        ),
      ),
    );
  }
}

