// ignore_for_file: sort_child_properties_last, deprecated_member_use, library_private_types_in_public_api, use_key_in_widget_constructors, unused_local_variable, unused_element

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jiinue/localization/localization.dart';
import 'package:jiinue/providers/onboard_view_model.dart';
import 'package:jiinue/themes/app_colors.dart';
import 'package:jiinue/utils/constants/text_style.dart';

class TermsOfServices extends ConsumerWidget {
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
              "Terms of Services",
              style: AppTextStyles.h1,
            ),
            20.verticalSpace,

            ///
            /// Header
            ///
            Text(
              "These Terms of Service govern your use of Jiinue App, our website located at https://Jiinue.com, and any related services provided by Jiinue App.\n\nWhen you create an Jiinue account or use Jiinue, you agree to abide by these Terms of Service and to comply with all applicable laws and regulations. If you do not agree with these Terms of Service, you are prohibited from further using the app, accessing our website, or using any other services provided by Jiinue.\n\nIf you access or download Jiinue from (1) the Apple App Store, you agree to any Usage Rules set forth in the App Store Terms of Service; and/or (2) the Google Play Store, you agree to the Android, Google Inc. Terms and Conditions including the Google Apps Terms of Service.\n\nWe, Jiinue, reserve the right to review and amend any of these Terms of Service at our sole discretion. Upon doing so, we will update this page and notify you through the app and/or the email address you provided when  you created your account. Any changes to these Terms of Service will take effect immediately from the date of publication.\n\nThese Terms of Service were last updated on 29 January 2022.",
              style: AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w300),
            ),

            Text(
              "By using Jiinue and our website, you warrant on behalf of yourself, any entity who you represent who has entered into these Terms of Service, and your users that you will not:\n\n1. modify, copy, prepare derivative works of, decompile, or reverse engineer Jiinue or any materials and software contained within Jiinue or on our website.\n2. remove any copyright or other proprietary notations from Jiinue or any materials and software contained within Jiinue or on our website;\n3. transfer Jiinue or any of its associated materials to another person or “mirror” the materials on any other server;\n4.knowingly or negligently use Jiinue or any of its associated services in a way that abuses or disrupts our networks or any other service Jiinue provides;\n5.use Jiinue or its associated services to transmit or publish any harassing, indecent, obscene, fraudulent, or unlawful material;\n6.use Jiinue or its associated services in violation of any applicable laws or regulations;\n7.use Jiinue to send unauthorized advertising or spam;\n8.harvest, collect, or gather user data without the user’s consent; or\n9.use Jiinue or its associated services in such a way that may infringe the privacy, intellectual property rights, or other rights of third parties.",
              style: AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w300),
            ),
            20.verticalSpace,

            Text(
              "Intellectual Property",
              style: AppTextStyles.h4,
            ),
            10.verticalSpace,

            Text(
              "The intellectual property in the materials in Jiinue and on our website are owned by or licensed to Jiinue. You may download Jiinue, to view, use, and display the application on your mobile device for your personal use only.\nThis constitutes the grant of a license, not a transfer of title. This license shall automatically terminate if you violate any of these restrictions or these Terms of Service, and may be terminated by Jiinue at any time.",
              style: AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w300),
            ),
            20.verticalSpace,
            Text(
              "User-Generated Content",
              style: AppTextStyles.h4,
            ),
            10.verticalSpace,
            Text(
                style:
                    AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w300),
                "You retain your intellectual property ownership rights over content you submit to us for publication within Jiinue and/or on its corresponding website. We will never claim ownership of your content, but we do require a license from you in order to use it.\nWhen you use Jiinue or its associated services to post, upload, share, or otherwise transmit content covered by intellectual property rights, you grant to us a non-exclusive, royalty-free, transferable, sub-licensable, worldwide license to use, distribute, modify, run, copy, publicly display, translate, or otherwise create derivative works of your content in a manner that is consistent with your privacy preferences and our Privacy Policy.The license you grant us can be terminated at any time by deleting your content or account. However, to the extent that we (or our partners) have used your content in connection with commercial or sponsored content, the license will continue until the relevant commercial or post has been discontinued by us.You give us permission to use your username and other identifying information associated with your account in a manner that is consistent with your privacy preferences, and our Privacy Policy."),
            20.verticalSpace,
            Text(
              "Automatic Updates",
              style: AppTextStyles.h4,
            ),
            10.verticalSpace,
            Text(
                style:
                    AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w300),
                "You give us permission to download and install updates to Jiinue on your device in accordance with your privacy preferences. This permission can be revoked at any time by deleting Jiinue from your device."),
            20.verticalSpace,
            Text(
              "Liability",
              style: AppTextStyles.h4,
            ),
            10.verticalSpace,
            Text(
                style:
                    AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w300),
                "You give us permission to download and install updates to Jiinue on your device in accordance with your privacy preferences. This permission can be revoked at any time by deleting Jiinue from your device."),

            Text(
                style:
                    AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w300),
                "Jiinue and the materials in Jiinue and on our website are provided on an 'as is' basis. To the extent permitted by law, Jiinue makes no warranties, expressed or implied, and hereby disclaims and negates all other warranties including, without limitation, implied warranties or conditions of merchantability, fitness for a particular purpose, or non-infringement of intellectual property, or other violation of rights.\nIn no event shall Jiinue or its suppliers be liable for any consequential loss suffered or incurred by you or any third party arising from the use or inability to use Jiinue, our website, or any other services provided by Jiinue or the materials in Jiinue, even if Jiinue or an authorized representative has been notified, orally or in writing, of the possibility of such damage.\n\nIn the context of this agreement, “consequential loss” includes any consequential loss, indirect loss, real or anticipated loss of profit, loss of benefit, loss of revenue, loss of business, loss of goodwill, loss of opportunity, loss of savings, loss of reputation, loss of use and/or loss or corruption of data, whether under statute, contract, equity, tort (including negligence), indemnity, or otherwise.\nBecause some jurisdictions do not allow limitations on implied warranties, or limitations of liability for consequential or incidental damages, these limitations may not apply to you."),
          ]),
        ),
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
    centerTitle: false,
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
