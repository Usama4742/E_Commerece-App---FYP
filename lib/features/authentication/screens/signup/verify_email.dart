import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:mad_project/common/Success_Screen/Success_Screen.dart';
import 'package:mad_project/features/authentication/screens/login/login.dart';
import 'package:mad_project/utils/constants/image_string.dart';
import 'package:mad_project/utils/constants/sizes.dart';
import 'package:mad_project/utils/constants/text_string.dart';
import 'package:mad_project/utils/helpers/helper_function.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
              onPressed: () => Get.offAll(const LoginScreen()), icon: const Icon(CupertinoIcons.clear)),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSize.defaultSpace),
          child: Column(
            children: [
              ///Image
              Image(
                image: const AssetImage(TImages.deliveredEmailIllustrations),
                width: THelperFunction.screenWidth() * 0.6,
              ),
              const SizedBox(height: TSize.spaceBtwSections),

              ///Title & Subtitle
              Text(TText.confirmEmail,
                  style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
              const SizedBox(height: TSize.spaceBtwItems),

              Text('Muhammad-Usama.com',
                  style: Theme.of(context).textTheme.labelLarge, textAlign: TextAlign.center),
              const SizedBox(height: TSize.spaceBtwItems),

              Text(TText.confirmEmailSubTitle,
                  style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center),
              const SizedBox(height: TSize.spaceBtwSections),

              ///Button
              SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                      onPressed: () => Get.to(() =>  SuccessScreen(
                        image: TImages.staticSuccessIllustrations,
                        title: TText.yourAccountCreatedTitle,
                        subtitle: TText.yourAccountCreatedSubTitle,
                        onPressed: () => Get.to(() => const LoginScreen()),
                      ),
                          ),
                      child: const Text(TText.tContinue))),
              const SizedBox(height: TSize.spaceBtwItems),

              SizedBox(
                  width: double.infinity,
                  child: TextButton(
                      onPressed: () {}, child: const Text(TText.resendEmail))),
            ],
          ),
        ),
      ),
    );
  }
}
