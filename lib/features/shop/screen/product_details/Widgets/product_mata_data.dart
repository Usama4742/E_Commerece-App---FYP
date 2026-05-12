import 'package:flutter/material.dart';
import 'package:mad_project/common/widgets/images/t_circular_Images.dart';
import 'package:mad_project/common/widgets/text/product_price_text.dart';
import 'package:mad_project/common/widgets/text/product_title_text.dart';
import 'package:mad_project/common/widgets/text/t_brand_title_text.dart';
import 'package:mad_project/common/widgets/text/t_brand_title_text_with_verified_icon.dart';
import 'package:mad_project/utils/constants/enums.dart';
import 'package:mad_project/utils/constants/image_string.dart';
import 'package:mad_project/utils/helpers/helper_function.dart';

import '../../../../../common/custom_shape/container/rounded_container.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';

class TProductMataData extends StatelessWidget {
  const TProductMataData({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = THelperFunction.isDarkMode(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Price and Sale Price
        Row(
          children: [
            /// Sale Tag

            TRoundedContainer(
              radius: TSize.sm,
              backgroundColor: TColors.secondary.withOpacity(0.8),
              padding: const EdgeInsets.symmetric(
                  horizontal: TSize.sm, vertical: TSize.xs),
              child: Text(
                "25%",
                style: Theme.of(context)
                    .textTheme
                    .labelLarge!
                    .apply(color: TColors.black),
              ),
            ),

            const SizedBox(width: TSize.spaceBtwItems),

            /// Price

            Text('\$250',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall!
                    .apply(decoration: TextDecoration.lineThrough)),
            const SizedBox(width: TSize.spaceBtwItems),

            const TProductPriceText(price: '175', isLarge: true),
          ],
        ),

        const SizedBox(height: TSize.spaceBtwItems / 1.5),

        /// Title

        const TProductTitleText(title: 'Red and Black Nike Fleets'),
        const SizedBox(height: TSize.spaceBtwItems / 1.5),

        /// Stock Status
        Row(
          children: [
            const TProductTitleText(title: 'Status :'),
            const SizedBox(width: TSize.spaceBtwItems),
            Text('In Stock', style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        const SizedBox(height: TSize.spaceBtwItems / 1.5),

        /// Brand
        Row(
          children: [
            TCircularImages(
              image: TImages.productImage4,
              height: 40,
              width: 40,
              overlayColor: darkMode ? TColors.white : TColors.black,
            ),
            const SizedBox(width: TSize.spaceBtwItems / 1.5),


            const TBrandTitleWithVerifiedIcon(
              title: 'Nike',
              brandTextSize: TextSizes.medium,
            ),
          ],
        ),
      ],
    );
  }
}
