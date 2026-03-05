import 'package:flobott/common_widgets/custom_button.dart';
import 'package:flobott/gen/colors.gen.dart';
import 'package:flobott/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common_widgets/custom_form_field.dart';
import '../../../helpers/all_routes.dart';
import '/constants/text_font_style.dart';
import '/constants/validator.dart';
import '/helpers/ui_helpers.dart';
import 'package:get_storage/get_storage.dart';
import 'widget/social_login_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final box = GetStorage();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  bool _rememberMe = false;
  bool _isPasswordVisible = false;
  @override
  void dispose() {
    _emailController.dispose();
    _passController.dispose();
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
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  UIHelper.verticalSpace(36.h),
                  Center(
                    child: Column(
                      children: [
                        Text(
                          "Let’s Sign you in",
                          style: TextFontStyle.textStyle20cF9FAFBMontserrat700,
                        ),
                        UIHelper.verticalSpace(8.h),
                        Text(
                          "Welcome back, You’ve been missed!",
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
                          fillColor: AppColors.cFFFFFF.withValues(alpha: 0.1),
                        ),
                        UIHelper.verticalSpace(12.h),
                        CustomFormField(
                          validator: passwordValidator,
                          isObsecure: !_isPasswordVisible,
                          isPass: true,
                          controller: _passController,
                          hintText: "Password",
                          fillColor: AppColors.cFFFFFF.withValues(alpha: 0.1),
                          prefixIcon: const Icon(
                            Icons.lock_outline,
                            color: Colors.white70,
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isPasswordVisible
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: Colors.white70,
                            ),
                            onPressed: () {
                              setState(() {
                                _isPasswordVisible = !_isPasswordVisible;
                              });
                            },
                          ),
                          textInputAction: TextInputAction.done,
                        ),
                        UIHelper.verticalSpace(16.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() => _rememberMe = !_rememberMe);
                                  },
                                  child: Container(
                                    height: 12.h,
                                    width: 12.w,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppColors.cB6BBCF,
                                        width: 1.5.w,
                                      ),
                                      color: _rememberMe
                                          ? AppColors.cFFFFFF
                                          : Colors.transparent,
                                    ),
                                    child: _rememberMe
                                        ? Center(
                                            child: Icon(
                                              Icons.check,
                                              size: 10.sp,
                                              color: AppColors.c1466D9,
                                            ),
                                          )
                                        : null,
                                  ),
                                ),
                                UIHelper.horizontalSpace(8.w),
                                Text("Remember me",
                                    style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 13.sp)),
                              ],
                            ),
                            GestureDetector(
                                onTap: () {
                                  NavigationService.navigateTo(
                                      Routes.forgetPasswordScreen);
                                },
                                child: Text("Forgot Password?",
                                    style: TextFontStyle
                                        .textStyle12cD4AF37withValuesInter400)),
                          ],
                        ),
                        UIHelper.verticalSpace(32.h),
                        CustomButton(
                          onTap: () {
                            if (_formkey.currentState!.validate()) {
                              NavigationService.navigateTo(Routes.bottomNavBar);
                            }
                          },
                          btnName: "Login",
                        ),
                      ],
                    ),
                  ),
                  UIHelper.verticalSpace(24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account? ",
                        style: TextFontStyle.textStyle12c798090Inter400,
                      ),
                      GestureDetector(
                        onTap: () =>
                            NavigationService.navigateTo(Routes.signUpScreen),
                        child: Text(
                          "Sign Up",
                          style: TextFontStyle.textStyle12cD4AF37Inter400,
                        ),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(40.h),
                  Row(
                    children: [
                      const Expanded(
                          child: Divider(
                              color: AppColors.c454F5B, thickness: 1.5)),
                      UIHelper.horizontalSpace(20.w),
                      Text("or log in with",
                          style: TextFontStyle.textStyle12c919EABInter400),
                      UIHelper.horizontalSpace(20.w),
                      const Expanded(
                          child: Divider(
                              color: AppColors.c454F5B, thickness: 1.5)),
                    ],
                  ),
                  UIHelper.verticalSpace(24.h),
                  Row(
                    children: [
                      Expanded(
                          child: socialLoginButton(
                              iconPath: 'assets/icons/google.png',
                              onPressed: () {})),
                      UIHelper.horizontalSpace(16.w),
                      Expanded(
                          child: socialLoginButton(
                              iconPath: 'assets/icons/apple.png',
                              onPressed: () {})),
                    ],
                  ),
                  UIHelper.verticalSpace(40.h),
                  Center(
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: TextStyle(
                            color: AppColors.cDFE3E8,
                            fontSize: 12.sp,
                            height: 1.5),
                        children: const [
                          TextSpan(text: "By signing up you agree to our "),
                          TextSpan(
                              text: "Terms \nand Conditions",
                              style: TextStyle(color: AppColors.cD4AF37)),
                          TextSpan(text: " of use"),
                        ],
                      ),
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
