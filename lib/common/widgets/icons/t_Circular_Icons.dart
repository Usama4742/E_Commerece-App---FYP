import 'package:flutter/material.dart';
import 'package:mad_project/utils/constants/sizes.dart';
import 'package:mad_project/utils/helpers/helper_function.dart';
import '../../../utils/constants/colors.dart';



class TCircularIcon extends StatelessWidget {
  /// A custom Circular icon widget with background color
  ///
  /// Properties
  /// Container[width], [height], [backgroundColor].
  ///
  /// Icon's [Size], [color] & [onPressed].
  const TCircularIcon({
    super.key,
    this.width,
    this.height,
    this.size = TSize.lg,
    required this.icon,
    this.color,
    this.backgroundColor,
    this.onPressed,
  });

  final double? width, height, size;
  final IconData icon;
  final Color? color;
  final Color? backgroundColor;
  final VoidCallback? onPressed;


  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
          color: backgroundColor != null
            ? backgroundColor!
            : THelperFunction.isDarkMode(context)
                ? TColors.black.withOpacity(0.9)
                : TColors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(100),
    ),
    child: IconButton(onPressed: onPressed, icon: Icon(icon,color: color, size: size)),
    );
  }
}
