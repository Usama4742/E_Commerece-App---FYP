import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mad_project/utils/constants/image_string.dart';
import 'package:mad_project/utils/constants/sizes.dart';
import 'package:mad_project/utils/constants/text_string.dart';

import '../../../../utils/helpers/helper_function.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: () => Get.back(),  icon: const Icon(CupertinoIcons.clear))
        ],
      ),
      body:  SingleChildScrollView(
        child: Padding(
            padding: const EdgeInsets.all(TSize.defaultSpace),
        child: Column(
          children: [
            ///Images
            Image(
              image: const AssetImage(TImages.deliveredEmailIllustrations),
              width: THelperFunction.screenWidth() * 0.6,
            ),
            const SizedBox(height: TSize.spaceBtwSections),

            ///Title and Subtitle
            Text(TText.changeYourPasswordTitle,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center),

            Text(TText.changeYourPasswordSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center),
            const SizedBox(height: TSize.spaceBtwSections),
            ///Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                  onPressed: () {},
                  child: const Text(TText.done)),
            ),
            const SizedBox(height: TSize.spaceBtwItems),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                  onPressed: () {},
                  child: const Text(TText.resendEmail)),
            ),

          ],
        ),),
      ),
    );
  }
}
