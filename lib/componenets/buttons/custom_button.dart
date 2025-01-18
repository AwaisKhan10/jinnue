// ignore_for_file: must_be_immutable, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jiinue/themes/app_colors.dart';
import 'package:jiinue/utils/constants/text_style.dart';

class CustomButton extends StatelessWidget {
  VoidCallback? onPressed;
  final String? title;
  Color? color;
  CustomButton(
      {required this.onPressed, required this.title, required this.color});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 12),
        alignment: Alignment.center,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(12.r)),
        child: Text(
          '$title',
          style: AppTextStyles.h3.copyWith(color: AppColors.white),
        ),
      ),
    );
  }
}
