import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:space_assim/core/routing/app_routes.dart';
import 'package:space_assim/core/styles/app_asset.dart';
import 'package:space_assim/core/styles/app_color.dart';
import 'package:space_assim/core/styles/app_textStyle.dart';
import 'package:space_assim/core/widgets/primary_button_widget.dart';

class OnboardingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColors,
      body: Stack(
        children: [
          Image.asset(AppAsset.onBoardingScreen, fit: BoxFit.fitHeight),
          Positioned(
            left: 16,
            right: 16,
            top: 0,
            bottom: 0,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Explore\nThe\nUniverse',
                style: AppTextStyle.titleLarge,
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 32,
            child: PrimaryButtonWidget(
              text: 'Explore',
              color: AppColors.redColor,
              borderRadius: 50,
              onPressed: () {
                context.pushReplacement(AppRoutes.exploreScreen);
                // go to the next screen
              },
            ),
          ),
        ],
      ),
    );
  }
}
