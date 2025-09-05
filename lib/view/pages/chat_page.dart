import 'package:company/models/chat_message_model.dart';
import 'package:company/services/api_service.dart';
import 'package:company/utils/constants/app_color.dart';
import 'package:company/utils/constants/app_font_weight.dart';
import 'package:company/utils/constants/app_icon.dart';
import 'package:company/utils/constants/app_logics.dart';
import 'package:company/utils/constants/app_padding.dart';
import 'package:company/utils/constants/app_radius.dart';
import 'package:company/utils/constants/app_size.dart';
import 'package:company/utils/constants/app_text.dart';
import 'package:company/view/pages/widgets/chat/chat_appbar.dart';
import 'package:company/view/pages/widgets/chat/chat_loading_bubble.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final api = ApiService();
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;

  void _sendMessage() async {
    final messageText = _messageController.text.trim();
    if (messageText.isEmpty) return;

    // Add user message
    setState(() {
      _messages.add(
        ChatMessage(text: messageText, isUser: true, timestamp: DateTime.now()),
      );
      _isLoading = true;
    });
    _messageController.clear();
    AppLogics.scrollToBottom(_scrollController);

    try {
      final reply = await api.sendMessage(messageText);
      setState(() {
        _messages.add(
          ChatMessage(text: reply, isUser: false, timestamp: DateTime.now()),
        );
      });
    } catch (e) {
      setState(() {
        _messages.add(
          ChatMessage(
            text: '${AppText.errorOccured} : $e',
            isUser: false,
            timestamp: DateTime.now(),
          ),
        );
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
      AppLogics.scrollToBottom(_scrollController);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.chatBg,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(AppSize.s60),
        child: ChatAppbar(messages: _messages),
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? defaultState()
                : ListView.builder(
                    physics: BouncingScrollPhysics(),
                    controller: _scrollController,
                    padding: AppPadding.all16,
                    itemCount: _messages.length + (_isLoading ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (_isLoading && index == _messages.length) {
                        return ChatLoadingBubble();
                      }
                      return _buildMessageBubble(_messages[index]);
                    },
                  ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget defaultState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: AppSize.s80,
            height: AppSize.s80,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColor.gradient1, AppColor.gradient2],
              ),
              borderRadius: AppRadius.circ40,
            ),
            child: Icon(
              AppIcon.chatBubbleIcon,
              color: AppColor.white,
              size: AppSize.s40,
            ),
          ),
          AppSize.s20.verticalSpace,
          Text(
            AppText.talkToAI,
            style: TextStyle(
              fontSize: AppSize.s20,
              fontWeight: AppFontWeight.w600,
              color: AppColor.black87,
            ),
          ),
          AppSize.s8.verticalSpace,
          Text(
            AppText.askQuestion,
            style: TextStyle(fontSize: AppSize.s14, color: AppColor.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    return Padding(
      padding: AppPadding.b16,
      child: Row(
        mainAxisAlignment: message.isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isUser) ...[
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
          ],
          Flexible(
            child: Container(
              padding: AppPadding.all16,
              decoration: BoxDecoration(
                color: message.isUser ? AppColor.gradient1 : AppColor.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(message.isUser ? 20 : 4),
                  bottomRight: Radius.circular(message.isUser ? 4 : 20),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: TextStyle(
                      fontSize: AppSize.s16,
                      color: message.isUser ? AppColor.white : AppColor.black87,
                      height: AppSize.s1_4,
                    ),
                  ),
                  AppSize.s4.verticalSpace,
                  Text(
                    AppLogics.formatTime(message.timestamp),
                    style: TextStyle(
                      fontSize: AppSize.s11,
                      color: message.isUser ? AppColor.white0_7 : AppColor.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (message.isUser) ...[
            AppSize.s8.horizontalSpace,
            Container(
              width: AppSize.s32,
              height: AppSize.s32,
              decoration: BoxDecoration(
                color: AppColor.grey300,
                borderRadius: AppRadius.circ16,
              ),
              child: const Icon(
                AppIcon.person,
                color: AppColor.grey,
                size: AppSize.s20,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: AppPadding.all16,
      decoration: BoxDecoration(
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            color: AppColor.black0_5,
            spreadRadius: AppSize.s0,
            blurRadius: AppSize.s10,
            offset: const Offset(AppSize.s0, AppSize.menfi2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: AppPadding.all16,
                decoration: BoxDecoration(
                  color: AppColor.chatBg,
                  borderRadius: AppRadius.circ25,
                  border: Border.all(color: AppColor.grey0_2),
                ),
                child: TextField(
                  controller: _messageController,
                  maxLines: null,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: AppText.typeMessage,
                    hintStyle: TextStyle(color: AppColor.grey),
                    border: InputBorder.none,
                    contentPadding: AppPadding.v12,
                  ),
                  onSubmitted: (_) => _sendMessage(),
                ),
              ),
            ),
            AppSize.s12.horizontalSpace,
            Container(
              width: AppSize.s48,
              height: AppSize.s48,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColor.gradient1, AppColor.gradient2],
                ),
                borderRadius: AppRadius.circ25,
                boxShadow: [
                  BoxShadow(
                    color: AppColor.gradient1with0_3,
                    spreadRadius: AppSize.s0,
                    blurRadius: AppSize.s10,
                    offset: const Offset(AppSize.s0, AppSize.s2),
                  ),
                ],
              ),
              child: IconButton(
                onPressed: _isLoading ? null : _sendMessage,
                icon: Icon(
                  _isLoading ? AppIcon.kumSaati : AppIcon.sendIcon,
                  color: AppColor.white,
                  size: AppSize.s20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}
