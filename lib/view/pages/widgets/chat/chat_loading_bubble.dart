import 'package:company/utils/constants/app_color.dart';
import 'package:company/utils/constants/app_icon.dart';
import 'package:company/utils/constants/app_padding.dart';
import 'package:company/utils/constants/app_radius.dart';
import 'package:company/utils/constants/app_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatLoadingBubble extends StatelessWidget {
  const ChatLoadingBubble({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.b16,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: AppSize.s32,
            height: AppSize.s32,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColor.gradient1, AppColor.gradient2],
              ),
              borderRadius: AppRadius.circ16,
            ),
            child: const Icon(
              AppIcon.aiIcon,
              color: AppColor.white,
              size: AppSize.s18,
            ),
          ),
          AppSize.s8.horizontalSpace,
          Container(
            padding: AppPadding.all16,
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomRight: Radius.circular(20),
                bottomLeft: Radius.circular(4),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColor.black0_5,
                  spreadRadius: AppSize.s0,
                  blurRadius: AppSize.s10,
                  offset: const Offset(AppSize.s0, AppSize.s2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: AppSize.s8,
                  height: AppSize.s8,
                  decoration: const BoxDecoration(
                    color: AppColor.gradient1,
                    shape: BoxShape.circle,
                  ),
                ),
                AppSize.s4.horizontalSpace,
                Container(
                  width: AppSize.s8,
                  height: AppSize.s8,
                  decoration: BoxDecoration(
                    color: AppColor.gradient1with0_6,
                    shape: BoxShape.circle,
                  ),
                ),
                AppSize.s4.horizontalSpace,
                Container(
                  width: AppSize.s8,
                  height: AppSize.s8,
                  decoration: BoxDecoration(
                    color: AppColor.gradient1with0_3,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
