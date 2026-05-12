import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mad_project/features/shop/screen/product_details/Widgets/product_mata_data.dart';
import 'package:mad_project/utils/constants/sizes.dart';
import 'package:mad_project/utils/helpers/helper_function.dart';
import 'Widgets/product_detail_image_slider.dart';
import 'Widgets/product_share_widgets.dart';


class ProductDetail extends StatelessWidget {
  const ProductDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunction.isDarkMode(context);
    return  const Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// -- 1 - -PRODUCT Image  Slider
            TProductImageSlider(),

            /// 2-- Product Details

            Padding(padding: EdgeInsets.only(right: TSize.defaultSpace, left: TSize.defaultSpace, bottom: TSize.defaultSpace),
              child: Column(
                children: [
                  /// -- Ratings and Share
                  TRatingsAndShare(),
                  /// -- Price title, stock & brands
                  TProductMataData(),
                  /// -- Attributes
                  /// -- Checkout Button
                  /// -- Description
                  /// -- Reviews


                ],
              ),

            ),
          ],
        ),
      ),
    );
  }
}

