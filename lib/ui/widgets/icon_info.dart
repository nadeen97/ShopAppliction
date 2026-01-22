import 'package:flutter/material.dart';
import 'package:project_task/utils/app_colors.dart';
class IconInfo extends StatelessWidget {
   IconInfo({super.key,required this.icon,required this.title,this.size});
IconData icon;
String title;
double? size;

  @override
  Widget build(BuildContext context) {
    return Row(
       children: [
         Icon(icon,size: size,),
         Text(title,style: TextStyle(fontSize:size ,color: AppColors.primaryColor),)
       ],
    );
  }
}
