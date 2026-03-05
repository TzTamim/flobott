import 'package:flobott/helpers/navigation_service.dart';

import '../../../helpers/all_routes.dart';
import '/../constants/text_font_style.dart';
import '/../gen/assets.gen.dart';
import '/../helpers/ui_helpers.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnbordingScreen extends StatefulWidget {
  const OnbordingScreen({super.key});

  @override
  State<OnbordingScreen> createState() => _OnbordingScreenState();
}

class _OnbordingScreenState extends State<OnbordingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _onboardingData = [
    {
      "title": "Smarter Real Estate\nPowered by AI",
      "desc":
          "Automated property analysis to help you buy smarter and sell faster.",
      "image": Assets.images.image1,
    },
    {
      "title": "Find Distressed\nProperties Instantly",
      "desc":
          "Search by zip code to locate foreclosure and high-potential buildings in any area.",
      "image": Assets.images.image2,
    },
    {
      "title": "One Platform for Buyers & Sellers",
      "desc":
          "Empowering both sides of the deal with AI-driven insights and real-time market data",
      "image": Assets.images.image3,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 600),
            child: Container(
              key: ValueKey<int>(_currentPage),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image:
                      AssetImage(_onboardingData[_currentPage]["image"].path),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Column(
            children: [
              UIHelper.verticalSpace(44.h),
             // if (_currentPage < _onboardingData.length - 1)
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding:  EdgeInsets.all(20.w),
                    child: TextButton(
                      onPressed: () {
                      NavigationService.navigateTo(Routes.loginScreen);
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: const Color(0xFFFFFFFF).withValues(alpha: 0.1),
                        shape: const StadiumBorder(),
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                      ),
                      child: Text(
                        "Skip",
                        style: TextFontStyle.textStyle16cFFFFFFMontserrat500,
                      ),
                    ),
                  ),
                ),
              const Spacer(),
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40.r),
                  topRight: Radius.circular(40.r),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 32.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFFFF).withValues(alpha: 0.05),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40.r),
                        topRight: Radius.circular(40.r),
                      ),
                      border: Border.all(
                        color: const Color(0xFF8C8C8C).withValues(alpha: 0.52),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          height: 200.h, 
                          child: PageView.builder(
                            controller: _pageController,
                            onPageChanged: (index) =>
                                setState(() => _currentPage = index),
                            itemCount: _onboardingData.length,
                            itemBuilder: (context, index) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _onboardingData[index]["title"]!,
                                    style: TextFontStyle
                                        .textStyle24cF9FAFBMontserrat600,
                                       
                                  ),
                                  UIHelper.verticalSpace(16.h),
                                  Text(
                                    _onboardingData[index]["desc"]!,
                                    style: TextFontStyle
                                        .textStyle16cDFE3E8Inter400,
                                  ),
                                ],
                              );
                            },
                          ),
                        ),

                        UIHelper.verticalSpace(48.h),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: List.generate(
                                _onboardingData.length,
                                (index) => AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  margin: EdgeInsets.only(right: 6.w),
                                  height: 8.h,
                                  width: _currentPage == index ? 35.w : 10.w,
                                  decoration: BoxDecoration(
                                    color: _currentPage == index
                                        ? const Color(0xFF7FE8F6)
                                        : const Color(0xFFC4CDD5)
                                            .withValues(alpha: 0.5),
                                    borderRadius: BorderRadius.circular(100.r),
                                  ),
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Text("Next",
                                    style: TextFontStyle
                                        .textStyle16cFFFFFFMontserrat500),
                                UIHelper.horizontalSpace(12.w),
                                GestureDetector(
                                  onTap: () {
                                    if (_currentPage <
                                        _onboardingData.length - 1) {
                                      _pageController.nextPage(
                                        duration:
                                            const Duration(milliseconds: 400),
                                        curve: Curves.easeInOut,
                                      );
                                    } else {
                                      NavigationService.navigateTo(Routes.loginScreen);
                                    }
                                  },
                                  child: Container(
                                    height: 48.h,
                                    width: 48.w,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF1466D9),
                                     // AppColors.c1466D9,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.arrow_forward_ios,
                                      color: Colors.white,
                                      size: 20.sp,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
