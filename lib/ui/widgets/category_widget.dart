import 'package:flutter/material.dart';
import 'package:project_task/ui/widgets/rounded_container.dart';
import 'package:project_task/utils/responsive_extension.dart';

import '../../data/models/shop/shop_category.dart';

class CategoryWidget extends StatelessWidget {
final ShopCategory shopCategory;
CategoryWidget(this.shopCategory);
  @override
  Widget build(BuildContext context) {
    return RoundedContainer(
      width: 104.w,
      height: 40.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.network(shopCategory.icon,width: 20.w,),
          SizedBox(width: 4.w),
          Expanded(
            child: Text(
              shopCategory.name,
              style: TextStyle(fontSize: 12.sp),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
