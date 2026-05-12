import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mad_project/common/styles/spacing_style.dart';
import 'package:mad_project/features/authentication/screens/login/widgets/login_form.dart';
import 'package:mad_project/features/authentication/screens/login/widgets/login_header.dart';
import 'package:mad_project/utils/constants/sizes.dart';
import 'package:mad_project/utils/constants/text_string.dart';
import 'package:mad_project/utils/helpers/helper_function.dart';
import '../../../../common/login_signup/from_divider.dart';
import '../../../../common/login_signup/social_buttons.dart';


class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunction.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWithAppBarHeight,
          child: Column(
            children: [
              ///LOGO, TITLE & SubTitle
              const TLoginHeader(),

              ///Form
              const TLoginForm(),

              ///Divider
              TFormDivider(dividerText: TText.orSignInWith.capitalize!),
              const SizedBox(height: TSize.spaceBtwSections),

              ///Footer
              const TSocialButton(),
            ],
          ),
        ),
      ),
    );
  }
}
