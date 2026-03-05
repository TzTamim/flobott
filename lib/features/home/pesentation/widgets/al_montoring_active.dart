import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AlMontoringActive extends StatelessWidget {
  final String? count;
  final String? popertyname;
  final IconData? customIcon;

  AlMontoringActive({super.key, this.count, this.popertyname, this.customIcon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: Color(0xffFFFFFF).withValues(alpha: 0.1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(customIcon ?? Icons.home, size: 32.sp),
          SizedBox(height: 4.h),
          Text(
            count ?? "2",
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: Color(0xffF9FAFB),
            ),
          ),
          SizedBox(height: 4.h),

          Text(
            popertyname ?? "Properties",
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: Color(0xff919EAB),
            ),
          ),
        ],
      ),
    );
  }
}
