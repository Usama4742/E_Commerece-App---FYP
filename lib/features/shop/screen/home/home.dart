import 'package:flutter/material.dart';
import 'package:mad_project/common/widgets/layout/grid_layout.dart';
import 'package:mad_project/features/shop/screen/home/widgets/Home_AppBar.dart';
import 'package:mad_project/features/shop/screen/home/widgets/home_categories.dart';
import 'package:mad_project/features/shop/screen/home/widgets/promo_slider.dart';
import 'package:mad_project/utils/constants/image_string.dart';
import 'package:mad_project/utils/constants/sizes.dart';
import '../../../../common/custom_shape/container/primary_Header_Container.dart';
import '../../../../common/custom_shape/container/search_container.dart';
import '../../../../common/widgets/product/product_cards/product_cards_vertical.dart';
import '../../../../common/widgets/text/section_heading.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// -- Header of the AppBar

            const TPrimaryHeaderContainer(
              child: Column(
                children: [
                  /// -- AppBar of the Home Page

                  THomeAppBar(),
                  SizedBox(height: TSize.spaceBtwSections),

                  /// -- SearchBar of the Home Page

                  TSearchContainer(text: "Search Your Products in Store"),
                  SizedBox(height: TSize.spaceBtwSections),

                  /// -- Categories of the App

                  Padding(
                    padding: EdgeInsets.only(left: TSize.defaultSpace),
                    child: Column(
                      children: [
                        /// -- Heading
                        TSectionHeading(
                            title: 'Popular Categories',
                            showActionButton: false,
                            textColor: Colors.white),
                        SizedBox(height: TSize.spaceBtwItems),

                        /// -- Categories
                        THomeCategories(),
                        SizedBox(height: TSize.spaceBtwSections),
                      ],
                    ),
                  )
                ],
              ),
            ),

            /// -- Body

            Padding(
              padding: const EdgeInsets.all(TSize.defaultSpace),
              child: Column(
                children: [
                  /// -- Promo slider of the app
                  const TPromoSlider(
                    banners: [
                      TImages.promoBanner_1,
                      TImages.promoBanner_2,
                      TImages.promoBanner_3,
                      TImages.promoBanner_4,
                      TImages.promoBanner_5
                    ],
                  ),

                  const SizedBox(height: TSize.spaceBtwItems),

                  /// --  Heading
                   TSectionHeading(title: 'Popular Products', onPressed: () {},),
                  const SizedBox(height: TSize.spaceBtwItems),

                  
                  /// -- Popular Products
                 TGridLayout(itemCount: 4, itemBuilder: (_, index) => const TProductCardVertical())
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
