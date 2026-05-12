import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../curved_Edges/curved_edges_widget.dart';
import 'circular_container.dart';

class TPrimaryHeaderContainer extends StatelessWidget {
  const TPrimaryHeaderContainer({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TCurvedEdgesWidget(
      child: Container(
        color: TColors.primary,
        padding: const EdgeInsets.only(bottom: 0),

        /// -- if [size.isFinite: is not true.in Stack] Error -> README.md file at [Design Errors] # 1
        child: Stack(
          children: [
            /// -- Background Custom Shapes
            Positioned(top: -220, right: -200, child: TCircularContainer(backgroundColor: TColors.textWhite.withOpacity(0.1))),
            Positioned(top: 70, right: -230, child: TCircularContainer(backgroundColor: TColors.textWhite.withOpacity(0.1))),
            child,
          ],
        ),
      ),
    );
  }
}
