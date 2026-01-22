import 'package:flutter/material.dart';
class MainButton extends StatelessWidget {
   MainButton({super.key,this.onPressed,required this.buttonTitle,this.buttonColor=Colors.black,this.width=300,this.height=50,this.titleColor=Colors.white});
 void Function()? onPressed;
 final String buttonTitle;
 Color? buttonColor;
 double?width;
 double?height;
 Color?titleColor;
  @override
  Widget build(BuildContext context) {
    return  ElevatedButton(onPressed:this.onPressed , child: Text(this.buttonTitle,style: TextStyle(color: titleColor,fontSize:18 ),),style: ElevatedButton.styleFrom(
      padding: EdgeInsets.all(11),
      backgroundColor: this.buttonColor,
      fixedSize: Size(width!, height!),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

    ));
  }
}
