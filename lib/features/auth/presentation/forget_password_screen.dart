import 'package:flobott/common_widgets/custom_button.dart';
import 'package:flobott/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common_widgets/custom_form_field.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '/constants/text_font_style.dart';
import '/constants/validator.dart';
import '/helpers/ui_helpers.dart';
import 'package:get_storage/get_storage.dart';


class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final box = GetStorage();
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();


  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.c1466D9,
              AppColors.c000000,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UIHelper.verticalSpace(36.h),
                      Center(
                        child: Column(
                          children: [
                            Text(
                              "Reset Your Password",
                              style: TextFontStyle
                                  .textStyle20cF9FAFBMontserrat700,
                            ),
                            UIHelper.verticalSpace(8.h),
                            Text(
                              "Enter your email and we'll send you a link \nto reset your password",
                              style: TextFontStyle.textStyle14cDFE3E8Inter400,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                
                      UIHelper.verticalSpace(56.h),
                
                      Form(
                        key: _formkey,
                        child: Column(
                          children: [
                            CustomFormField(
                              validator: emailValidator,
                              controller: _emailController,
                              hintText: "Email Address",
                              prefixIcon: const Icon(Icons.email_outlined,
                                  color: Colors.white70),
                              textInputAction: TextInputAction.next,
                              fillColor:
                                  AppColors.cFFFFFF.withValues(alpha: 0.1),
                            ),
                         
                          
                            UIHelper.verticalSpace(32.h),
                            CustomButton(
                              onTap: () {
                                if (_formkey.currentState!.validate()) {
                                  NavigationService.navigateTo(Routes.otpScreen);
                                }
                              },
                              btnName: "Send OTP",
                            ),
                          ],
                        ),
                      ),
                
                    
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
