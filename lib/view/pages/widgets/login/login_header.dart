import 'package:company/utils/constants/app_color.dart';
import 'package:company/utils/constants/app_icon.dart';
import 'package:company/utils/constants/app_radius.dart';
import 'package:company/utils/constants/app_size.dart';
import 'package:flutter/material.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSize.s120,
      height: AppSize.s120,
      decoration: BoxDecoration(
        color: AppColor.whiteWithOpacity,
        borderRadius: AppRadius.circ60,
        boxShadow: [
          BoxShadow(
            color: AppColor.black0_1,
            spreadRadius: AppSize.s5,
            blurRadius: AppSize.s15,
            offset: const Offset(AppSize.s0, AppSize.s5),
          ),
        ],
      ),
      child: const Icon(
        AppIcon.personIcon,
        size: AppSize.s60,
        color: AppColor.white,
      ),
    );
  }
}
