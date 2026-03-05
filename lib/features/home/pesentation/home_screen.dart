
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common_widgets/custom_appbar.dart';
import 'widgets/al_montoring_active.dart';
import 'widgets/all_update_poperties_widget.dart';
import 'widgets/poperty_update_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xff7FE8F6),
              Color(0xff1466D9),
              Color(0xff000000),
              Color(0xff000000),
              Color(0xff000000),
              Color(0xff000000),
              Color(0xff000000),
              Color(0xff000000),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    "My properties",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                      color: Color(0xffF9FAFB),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.facebook, size: 20),
                      SizedBox(width: 10.w),
                      Text(
                        "AI monitoring active ",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: Color(0xffF9FAFB),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: AlMontoringActive()),
                      SizedBox(width: 10.w),
                      Expanded(child: AlMontoringActive()),
                      SizedBox(width: 10.w),
                      Expanded(child: AlMontoringActive()),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    "AI Updates",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xffF9FAFB),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  AllUpdatePopertiesWidget(
                    buttomtext: "Approve changes",
                    arrowIcon: Icons.arrow_circle_right,
                  ),
                  SizedBox(height: 12.h),
                  AllUpdatePopertiesWidget(
                    buttomtext: "Approve changes",
                    arrowIcon: Icons.arrow_circle_right,
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    children: [
                      Text(
                        "Active Negotiations",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: Color(0xffF9FAFB),
                        ),
                      ),
                     const Spacer(),
                      InkWell(
                        onTap: () {},
                        child: Row(
                          children: [
                            Text(
                              "view all ",
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: Color(0xffD4AF37),
                              ),
                            ),
                           const Icon(
                              Icons.arrow_circle_right_sharp,
                              color: Color(0xffD4AF37),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  AllUpdatePopertiesWidget(
                    timetext: "2m ago",
                    ActiveNegotiationsName: "Redwood Investment",
                    offertext: "Offer: \$485,000",
                    showbuttomwidgets: true,
                  ),
                  SizedBox(height: 12.h),
                  AllUpdatePopertiesWidget(
                    timetext: "2m ago",
                    ActiveNegotiationsName: "Redwood Investment",
                    offertext: "Offer: \$485,000",
                    showbuttomwidgets: true,
                  ),

                  SizedBox(height: 24.h),
                  Text(
                    " Property Updates",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xffF9FAFB),
                    ),
                  ),
                  SizedBox(height: 16.h),

                  SizedBox(
                    height: 400.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      itemCount: 5,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, child) {
                        return Padding(
                          padding:  EdgeInsets.all(6.r),
                          child: const PropertyUpdateWidget(
                            imageUrl:
                                "https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=800",
                            locationText: "2847 Maple Grove Drive, CA 94612",
                            leftValue: "8",
                            leftLabel: "Total Offers",
                            rightValue: "3",
                            rightLabel: "Accepted",
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
