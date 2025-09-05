import 'package:company/models/chat_message_model.dart';
import 'package:company/utils/constants/app_color.dart';
import 'package:company/utils/constants/app_font_weight.dart';
import 'package:company/utils/constants/app_icon.dart';
import 'package:company/utils/constants/app_padding.dart';
import 'package:company/utils/constants/app_radius.dart';
import 'package:company/utils/constants/app_size.dart';
import 'package:company/utils/constants/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatAppbar extends StatefulWidget {
  const ChatAppbar({super.key, required this.messages});
  final List<ChatMessage>? messages;
  @override
  State<ChatAppbar> createState() => _ChatAppbarState();
}

class _ChatAppbarState extends State<ChatAppbar> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: AppSize.s0,
      backgroundColor: AppColor.white,
      title: Row(
        children: [
          Container(
            width: AppSize.s40,
            height: AppSize.s40,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColor.gradient1, AppColor.gradient2],
              ),
              borderRadius: AppRadius.circ20,
            ),
            child: Icon(
              AppIcon.aiIcon,
              color: AppColor.white,
              size: AppSize.s24,
            ),
          ),
          AppSize.s15.horizontalSpace,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppText.aiAssistant,
                style: TextStyle(
                  fontSize: AppSize.s18,
                  fontWeight: AppFontWeight.bold,
                  color: AppColor.black87,
                ),
              ),
              Text(
                AppText.online,
                style: TextStyle(
                  fontSize: AppSize.s12,
                  color: AppColor.green,
                  fontWeight: AppFontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        Padding(
          padding: AppPadding.all10,
          child: IconButton(
            onPressed: () {
              setState(() {
                widget.messages?.clear();
              });
            },
            icon: Icon(
              size: AppSize.s25,
              AppIcon.refreshIcon,
              color: AppColor.gradient1,
            ),
          ),
        ),
      ],
    );
  }
}
