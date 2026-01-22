import 'package:flutter/material.dart';
import 'package:project_task/utils/responsive_extension.dart';

import '../../utils/app_colors.dart';
class RoundedContainer extends StatelessWidget {
   RoundedContainer({super.key,this.height,this.width,required this.child});
  double?width;
  double?height;
  Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      width:width ,
      height: height,
      padding: EdgeInsets.symmetric(
        horizontal: 5.w,
        vertical: 5.h,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.grayColor),
        borderRadius: BorderRadius.circular(16.sp),
        color: AppColors.whiteColor,
      ),
      child: child
    );
  }
}
