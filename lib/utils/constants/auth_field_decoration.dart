import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jiinue/themes/app_colors.dart';
import 'package:jiinue/utils/constants/text_style.dart';

final authFieldDecoration = InputDecoration(
  hintText: "Enter your email",
  hintStyle: AppTextStyles.body.copyWith(color: AppColors.black),
  prefixIconColor: AppColors.grey,
  suffixIconColor: AppColors.grey,
  fillColor: AppColors.textFilledColor,
  filled: true,
  contentPadding: EdgeInsets.all(20),
  border: InputBorder.none,
  enabledBorder: OutlineInputBorder(
      borderSide:
          const BorderSide(color: AppColors.textFiledBorderColor, width: 0.0),
      borderRadius: BorderRadius.circular(5.r)),
  focusedBorder: OutlineInputBorder(
      borderSide:
          const BorderSide(color: AppColors.textFiledBorderColor, width: 1.0),
      borderRadius: BorderRadius.circular(5.r)),
  errorBorder: OutlineInputBorder(
      borderSide:
          const BorderSide(color: AppColors.textFiledBorderColor, width: 1.0),
      borderRadius: BorderRadius.circular(5.r)),
  disabledBorder: OutlineInputBorder(
      borderSide:
          const BorderSide(color: AppColors.textFiledBorderColor, width: 1.0),
      borderRadius: BorderRadius.circular(5.r)),
  focusedErrorBorder: OutlineInputBorder(
      borderSide:
          const BorderSide(color: AppColors.textFiledBorderColor, width: 1.0),
      borderRadius: BorderRadius.circular(5.r)),
);

class KWhiteColor {}
