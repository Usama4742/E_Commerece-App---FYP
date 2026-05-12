import 'package:flutter/material.dart';
import 'package:mad_project/common/custom_shape/container/search_container.dart';
import 'package:mad_project/common/widgets/appbar/appbar.dart';
import 'package:mad_project/common/widgets/appbar/tabbar.dart';
import 'package:mad_project/common/widgets/layout/grid_layout.dart';
import 'package:mad_project/common/widgets/product/Cart/cart_menu_icon.dart';
import 'package:mad_project/common/widgets/text/section_heading.dart';
import 'package:mad_project/features/shop/screen/store/widgets/category_tab.dart';
import 'package:mad_project/utils/constants/sizes.dart';
import 'package:mad_project/utils/helpers/helper_function.dart';
import '../../../../common/widgets/brands/t_brands_card.dart';
import '../../../../utils/constants/colors.dart';



class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: TAppBar(
          title: Text(
            'Store',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          actions: [
            TCartCounterIcon(onPressed: () {}, iconColor: TColors.white),
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (_, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                automaticallyImplyLeading: false,
                pinned: true,
                floating: true,
                backgroundColor: THelperFunction.isDarkMode(context)
                    ? TColors.black : TColors.white,
                expandedHeight: 440,
                flexibleSpace: Padding(
                  padding: const EdgeInsets.all(TSize.defaultSpace),
                  child: ListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      ///-- Search Bar
                      const SizedBox(height: TSize.spaceBtwItems),
                      const TSearchContainer(
                          text: 'Search in the store',
                          showBorder: true,
                          showBackground: false,
                          padding: EdgeInsets.zero),
                      const SizedBox(height: TSize.spaceBtwSections),

                      /// -- Features Brands
                      TSectionHeading(
                          title: 'Feature Brands', onPressed: () {}),
                      const SizedBox(height: TSize.spaceBtwItems / 1.5),

                      /// -- Brand Grid

                      TGridLayout(
                        itemCount: 4,
                        mainAxisExtent: 80,
                        itemBuilder: (_, index) {
                          return const TBrandsCard(showBorder: false);
                        },
                      ),
                    ],
                  ),
                ),

                /// -- Tabs for the Store Section

                bottom: const TTabBar(
                  tabs: [
                    Tab(child: Text('Sports')),
                    Tab(child: Text('Clothes')),
                    Tab(child: Text('Furniture')),
                    Tab(child: Text('Electronics')),
                    Tab(child: Text('Cosmetics')),
                  ],
                ),
              ),
            ];
          },

          /// -- Body Section
          body: const TabBarView(
            children: [
              TCategoryTab(), TCategoryTab(), TCategoryTab(), TCategoryTab(), TCategoryTab()],
          ),
        ),
      ),
    );
  }
}
