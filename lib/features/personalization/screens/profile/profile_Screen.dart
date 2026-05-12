import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mad_project/common/widgets/appbar/appbar.dart';
import 'package:mad_project/common/widgets/images/t_circular_Images.dart';
import 'package:mad_project/common/widgets/text/section_heading.dart';
import 'package:mad_project/features/personalization/screens/profile/widgets/profile_menu.dart';
import 'package:mad_project/utils/constants/image_string.dart';
import 'package:mad_project/utils/constants/sizes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      /// -- Body

      appBar: const TAppBar(
        showBackArrow: true,
        title: Text('Profile Settings'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSize.defaultSpace),
          child: Column(
            children: [
              ///-- Profile Pictures

              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    const TCircularImages(image: TImages.user1, width: 80, height: 80,),
                    TextButton(onPressed: () {}, child: const Text('Change Your Profile Picture')),
                  ],
                ),
              ),

              /// -- Details

              const SizedBox(height: TSize.spaceBtwItems / 2),
              const Divider(),
              const SizedBox(height: TSize.spaceBtwItems),

              const TSectionHeading(title: 'Profile Information', showActionButton: false),

              const SizedBox(height: TSize.spaceBtwItems),

              ProfileMenu(title: 'Name: ', value: 'Muhammad Usama', onPressed: () {}),
              ProfileMenu(title: 'Username: ', value: 'muhammad_usama', onPressed: () {}),

              const SizedBox(height: TSize.spaceBtwItems / 2),
              const Divider(),
              const SizedBox(height: TSize.spaceBtwItems),

              /// -- Heading Personal Info
              const TSectionHeading(title: 'Personal Information', showActionButton: false),
              const SizedBox(height: TSize.spaceBtwItems),

              ProfileMenu(title: 'User ID: ', value: '123456789', icon: Iconsax.copy, onPressed: () {}),
              ProfileMenu(title: 'Email: ', value: 'Muhamad_Usama@gmail.com', onPressed: () {}),
              ProfileMenu(title: 'Phone Number: ', value: '+92-301-0977930', onPressed: () {}),
              ProfileMenu(title: 'Gender: ', value: 'Male', onPressed: () {}),
              ProfileMenu(title: 'Date of Birth: ', value: '01-01-2001', onPressed: () {}),

              const Divider(),
              const SizedBox(height: TSize.spaceBtwItems),

              /// -- Account Deletion

              Center(
                child: TextButton(onPressed: () {} , child: const Text('Delete Account', style: TextStyle(color: Colors.red),)),
              )

            ],
          ),
        ),
      ),
    );
  }
}

