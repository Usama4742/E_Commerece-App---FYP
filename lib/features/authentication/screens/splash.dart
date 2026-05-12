import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mad_project/features/authentication/screens/onboarding/onboarding.dart';
import 'package:mad_project/utils/constants/sizes.dart';
import '../../../utils/constants/image_string.dart';
import '../../../utils/helpers/helper_function.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(
      const Duration(seconds: 5),
      () {
        Get.off(const OnBoardingScreen());
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunction.isDarkMode(context);
    return Scaffold(
      body: Column(
        children: [
          const Padding(padding: EdgeInsets.only(top: 10.0)),

           Text('A Final Year Project', style: Theme.of(context).textTheme.headlineLarge),
          Image(
            image: AssetImage(dark ? TImages.darkSplash : TImages.lightSplash),
          ),


           Text('Presented By :', style:Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: TSize.spaceBtwItems),
           Text('Kiran Saleem                      (F20-BS CS-5009)', style:Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: TSize.spaceBtwItems / 5),
           Text('Sabiha Abdul-Majeed        (F20-BS CS-5101)', style:Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: TSize.spaceBtwItems / 5),
           Text('Muhammad Usama          (F20-BS CS-5035)', style:Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: TSize.spaceBtwItems / 5),
        ],
      ),
    );
  }
}
