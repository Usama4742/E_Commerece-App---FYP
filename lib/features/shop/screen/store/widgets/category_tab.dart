import 'package:flutter/material.dart';
import 'package:mad_project/common/widgets/layout/grid_layout.dart';
import 'package:mad_project/common/widgets/product/product_cards/product_cards_vertical.dart';
import 'package:mad_project/common/widgets/text/section_heading.dart';
import '../../../../../common/widgets/brands/brand_showcase.dart';
import '../../../../../utils/constants/image_string.dart';
import '../../../../../utils/constants/sizes.dart';

class TCategoryTab extends StatelessWidget {
  const TCategoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: const EdgeInsets.all(TSize.defaultSpace),
          child: Column(
            children: [
              /// -- Brands

              const TBrandsShowCase(images: [TImages.productImage1, TImages.productImage2, TImages.productImage3]),
              const TBrandsShowCase(images: [TImages.productImage1, TImages.productImage2, TImages.productImage3]),

              const SizedBox(height: TSize.spaceBtwItems),

              /// Products

              TSectionHeading(title: 'You Might Like', onPressed: () {}),
              const SizedBox(height: TSize.spaceBtwItems),

              TGridLayout(
                  itemCount: 4,
                  itemBuilder: (_, index) => const TProductCardVertical()),
              const SizedBox(height: TSize.spaceBtwItems),
            ],
          ),
        ),
      ],
    );
  }
}
