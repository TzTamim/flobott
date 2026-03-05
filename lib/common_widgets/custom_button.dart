import '../constants/text_font_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../gen/colors.gen.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onTap;
  final String btnName;
  final TextStyle? textStyle;
  final double? borderRadius;
  final Color? bgColor;
  final Color? borderColor;
  final Color? fontColor;
  final double? height;
  final double? width;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Gradient? gradient;
  final bool showBorder;
  final MainAxisAlignment mainAxisAlignment;

  const CustomButton({
    super.key,
    required this.onTap,
    required this.btnName,
    this.textStyle,
    this.borderRadius,
    this.bgColor,
    this.height,
    this.width,
    this.fontColor,
    this.prefixIcon,
    this.suffixIcon,
    this.borderColor,
    this.gradient,
    this.showBorder = false,
    this.mainAxisAlignment = MainAxisAlignment.center,
  });

  static const LinearGradient defaultGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      AppColors.c7FE8F6,
      AppColors.c1466D9,
    ],
  );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? double.infinity,
        height: height ?? 48.h,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        decoration: BoxDecoration(
          gradient: gradient,
          color: gradient == null
              ? (bgColor ?? AppColors.c1466D9)
              : null,
          borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
          border: showBorder
              ? Border.all(color: borderColor ?? AppColors.cC4CDD5)
              : null,
        ),
        child: Row(
          mainAxisAlignment: mainAxisAlignment,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (prefixIcon != null) ...[
              prefixIcon!,
              SizedBox(width: 8.w),
            ],
            Text(
              btnName,
              style: textStyle ??
                  TextFontStyle.textStyle14cF9FAFBMontserrat600.copyWith(
                    color: fontColor ?? AppColors.cF9FAFB,
                  ),
            ),
            if (suffixIcon != null) ...[
              SizedBox(width: 8.w),
              suffixIcon!,
            ],
          ],
        ),
      ),
    );
  }
}