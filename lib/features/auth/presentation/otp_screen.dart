import 'dart:async'; 
import 'package:flobott/common_widgets/custom_button.dart';
import 'package:flobott/gen/colors.gen.dart';
import 'package:flobott/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import '../../../helpers/all_routes.dart';
import '/constants/text_font_style.dart';
import '/helpers/ui_helpers.dart';
import 'package:get_storage/get_storage.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final box = GetStorage();

  int _secondsRemaining = 55;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }


  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_secondsRemaining > 0) {
          _secondsRemaining--;
        } else {
          _timer?.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); 
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final defaultPinTheme = PinTheme(
      width: 60.w,
      height: 60.w,
      textStyle: TextFontStyle.textStyle20cF9FAFBMontserrat700,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.cFFFFFF.withValues(alpha: 0.1),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration?.copyWith(
        border: Border.all(color: AppColors.c1466D9, width: 2),
      ),
    );

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.c1466D9,
              AppColors.c000000,
            ],
            stops: [0.0, 0.4],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIHelper.verticalSpace(72.h),
                  Center(
                    child: Column(
                      children: [
                        Text(
                          "Enter OTP",
                          style: TextFontStyle.textStyle20cF9FAFBMontserrat700,
                        ),
                        UIHelper.verticalSpace(8.h),
                        Text(
                          "Code has been send to svs***@outlook.com",
                          style: TextFontStyle.textStyle14cDFE3E8Inter400,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  UIHelper.verticalSpace(56.h),
                  Center(
                    child: Pinput(
                      length: 4,
                      defaultPinTheme: defaultPinTheme,
                      focusedPinTheme: focusedPinTheme,
                      separatorBuilder: (index) => SizedBox(width: 12.w),
                      onCompleted: (pin) => debugPrint(pin),
                    ),
                  ),

                  UIHelper.verticalSpace(32.h),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Code expire in ",
                        style: TextFontStyle.textStyle12cC4CDD5Inter400,
                        children: [
                          TextSpan(
                            text: "$_secondsRemaining", 
                            style: const TextStyle(color: AppColors.cD4AF37),
                          ),
                          const TextSpan(
                            text: " s", 
                           
                          ),
                        ],
                      ),
                    ),
                  ),

                  UIHelper.verticalSpace(32.h),
                  CustomButton(
                    onTap: () {
                      NavigationService.navigateTo( Routes.setNewPasswordScreen);
                    },
                    btnName: "Verify",
                  ),
                  UIHelper.verticalSpace(24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Didn’t receive code?  ",
                        style: TextFontStyle.textStyle12c798090Inter400,
                      ),
                      GestureDetector(
                        onTap: _secondsRemaining == 0 ? () {
                          setState(() {
                            _secondsRemaining = 55;
                            _startTimer();
                          });
                        } : null, 
                        child: Text(
                          "Resend Code",
                          style: TextFontStyle.textStyle12cD4AF37Inter400,
                        ),
                      ),
                    ],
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