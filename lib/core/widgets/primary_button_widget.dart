import 'package:flutter/material.dart';
import 'package:space_assim/core/styles/app_color.dart';
import 'package:space_assim/core/styles/app_textStyle.dart';

class PrimaryButtonWidget extends StatelessWidget {
  final VoidCallback? onPressed;
  final String? text;
  final Color? color;
  final Color? textColor;
  final double? width;
  final double? height;
  final double? borderRadius;
  final double? fontSize;

  const PrimaryButtonWidget({
    super.key,
    this.onPressed,
    this.text,
    this.color,
    this.textColor,
    this.width,
    this.height,
    this.borderRadius,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity, 
      height: height ?? 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? Colors.red,
          foregroundColor: textColor ?? Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8),
          ),
        ),
        child:  Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text ?? "",
  
          
          style:AppTextStyle.titleMedium,
        ),
        Icon(Icons.arrow_forward, size: 22,color: AppColors.whiteColor,),
      ],
    ),
      ),
    );
  }
}