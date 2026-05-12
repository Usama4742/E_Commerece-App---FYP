import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mad_project/common/custom_shape/container/primary_Header_Container.dart';
import 'package:mad_project/common/widgets/appbar/appbar.dart';
import 'package:mad_project/common/widgets/list_tiles/settings_menu_tile.dart';
import 'package:mad_project/common/widgets/text/section_heading.dart';
import 'package:mad_project/utils/constants/sizes.dart';
import '../../../../common/widgets/list_tiles/user_profile_tile.dart';
import '../../../../utils/constants/colors.dart';
import '../profile/profile_Screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// --  Header

            TPrimaryHeaderContainer(
              child: Column(
                children: [
                  TAppBar(
                      title: Text('Account',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium!
                              .apply(color: TColors.white))),

                  ///-- User Profile Card

                   TUserProfileTile(onPressed: () => Get.to(() => const ProfileScreen())),
                  const SizedBox(height: TSize.spaceBtwSections),
                ],
              ),
            ),

            /// --  Body

             Padding(
              padding: const EdgeInsets.all(TSize.defaultSpace),
              child: Column(
                children: [
                  /// -- Account Settings
                  const TSectionHeading(
                      title: 'Account Settings', showActionButton: false),
                  const SizedBox(height: TSize.spaceBtwItems),

                  const TSettingsMenuTile(
                    icon: Iconsax.safe_home,
                    title: 'My Address',
                    subTitle: 'Set Shopping Delivery Address',
                  ),

                  const TSettingsMenuTile(
                    icon: Iconsax.shopping_cart,
                    title: 'My Cart',
                    subTitle: 'Add, Remove or Move to Check out',
                  ),

                  const TSettingsMenuTile(
                    icon: Iconsax.bag_tick,
                    title: 'My Orders',
                    subTitle: 'In progress or Completed Orders',
                  ),

                  const TSettingsMenuTile(
                    icon: Iconsax.bank,
                    title: 'My Bank Account',
                    subTitle: 'Withdraw balance to Register Bank Account',
                  ),

                  const TSettingsMenuTile(
                    icon: Iconsax.discount_shape,
                    title: 'Discount Coupons',
                    subTitle: 'List of all the discounted Coupons',
                  ),

                  const TSettingsMenuTile(
                    icon: Iconsax.notification,
                    title: 'Notification',
                    subTitle: 'Set any kind of notification',
                  ),

                  const TSettingsMenuTile(
                    icon: Iconsax.security_card,
                    title: 'Account Privacy',
                    subTitle: 'Manage Data Usage and Connected Accounts',
                  ),

                  /// -- App Settings
                  const SizedBox(height: TSize.spaceBtwSections),
                  const TSectionHeading(
                      title: 'App Settings', showActionButton: false),
                  const SizedBox(height: TSize.spaceBtwItems),
                  const TSettingsMenuTile(
                      icon: Iconsax.document_upload,
                      title: 'Load Data',
                      subTitle: 'Upload Data to your Cloud Firebase'),

                  TSettingsMenuTile(
                    icon: Iconsax.location,
                    title: 'GeoLocation',
                    subTitle: 'Set Recommendations based on location',
                    trailing: Switch(value: true, onChanged: (value) {} ),
                  ),

                  TSettingsMenuTile(
                    icon: Iconsax.security_user,
                    title: 'Safe Mode',
                    subTitle: 'Search result is safe for all ages',
                    trailing: Switch(value: false, onChanged: (value) {} ),
                  ),
                  TSettingsMenuTile(
                    icon: Iconsax.image,
                    title: 'HD Quality Image',
                    subTitle: 'Set Image Quality to be seen',
                    trailing: Switch(value: true, onChanged: (value) {} ),
                  ),

                  /// -- Logout Button
                   const SizedBox(height: TSize.spaceBtwSections),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(onPressed: () {}, child: const Text('LogOut')),
                  ),
                  const SizedBox(height: TSize.spaceBtwItems * 2.5),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
