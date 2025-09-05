import 'package:flutter/material.dart';

class AppLogics {
  AppLogics._();
  static void showSnackBar(
    Widget content,
    Color bgColor,
    BuildContext context,
  ) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: content, backgroundColor: bgColor,));
  }

  static void onPasswordVisibilityButton(bool isPasswordVisible) {
    isPasswordVisible = !isPasswordVisible;
  }

  static void scrollToBottom(ScrollController scrollController) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  static String formatTime(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return "now";
    } else if (difference.inHours < 1) {
      return "${difference.inMinutes}m before";
    } else if (difference.inDays < 1) {
      return "${difference.inHours}h before";
    } else {
      return "${timestamp.day}/${timestamp.month}/${timestamp.year}";
    }
  }
}
