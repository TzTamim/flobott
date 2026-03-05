import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PropertyUpdateWidget extends StatelessWidget {
  final String imageUrl;

  final String? locationText;

  final IconData? updateIcon;
  final VoidCallback? onUpdatePressed;
  final String? updateText;
  final TextStyle? updateTextStyle;

  final String? leftValue;
  final String? leftLabel;

  final String? rightValue;
  final String? rightLabel;

  const PropertyUpdateWidget({
    super.key,
    required this.imageUrl,
    this.locationText,
    this.updateIcon,
    this.onUpdatePressed,
    this.updateText,
    this.updateTextStyle,
    this.leftValue,
    this.leftLabel,
    this.rightValue,
    this.rightLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 1.5,
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: const Color(0xffFFFFFF).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: Image.network(
              imageUrl,
              height: 150.h,
              width: 250.w,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(height: 8.h),

          /// Location
          Text(
            locationText ?? "2847 Maple Grove Drive, CA 94612",
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xffF9FAFB),
            ),
          ),

          SizedBox(height: 4.h),

          /// Update Row
          Row(
            children: [
              IconButton(
                onPressed: onUpdatePressed,
                icon: Icon(
                  updateIcon ?? Icons.currency_yuan_outlined,
                  color: const Color(0xff919EAB),
                ),
              ),
              Text(
                updateText ?? "Last updated: 2 hours ago",
                style:
                    updateTextStyle ??
                    const TextStyle(color: Color(0xff919EAB)),
              ),
            ],
          ),

          SizedBox(height: 16.h),

          /// Stats Section
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: const Color(0xff212B36)),
            ),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 9.h),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildBadge(
                          color: const Color(0xff1466D9),
                          text: leftValue ?? "8",
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          leftLabel ?? "Total Offers",
                          style: TextStyle(
                            fontSize: 10.sp,
                            color: const Color(0xffC4CDD5),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const VerticalDivider(thickness: 1, color: Color(0xff212B36)),

                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildBadge(
                          color: const Color(0xff229A16),
                          text: rightValue ?? "8",
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          rightLabel ?? "Accepted",
                          style: TextStyle(
                            fontSize: 10.sp,
                            color: const Color(0xffC4CDD5),
                          ),
                        ),
                      ],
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

  Widget _buildBadge({required Color color, required String text}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
