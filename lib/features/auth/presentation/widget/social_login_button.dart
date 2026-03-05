import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../gen/colors.gen.dart';

Widget socialLoginButton({
  required String iconPath,
  required VoidCallback onPressed,
}) {
  return InkWell(
    onTap: onPressed,
    borderRadius: BorderRadius.circular(12.r),
    child: Container(
      height: 56.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cFFFFFF.withValues(alpha: 0.1), 
        borderRadius: BorderRadius.circular(12.r),
        
      ),
      child: Center(
        child: Image.asset(
          iconPath,
          height: 24.h,
          width: 24.w,
          fit: BoxFit.contain,
        
         
        ),
      ),
    ),
  );
}