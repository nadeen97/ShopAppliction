import 'package:flutter/material.dart';
import 'package:project_task/utils/app_colors.dart';
//import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    Key? key,
    this.hintText,
    this.controller,
    this.isObscure = false,
    this.validator,
    this.onChanged,
    this.formFieldKey,
    this.onTap,
    this.label,
    this.textInputType,
    this.contentPadding,
  }) : super(key: key);
  final String? hintText;
  final TextEditingController? controller;
  final bool? isObscure;
  final String? Function(String? value)? validator;
  final void Function(String? value)? onChanged;
  final GlobalKey<FormFieldState>? formFieldKey;
  final void Function()? onTap;
  final String? label;
  final TextInputType? textInputType;
  final EdgeInsets? contentPadding;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: formFieldKey,
      obscureText: isObscure!,
      validator: validator,
      onChanged: onChanged,
      controller: controller,
      onTap: onTap,
      keyboardType: textInputType,
      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        // label: label != null ? Text(label!) : null,
        labelText: label,
        hintText: hintText,
        contentPadding:
            contentPadding ??
            const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
        hintStyle: TextStyle(fontWeight: FontWeight.w500),
        border: OutlineInputBorder(
          // borderSide: BorderSide(color: Colors.red,),
          borderRadius: BorderRadius.circular(16),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.grayColor,),
          borderRadius: BorderRadius.circular(16),
        )
      ),
    );
  }
}
