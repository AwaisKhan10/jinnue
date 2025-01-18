// ignore_for_file: sort_child_properties_last, deprecated_member_use, library_private_types_in_public_api, use_key_in_widget_constructors, unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jiinue/componenets/buttons/custom_button.dart';
import 'package:jiinue/localization/localization.dart';
import 'package:jiinue/providers/app_state_provider.dart';

import 'package:jiinue/providers/onboard_view_model.dart';
import 'package:jiinue/themes/app_colors.dart';
import 'package:jiinue/utils/constants/app_assets.dart';
import 'package:jiinue/utils/constants/text_style.dart';

final checkBoxProvider = StateProvider<bool>((ref) => false);

class OnBoardingScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appProvider);
    final onBoarding = ref.watch(onbaordViewModel.notifier);
    final isChecked = ref.watch(checkBoxProvider);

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
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ///
          /// Header
          ///
          _header(context),

          ///
          /// Information Collected
          ///
          ExpansionTileDemo(),

          ///
          /// Check Box
          ///
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6.0),
            child: Row(
              children: [
                Checkbox(
                  checkColor: AppColors.white,
                  activeColor: AppColors.primary,
                  value: isChecked,
                  onChanged: (value) {
                    ref.read(checkBoxProvider.notifier).state = value!;
                  },
                ),
                Flexible(
                  child: Wrap(
                    children: [
                      Text(
                        "By signing up you agree to our ",
                        style:
                            AppTextStyles.body.copyWith(color: AppColors.black),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, '/termsAndUse');
                        },
                        child: Text(
                          "Terms of Use ",
                          style: AppTextStyles.body.copyWith(
                              color: AppColors.black,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                      Text(
                        "and ",
                        style:
                            AppTextStyles.body.copyWith(color: AppColors.black),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, '/privacyPolicy');
                        },
                        child: Text(
                          "Privacy Policy",
                          style: AppTextStyles.body.copyWith(
                              color: AppColors.black,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),

          ///
          /// Custom Button
          ///
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
            child: CustomButton(
              onPressed: () {
                isChecked
                    ? Navigator.pushNamed(context, '/signup')
                    : ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please Select the checkbox"),
                          duration: Duration(seconds: 2),
                        ),
                      );
              },
              title: 'Agree And Continue',
              color: isChecked ? AppColors.primary : AppColors.grey,
            ),
          ),
        ]),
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
    leading: IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => Navigator.pop(context),
    ),
    title: const Text(''),
    centerTitle: true,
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

///
/// Header
///

Widget _header(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.all(16.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context).translate('agree_and_continue'),
          style:
              AppTextStyles.h1.copyWith(color: AppColors.black, fontSize: 32),
        ),
        SizedBox(height: 16.h),
        Text(
          AppLocalizations.of(context).translate('we_need_permission'),
          style: AppTextStyles.h3.copyWith(color: AppColors.black),
        ),
        SizedBox(height: 8.h),
        Text(
          AppLocalizations.of(context).translate('we_need_permission_detail'),
          style: AppTextStyles.bodyLg.copyWith(
              color: AppColors.black.withOpacity(0.70),
              fontWeight: FontWeight.w400),
        ),
        SizedBox(height: 8.h),
        Text(
          AppLocalizations.of(context).translate('we_need_permission_details'),
          style: AppTextStyles.bodyLg.copyWith(
              color: AppColors.black.withOpacity(0.70),
              fontWeight: FontWeight.w400),
        ),
        SizedBox(height: 16.h),
        Text(
          AppLocalizations.of(context).translate('information_collected'),
          style: AppTextStyles.h3.copyWith(color: AppColors.black),
        ),
        SizedBox(height: 8),
      ],
    ),
  );
}

///
/// Expansion Tile
///
class ExpansionTileDemo extends StatefulWidget {
  @override
  _ExpansionTileDemoState createState() => _ExpansionTileDemoState();
}

class _ExpansionTileDemoState extends State<ExpansionTileDemo> {
  int _expandedIndex = -1; // No tile expanded initially

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      children: [
        _buildExpansionTile(
          index: 0,
          imageIcon: AppAssets.mappin,
          title: AppLocalizations.of(context).translate('location'),
          content: AppLocalizations.of(context).translate('location_detail'),
        ),
        _buildExpansionTile(
          index: 1,
          imageIcon: AppAssets.users,
          title: AppLocalizations.of(context).translate('Contacts'),
          content: AppLocalizations.of(context).translate('contacts_details'),
        ),
        _buildExpansionTile(
          index: 2,
          imageIcon: AppAssets.devicetablet,
          title: AppLocalizations.of(context).translate('device_ids'),
          content: AppLocalizations.of(context).translate('device_ids_details'),
        ),
        _buildExpansionTile(
          index: 3,
          imageIcon: AppAssets.fingerprint,
          title: AppLocalizations.of(context).translate('biometric_login'),
          content:
              AppLocalizations.of(context).translate('biometric_login_detail'),
        ),
      ],
    );
  }

  Widget _buildExpansionTile({
    required int index,
    required String imageIcon,
    required String title,
    required String content,
  }) {
    return Theme(
      data: Theme.of(context).copyWith(
        dividerColor: Colors.transparent, // Remove the divider color
      ),
      child: ExpansionTile(
        key: UniqueKey(), // Ensure the widget rebuilds correctly
        childrenPadding: EdgeInsets.only(left: 50, right: 25),
        leading: Image.asset(
          imageIcon,
          scale: 4,
        ),
        title: Text(
          title,
          style:
              AppTextStyles.h4.copyWith(color: AppColors.black, fontSize: 16),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              content,
              style: AppTextStyles.body
                  .copyWith(color: AppColors.black.withOpacity(0.70)),
            ),
          ),
        ],
        onExpansionChanged: (bool expanded) {
          setState(() {
            _expandedIndex = expanded ? index : -1; // Update expanded index
          });
        },
        initiallyExpanded:
            _expandedIndex == index, // Open only the selected tile
      ),
    );
  }
}
