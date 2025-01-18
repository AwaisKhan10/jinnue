// ignore_for_file: deprecated_member_use, use_key_in_widget_constructors, library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'dart:async';
import 'package:jiinue/themes/app_colors.dart';
import 'package:jiinue/utils/constants/app_assets.dart';
import 'package:jiinue/utils/constants/text_style.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _progress = 0.3;
  final int _duration = 5;
  late Timer _timer;

  @override
  void initState() {
    super.initState();

    // Timer to update the progress
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _progress += 1 / _duration;
      });

      if (_progress >= 1.0) {
        _timer.cancel();
        _navigateToNextScreen();
      }
    });
  }

  // Navigate to the next screen after splash screen duration
  void _navigateToNextScreen() {
    Navigator.pushNamed(context, '/onBoardingScreen');
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,

      ///
      /// Start Body
      ///
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "",
          ),

          ///
          /// App logo
          ///
          Center(
            child: Image.asset(
              AppAssets.appLogo,
              height: 223.26,
              width: 235.59,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 40.0),
            child: Column(
              children: [
                Container(
                  width: 200,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  padding: EdgeInsets.all(2),
                  child: LinearProgressIndicator(
                    value: _progress,
                    backgroundColor: AppColors.white,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.primary,
                    ),
                    minHeight: 6.54,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                SizedBox(
                  height: 50,
                ),
                RichText(
                    text: TextSpan(children: [
                  TextSpan(
                      text: 'Copyright © 2019 - 2025',
                      style: AppTextStyles.bodySm
                        ..copyWith(color: AppColors.white)),
                  TextSpan(
                      text: ' Jiinue Tech\n',
                      style: AppTextStyles.bodySm.copyWith(
                          color: AppColors.white, fontWeight: FontWeight.w600)),
                  TextSpan(
                      text: ' Company Ltd. ',
                      style: AppTextStyles.bodySm.copyWith(
                          color: AppColors.white, fontWeight: FontWeight.w600)),
                  TextSpan(
                      text: 'All rights reserved.',
                      style: AppTextStyles.bodySm
                          .copyWith(color: AppColors.white)),
                ])),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
