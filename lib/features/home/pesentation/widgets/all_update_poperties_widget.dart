import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllUpdatePopertiesWidget extends StatelessWidget {
  final String? title;
  final IconData? leftIcon;
  final String? buttomtext;
  final IconData? arrowIcon;
  final Color? arrowIconcolor;
  final String? ActiveNegotiationsName;
  final String? timetext;
  final bool showbuttomwidgets;
  final TextStyle? buttomtextstyle;
  final String? offertext;
  final TextStyle? offtertextstyle;
  final String? massage_count_text;
  final IconData? massage_icon;
  AllUpdatePopertiesWidget({
    super.key,
    this.title,
    this.leftIcon,
    this.buttomtext,
    this.arrowIcon,
    this.arrowIconcolor,
    this.ActiveNegotiationsName,
    this.timetext,
    this.showbuttomwidgets = false,
    this.buttomtextstyle,
    this.offertext,
    this.offtertextstyle,
    this.massage_count_text,
    this.massage_icon,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Color(0xffFFFFFF).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.r),
                  gradient: LinearGradient(
                    colors: [Color(0xff7FE8F6), Color(0xff1466D9)],
                  ),
                ),
                child: Icon(leftIcon ?? Icons.facebook),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (ActiveNegotiationsName != null)
                          Text(
                            ActiveNegotiationsName!,
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: Color(0xffF9FAFB),
                            ),
                          ),
                        Spacer(),
                        if (timetext != null)
                          Align(
                            alignment: Alignment.topRight,
                            child: Text(
                              timetext!,
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xffC4CDD5),
                              ),
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      title ??
                          "AI has filtered 12 offers on your Oakland property. 3 offers exceeded your threshold and are ready for review.",
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xffC4CDD5),
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        if (offertext != null)
                          Container(
                            padding: EdgeInsets.all(4.w),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4.r),
                              color: Color(0xff7FE8F6).withValues(alpha: 0.2),
                            ),

                            child: Text(
                              offertext!,
                              style:
                                  offtertextstyle ??
                                  TextStyle(
                                    color: Color(0xffF9FAFB),
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                            ),
                          ),
                        if (buttomtext != null)
                          Text(
                            buttomtext!,
                            style:
                                buttomtextstyle ??
                                TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12.sp,
                                  color: Color(0xffD4AF37),
                                ),
                          ),
                        if (arrowIcon != null)
                          Icon(
                            arrowIcon!,
                            color: arrowIconcolor ?? Color(0xffD4AF37),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (showbuttomwidgets)
          Positioned(
            bottom: -10.h,
            right: -3.w,
            child: Container(
              height: 45.h,
              width: 45.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xff7FE8F6), Color(0xff1466D9)],
                ),
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: -10.h,
                    right: -8.w,
                    child: IconButton(
                      onPressed: () {},
                      icon: Icon(massage_icon ?? Icons.notifications),
                    ),
                  ),

                  Positioned(
                    bottom: 12.h,
                    left: 10.w,
                    child: Text(
                      massage_count_text ?? "2",
                      style: TextStyle(
                        color: Color(0xffF9FAFB),
                        fontWeight: FontWeight.w400,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
