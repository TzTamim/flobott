import 'package:flobott/common_widgets/custom_button.dart';
import 'package:flobott/common_widgets/completed_dialoge_widget.dart';
import 'package:flobott/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common_widgets/custom_form_field.dart';
import '/constants/text_font_style.dart';
import '/constants/validator.dart';
import '/helpers/ui_helpers.dart';
import 'package:get_storage/get_storage.dart';

class SetNewPasswordScreen extends StatefulWidget {
  const SetNewPasswordScreen({super.key});

  @override
  State<SetNewPasswordScreen> createState() => _SetNewPasswordScreenState();
}

class _SetNewPasswordScreenState extends State<SetNewPasswordScreen> {
  final box = GetStorage();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UIHelper.verticalSpace(72.h),
                      Center(
                        child: Column(
                          children: [
                            Text(
                              "Set New Password",
                              style:
                                  TextFontStyle.textStyle20cF9FAFBMontserrat700,
                            ),
                            UIHelper.verticalSpace(8.h),
                            Text(
                              "Enter your new password",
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
                              validator: passwordValidator,
                              isObsecure: !_isPasswordVisible,
                              isPass: true,
                              controller: _newPasswordController,
                              hintText: "New Password",
                              fillColor:
                                  AppColors.cFFFFFF.withValues(alpha: 0.1),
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
                            UIHelper.verticalSpace(12.h),
                            CustomFormField(
                              validator: passwordValidator,
                              isObsecure: !_isPasswordVisible,
                              isPass: true,
                              controller: _confirmPasswordController,
                              hintText: "Confirm Password",
                              fillColor:
                                  AppColors.cFFFFFF.withValues(alpha: 0.1),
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
                                if (_formkey.currentState!.validate()) {
                                  CustomSuccessCompletedDialog.show(context,
                                      title: "Completed",
                                      message:
                                          "Your password successfully created");
                                }
                              },
                              btnName: "Reset Password",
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
