// ignore_for_file: sort_child_properties_last, deprecated_member_use, library_private_types_in_public_api, use_key_in_widget_constructors, unused_local_variable, unused_element

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jiinue/localization/localization.dart';
import 'package:jiinue/providers/onboard_view_model.dart';
import 'package:jiinue/themes/app_colors.dart';
import 'package:jiinue/utils/constants/text_style.dart';

class PrivacyPolicy extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.white,

      ///
      /// App Bar
      ///
      appBar: _appBar(context, ref),

      ///
      /// Start Body
      ///
      body: SingleChildScrollView(
        child: Padding(
            padding: const EdgeInsets.all(20.0),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                "Privacy Policy",
                style: AppTextStyles.h1,
              ),
              20.verticalSpace,
              Text(
                "Your privacy is important to us. It is Jiinue's policy to respect your privacy and comply with any applicable law and regulation regarding any personal information we may collect about you, including via our app, Jiinue, and its associated services.\n\nPersonal information is any information about you which can be used to identify you. This includes information about you as a person (such as name, address, and date of birth), your devices, payment details, and even information about how you use an app or online service.\n\nIn the event our app contains links to third-party sites and services, please be aware that those sites and services have their own privacy policies. After following a link to any third-party content, you should read their posted privacy policy information about how they collect and use personal information. This Privacy Policy does not apply to any of your activities after you leave our app.",
                style:
                    AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w300),
              ),
              20.verticalSpace,
              Text(
                "Information we collect",
                style: AppTextStyles.h1,
              ),
              10.verticalSpace,
              Text(
                "Information we collect falls into one of two categories: “voluntarily provided” information and “automatically collected” information.\n\n“Voluntarily provided” information refers to any information you knowingly and actively provide us when using our app and its associated services.\n\n“Automatically collected” information refers to any information automatically sent by your device in the course of accessing our app and its associated services.",
                style:
                    AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w300),
              ),
            ])),
      ),
    );
  }
}

///
/// App Bar
///

AppBar _appBar(BuildContext context, WidgetRef ref) {
  final signUpState = ref.watch(onbaordViewModel); // Watch the state

  return AppBar(
    backgroundColor: AppColors.white,
    surfaceTintColor: AppColors.white,
    shadowColor: AppColors.white,
    foregroundColor: AppColors.white,
    leading: GestureDetector(
      onTap: () => Navigator.pop(context),
      child: const Icon(
        Icons.arrow_back,
        color: AppColors.black,
      ),
    ),
    elevation: 0,
    actions: [
      Center(
        child: DropdownButton<String>(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          icon: Icon(Icons.keyboard_arrow_down),
          dropdownColor: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          value: signUpState.selectedLanguage,
          underline: SizedBox.shrink(),
          onChanged: (String? newValue) {
            if (newValue != null) {
              // Update the language using Riverpod
              ref
                  .read(localizationViewModel.notifier)
                  .updateLocalization(Locale(newValue));
              ref
                  .read(onbaordViewModel.notifier)
                  .updateSelectedLanguage(newValue);
              print("changed language $newValue");
            }
          },
          items:
              signUpState.languages.map<DropdownMenuItem<String>>((language) {
            return DropdownMenuItem<String>(
              value: language['name'],
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset(
                    language['flag']!,
                    width: 24,
                    height: 24,
                  ),
                  const SizedBox(width: 10),
                  Text(language['fullname']!),
                ],
              ),
            );
          }).toList(),
          // isExpanded: true,
        ),
      )
    ],
  );
}
