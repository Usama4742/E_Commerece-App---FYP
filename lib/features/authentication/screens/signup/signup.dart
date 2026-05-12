import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mad_project/features/authentication/screens/signup/widgets_signup/signup_form.dart';
import 'package:mad_project/utils/constants/sizes.dart';
import 'package:mad_project/utils/constants/text_string.dart';

import '../../../../common/login_signup/from_divider.dart';
import '../../../../common/login_signup/social_buttons.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSize.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [


              ///Title
              Text(TText.signupTitle,
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: TSize.spaceBtwSections),



              ///Form
              const SignupForm(),
              const SizedBox(height: TSize.spaceBtwSections),



              ///Divider
              TFormDivider(dividerText: TText.orSignUpWith.capitalize!),
              const SizedBox(height: TSize.spaceBtwSections),



              ///Social Buttons
              const TSocialButton(),
            ],
          ),
        ),
      ),
    );
  }
}

