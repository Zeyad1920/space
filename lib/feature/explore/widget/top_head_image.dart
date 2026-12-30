import 'package:flutter/material.dart';
import 'package:space_assim/core/styles/app_asset.dart';
import 'package:space_assim/core/styles/app_color.dart';
import 'package:space_assim/core/styles/app_textStyle.dart';

class TopHeadImage extends StatelessWidget {
  final String title;
  final String label;
  const TopHeadImage({super.key, required this.title,  required this.label});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.3,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAsset.topHeadGradiantScreen, fit: BoxFit.cover),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.transParent, AppColors.blackColors],
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Text('$title', style: AppTextStyle.titleMedium),
                  ),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      label,
                      style: AppTextStyle.titleMedium..copyWith(fontSize: 24),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
