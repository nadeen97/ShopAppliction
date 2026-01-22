import 'package:flutter/material.dart';
import 'package:project_task/data/models/shop/shop_store.dart';
import 'package:project_task/ui/widgets/rounded_container.dart';
import 'package:project_task/utils/app_colors.dart';
import 'package:project_task/utils/responsive_extension.dart';

class ShopWidget extends StatelessWidget {
  ShopWidget({super.key, required this.shopStore});
  ShopStore shopStore;

  @override
  Widget build(BuildContext context) {
    return RoundedContainer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.sp),
            child: Image.network(
              shopStore.logo,
              width: 60.w,
              height: 60.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 60.w,
                  height: 60.h,
                  color: AppColors.grayColor,
                  child: Icon(Icons.store, size: 30.sp),
                );
              },
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.store, size: 14.sp, color: AppColors.primaryColor),
              SizedBox(width: 4.w),
              Flexible(
                child: Text(
                  shopStore.name,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.star, size: 14.sp, color: Colors.amber),
              SizedBox(width: 4.w),
              Text(
                shopStore.rating?.toString() ?? '0.0',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.primaryColor,
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.location_on, size: 14.sp, color: AppColors.grayColor),
              SizedBox(width: 4.w),
              Flexible(
                child: Text(
                  shopStore.location,
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: AppColors.grayColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
