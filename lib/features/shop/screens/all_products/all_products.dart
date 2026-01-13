import 'package:flutter/material.dart';
import 'package:my_app/common/style/padding.dart';
import 'package:my_app/common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/products/sortable_products.dart';

class AllProductsScreen extends StatelessWidget {
  const AllProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UAppBar(showBackArrow: true,
      title: Text('Popular Products', style: Theme.of(context).textTheme.headlineSmall)),

      body: SingleChildScrollView(
        child: Padding(
            padding: UPadding.screenPadding,
        child: USortableProducts(),
        ),
      ),
    );
  }
}

