import 'package:flobott/common_widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/text_font_style.dart';
import '../gen/assets.gen.dart';          
import '../gen/colors.gen.dart';
import '../helpers/ui_helpers.dart';



class CustomSuccessCompletedDialog extends StatelessWidget {
  final String title;
  final String message;
  final String? iconPath;               
  final double? iconWidth;
  final double? iconHeight;
  final VoidCallback? onClose;    
  final String? buttonText;             
  final VoidCallback? onButtonPressed;

  const CustomSuccessCompletedDialog({
    super.key,
    required this.title,
    required this.message,
    this.iconPath,
    this.iconWidth = 140,
    this.iconHeight = 60,
    this.onClose,
    this.buttonText,
    this.onButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(32.r),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.c8C8C8C, 
        borderRadius: BorderRadius.circular(16.r),
        
        ),
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              (iconPath != null
                  ? Image.asset(
                      iconPath!,
                      width: iconWidth?.w,
                      height: iconHeight?.h,
                    )
                  : Assets.icons.notificationIcon.image(
                      width: iconWidth?.w,
                      height: iconHeight?.h,
                    )),

              UIHelper.verticalSpace(16.h),
              Text(
                title,
                style: TextFontStyle.textStyle18cF9FAFBInter700,
           
                textAlign: TextAlign.center,
              ),
              UIHelper.verticalSpace(8.h),
              Text(
                message,
                style: TextFontStyle.textStyle14c979CA8Inter400,
                textAlign: TextAlign.center,
              ),
               UIHelper.verticalSpace(24.h),
               CustomButton(onTap: (){}, btnName: buttonText ?? "Continue")
            ],
          ),
        ),
      ),
    );
  }
  static void show(
    BuildContext context, {
    required String title,
    required String message,
    String? iconPath,
    String? buttonText,
    VoidCallback? onButtonPressed,
    VoidCallback? onClose,
  }) {
    showDialog(
      context: context,
      builder: (context) => CustomSuccessCompletedDialog(
        title: title,
        message: message,
        iconPath: iconPath,
        buttonText: buttonText,
        onButtonPressed: onButtonPressed,
        onClose: onClose,
      ),
    );
  }
}