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
import 'widget/social_login_button.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final box = GetStorage();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  bool _isPasswordVisible = false;
  @override
  void dispose() {
    _usernameController.dispose();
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
                  UIHelper.verticalSpace(72.h),
                  Center(
                    child: Column(
                      children: [
                        Text(
                          "Create Account",
                          style: TextFontStyle.textStyle20cF9FAFBMontserrat700,
                        ),
                        UIHelper.verticalSpace(8.h),
                        Text(
                          "Sign Up to your Account",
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
                          validator: nameValidator,
                          controller: _usernameController,
                          hintText: "Username",
                          prefixIcon:
                              const Icon(Icons.person, color: Colors.white70),
                          textInputAction: TextInputAction.next,
                          fillColor: AppColors.cFFFFFF.withValues(alpha: 0.1),
                        ),
                        UIHelper.verticalSpace(12.h),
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
                        UIHelper.verticalSpace(32.h),
                        CustomButton(
                          onTap: () {
                            if (_formkey.currentState!.validate()) {}
                          },
                          btnName: "Create Account",
                        ),
                      ],
                    ),
                  ),
                  UIHelper.verticalSpace(24.h),
                 
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text( 
                        "Already have an account?  ",
                        style: TextFontStyle.textStyle12c798090Inter400,
                      ),
                      GestureDetector(
                        onTap: () =>
                            NavigationService.navigateTo(Routes.loginScreen),
                        child: Text(
                          "Log In",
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
                      Text("or Log in with",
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
