import 'package:company/utils/constants/app_color.dart';
import 'package:company/utils/constants/app_icon.dart';
import 'package:company/utils/constants/app_padding.dart';
import 'package:company/utils/constants/app_radius.dart';
import 'package:company/utils/constants/app_size.dart';
import 'package:company/utils/constants/app_text.dart';
import 'package:company/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterContent extends StatefulWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final void Function() onPasswordVisibilityButton;
  bool isPasswordVisible;
  final Future<void> Function()? onPressed;
  final bool isLoading;
  RegisterContent({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.isPasswordVisible,
    required this.onPasswordVisibilityButton,
    required this.onPressed,
    required this.isLoading,
    required this.nameController,
  });

  @override
  State<RegisterContent> createState() => _RegisterContentState();
}

class _RegisterContentState extends State<RegisterContent> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPadding.h32,
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: AppRadius.circ20,
        boxShadow: [
          BoxShadow(
            color: AppColor.black0_2,
            spreadRadius: AppSize.s0,
            blurRadius: AppSize.s20,
            offset: const Offset(AppSize.s0, AppSize.s10),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(vertical: 50),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColor.grey50,
                borderRadius: AppRadius.circ15,
                border: Border.all(color: AppColor.grey200!),
              ),
              child: TextFormField(
                controller: widget.nameController,
                decoration: const InputDecoration(
                  prefixIcon: Icon(
                    AppIcon.personIcon,
                    color: AppColor.gradient1,
                  ),
                  hintText: AppText.name,
                  hintStyle: TextStyle(color: AppColor.grey),
                  border: InputBorder.none,
                  contentPadding: AppPadding.h20v20,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'name is required';
                  } else {
                    return null;
                  }
                },
              ),
            ),
            AppSize.s30.verticalSpace,
            Container(
              decoration: BoxDecoration(
                color: AppColor.grey50,
                borderRadius: AppRadius.circ15,
                border: Border.all(color: AppColor.grey200!),
              ),
              child: TextFormField(
                controller: widget.emailController,
                decoration: const InputDecoration(
                  prefixIcon: Icon(
                    AppIcon.emailIcon,
                    color: AppColor.gradient1,
                  ),
                  hintText: AppText.emailAddress,
                  hintStyle: TextStyle(color: AppColor.grey),
                  border: InputBorder.none,
                  contentPadding: AppPadding.h20v20,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'email area is required';
                  } else {
                    return null;
                  }
                },
              ),
            ),
            AppSize.s30.verticalSpace,
            DecoratedBox(
              decoration: BoxDecoration(
                color: AppColor.grey50,
                borderRadius: AppRadius.circ15,
                border: Border.all(color: AppColor.grey[200]!),
              ),
              child: TextFormField(
                controller: widget.passwordController,
                obscureText: !widget.isPasswordVisible,
                decoration: InputDecoration(
                  prefixIcon: const Icon(
                    AppIcon.lockIcon,
                    color: AppColor.gradient1,
                  ),
                  suffixIcon: IconButton(
                    onPressed: () async {
                      setState(() {
                        widget.isPasswordVisible = !widget.isPasswordVisible;
                      });
                    },
                    icon: Icon(
                      widget.isPasswordVisible
                          ? AppIcon.visibilityOffIcon
                          : AppIcon.visibilityIcon,
                      color: AppColor.grey,
                    ),
                  ),
                  hintText: AppText.password,
                  hintStyle: const TextStyle(color: AppColor.grey),
                  border: InputBorder.none,
                  contentPadding: AppPadding.h20v20,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty || value.length < 8) {
                    return 'password is required and can\'t be less than 8';
                  } else {
                    return null;
                  }
                },
                obscuringCharacter: '*',
              ),
            ),
            AppSize.s50.verticalSpace,
            Container(
              width: AppSize.infinity,
              height: AppSize.s55,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColor.gradient1, AppColor.gradient2],
                ),
                borderRadius: AppRadius.circ15,
                boxShadow: [
                  BoxShadow(
                    color: AppColor.gradient1with0_3,
                    spreadRadius: AppSize.s0,
                    blurRadius: AppSize.s10,
                    offset: const Offset(AppSize.s0, AppSize.s5),
                  ),
                ],
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.transparent,
                  shadowColor: AppColor.transparent,
                  shape: RoundedRectangleBorder(borderRadius: AppRadius.circ15),
                ),
                onPressed: widget.onPressed,
                child: widget.isLoading
                    ? CircularProgressIndicator()
                    : CustomText(
                        text: AppText.register,
                        color: AppColor.white,
                        fontSize: AppSize.s18,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
