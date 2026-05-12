import 'package:flutter/material.dart';
import 'package:mad_project/common/widgets/brands/t_brands_card.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_function.dart';
import '../../custom_shape/container/rounded_container.dart';


class TBrandsShowCase extends StatelessWidget {
  const TBrandsShowCase({
    super.key,
    required this.images,
  });

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return TRoundedContainer(
      showBorder: true,
      borderColor: TColors.darkGrey,
      backgroundColor: Colors.transparent,
      padding: const EdgeInsets.all(TSize.md),
      margin: const EdgeInsets.only(bottom: TSize.spaceBtwItems),
      child: Column(
        children: [
          /// -- Brands with Product Count

          const TBrandsCard(showBorder: false),
          const SizedBox(height: TSize.spaceBtwItems),

          /// Brands Top 3 images product
          Row(
            children: images
                .map((image) => brandTopProductImageWidget(image, context))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget brandTopProductImageWidget(String image, context) {
    return Expanded(
      child: TRoundedContainer(
        height: 100,
        padding: const EdgeInsets.all(TSize.md),
        margin: const EdgeInsets.only(right: TSize.sm),
        backgroundColor: THelperFunction.isDarkMode(context)
            ? TColors.darkGrey
            : TColors.white,
        child: Image(fit: BoxFit.contain, image: AssetImage(image)),
      ),
    );
  }
}
