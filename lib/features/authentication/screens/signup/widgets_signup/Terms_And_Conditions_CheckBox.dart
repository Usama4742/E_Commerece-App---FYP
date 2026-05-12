import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_string.dart';
import '../../../../../utils/helpers/helper_function.dart';

class TermsAndConditionsCheckBox extends StatelessWidget {
  const TermsAndConditionsCheckBox({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    final dark = THelperFunction.isDarkMode(context);
    return Row(
      children: [
        SizedBox(
            width: 24,
            height: 24,
            child:
            Checkbox(value: true, onChanged: (value) {})),
        const SizedBox(width: TSize.spaceBtwItems),
        Text.rich(TextSpan(children: [
          TextSpan(
              text: '${TText.iAgreeTo} ',
              style: Theme.of(context).textTheme.bodySmall),
          TextSpan(
              text: '${TText.privacyPolicy}',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .apply(
                color:
                dark ? TColors.white : TColors.primary,
                decoration: TextDecoration.underline,
                decorationColor:
                dark ? TColors.white : TColors.primary,
              )),
          TextSpan(
              text: '  ${TText.and}  ',
              style: Theme.of(context).textTheme.bodySmall),
          TextSpan(
              text: TText.termOfUse,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .apply(
                color:
                dark ? TColors.white : TColors.primary,
                decoration: TextDecoration.underline,
                decorationColor:
                dark ? TColors.white : TColors.primary,
              )),
        ]))
      ],
    );
  }
}