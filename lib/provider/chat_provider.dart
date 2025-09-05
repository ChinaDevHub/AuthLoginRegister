import 'package:flutter/material.dart';

class ChatController extends ChangeNotifier {
  String formatTime(DateTime timestamp) {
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

