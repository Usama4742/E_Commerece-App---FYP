import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:mad_project/features/authentication/screens/splash.dart';
import 'package:mad_project/features/shop/screen/product_details/product_detail.dart';
import 'package:mad_project/utils/theme/theme.dart';

import 'features/personalization/screens/profile/profile_Screen.dart';
import 'features/personalization/screens/settings/settings.dart';




/// use this to setup themes,initial bindings, animation and much more

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return  GetMaterialApp(
      themeMode: ThemeMode.system,
      theme:TAppTheme.lightTheme,
      darkTheme: TAppTheme.darkTheme,
      home: const ProductDetail(),
      debugShowCheckedModeBanner: false,
    );
  }
}