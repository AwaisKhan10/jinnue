import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jiinue/componenets/buttons/custom_button.dart';
import 'package:jiinue/providers/sign_up_provider.dart';
import 'package:jiinue/themes/app_colors.dart';
import 'package:jiinue/utils/constants/app_assets.dart';
import 'package:jiinue/utils/constants/auth_field_decoration.dart';
import 'package:jiinue/utils/constants/text_style.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  // Track selected tab (Phone or Email)
  bool isPhoneSelected = true; // Default is Phone tab
  bool isPhoneRegistered = false; // Flag to track phone registration

  @override
  Widget build(BuildContext context) {
    final signUpState = ref.watch(signUpProvider);

    // Create a TextEditingController for the phone number
    // final phoneController = TextEditingController();
    // final emailController = TextEditingController();

    // Check if both country code and phone number are filled
    bool isFormValid = ref.watch(signUpProvider.notifier).isFormValid();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.white,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.black,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Sign Up", style: AppTextStyles.h1),
              30.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _tabs(
                    onPressed: () {
                      setState(() {
                        isPhoneSelected = true; // Switch to Phone tab
                      });
                    },
                    title: 'Phone',
                    iconImage: AppAssets.phone,
                    color:
                        isPhoneSelected ? AppColors.lightGrey : AppColors.white,
                  ),
                  _tabs(
                    onPressed: () {
                      setState(() {
                        isPhoneSelected = false; // Switch to Email tab
                      });
                    },
                    title: 'Email',
                    iconImage: AppAssets.email,
                    color: !isPhoneSelected
                        ? AppColors.lightGrey
                        : AppColors.white,
                  ),
                ],
              ),
              40.verticalSpace,
              isPhoneSelected
                  ? Text("Phone", style: AppTextStyles.body)
                  : Text("Email", style: AppTextStyles.body),
              5.verticalSpace,

              // Display phone number input or email input based on selected tab
              isPhoneSelected
                  ? Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            showCountryPicker(
                              context: context,
                              showPhoneCode: true,
                              onSelect: (Country country) {
                                ref
                                    .read(signUpProvider.notifier)
                                    .updateCountryCode(
                                      '${country.flagEmoji} +${country.phoneCode}',
                                    );
                              },
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 12, vertical: 16),
                            decoration: BoxDecoration(
                              color: AppColors.textFilledColor,
                              border: Border.all(
                                  color: AppColors.textFiledBorderColor,
                                  width: 1.0),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Row(
                              children: [
                                Text(signUpState['countryCode']!),
                                Icon(Icons.arrow_drop_down),
                              ],
                            ),
                          ),
                        ),
                        8.horizontalSpace,
                        Expanded(
                          child: TextFormField(
                            // controller: phoneController,
                            keyboardType: TextInputType.phone,
                            decoration: authFieldDecoration.copyWith(
                              hintText: '000-000-0000',
                            ),
                            onChanged: (phone) {
                              ref
                                  .read(signUpProvider.notifier)
                                  .updatePhoneNumber(phone);
                              setState(() {
                                isPhoneRegistered = phone
                                    .isNotEmpty; // Update registration status
                              });
                            },
                          ),
                        ),
                      ],
                    )
                  : TextFormField(
                      // controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: authFieldDecoration.copyWith(
                        hintText: 'example@example.com',
                      ),
                      onChanged: (email) {
                        ref.read(signUpProvider.notifier).updateEmail(email);
                      },
                    ),

              10.verticalSpace,
              Text(
                "You will receive an OTP (One-Time Password) to verify your number.",
                style: AppTextStyles.bodySm,
              ),
              20.verticalSpace,
              Text("Your Name", style: AppTextStyles.body),
              5.verticalSpace,
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      keyboardType: TextInputType.name,
                      decoration: authFieldDecoration.copyWith(
                        hintText: 'First Name',
                      ),
                    ),
                  ),
                  8.horizontalSpace,
                  Expanded(
                    child: TextFormField(
                      keyboardType: TextInputType.name,
                      decoration: authFieldDecoration.copyWith(
                        hintText: 'Last Name',
                      ),
                    ),
                  ),
                ],
              ),
              40.verticalSpace,
              _orDivider(),
              50.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _socialButton(
                    onTap: () {
                      if (!isPhoneRegistered) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                "Please register your phone number first."),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      } else {
                        // Handle social media login
                      }
                    },
                    imgIcon: AppAssets.sim,
                  ),
                  _socialButton(
                    onTap: () {
                      if (!isPhoneRegistered) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                "Please register your phone number first."),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      } else {
                        // Handle social media login
                      }
                    },
                    imgIcon: AppAssets.google,
                  ),
                  _socialButton(
                    onTap: () {
                      if (!isPhoneRegistered) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                "Please register your phone number first."),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      } else {
                        // Handle social media login
                      }
                    },
                    imgIcon: AppAssets.apple,
                  ),
                  _socialButton(
                    onTap: () {
                      if (!isPhoneRegistered) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                "Please register your phone number first."),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      } else {
                        // Handle social media login
                      }
                    },
                    imgIcon: AppAssets.fb,
                  ),
                ],
              ),
              50.verticalSpace,
              CustomButton(
                onPressed: isPhoneRegistered && isFormValid ? () {} : null,
                title: 'Proceed',
                color: isPhoneRegistered && isFormValid
                    ? AppColors.primary
                    : AppColors.grey,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("Already have an account? ", style: AppTextStyles.body),
                  Text(
                    "Login",
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      // bottomNavigationBar: ,
    );
  }
}

_tabs({
  required VoidCallback? onPressed,
  required String? title,
  required String? iconImage,
  required Color? color,
}) {
  return Expanded(
    child: GestureDetector(
      onTap: onPressed,
      child: Container(
        margin: EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(10.r)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.asset(
              "$iconImage",
              scale: 4,
            ),
            Text(
              "$title",
              style: AppTextStyles.body,
            ),
          ],
        ),
      ),
    ),
  );
}

_orDivider() {
  return Row(
    children: [
      Expanded(child: Divider()),
      15.horizontalSpace,
      Text('OR'),
      15.horizontalSpace,
      Expanded(child: Divider()),
    ],
  );
}

_socialButton({required VoidCallback? onTap, required String? imgIcon}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      height: 60,
      width: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(
            color: AppColors.grey,
            width: 1.0.w,
          ),
          borderRadius: BorderRadius.circular(16.r)),
      child: Image.asset(
        '$imgIcon',
        scale: 2.5,
      ),
    ),
  );
}
