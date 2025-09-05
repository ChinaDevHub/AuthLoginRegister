import 'package:company/services/api_service.dart';
import 'package:company/utils/constants/app_color.dart';
import 'package:company/utils/constants/app_font_weight.dart';
import 'package:company/utils/constants/app_logics.dart';
import 'package:company/utils/constants/app_padding.dart';
import 'package:company/utils/constants/app_size.dart';
import 'package:company/utils/constants/app_text.dart';
import 'package:company/utils/helpers/go.dart';
import 'package:company/view/pages/chat_page.dart';
import 'package:company/view/pages/register_page.dart';
import 'package:company/view/pages/widgets/login/login_content.dart';
import 'package:company/view/pages/widgets/login/login_header.dart';
import 'package:company/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final api = ApiService();
  bool _isPasswordVisible = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void onPasswordVisibilityButton() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }

  bool isLoading = false;
  List<dynamic> users = [];

  void login(String email, String password) async {
    setState(() {
      isLoading = true;
    });
    Future.delayed(Duration(seconds: 7));
    try {
      final token = await api.login(email, password);
      if (!mounted) return;
      if (token != null) {
        Go.replace(context, ChatPage());
      } else {
        AppLogics.showSnackBar(
          Text(AppText.loginFailed),
          AppColor.red,
          context,
        );
      }
    } catch (e) {
      AppLogics.showSnackBar(
        Text('${AppText.loginFailed} $e!'),
        AppColor.red,
        context,
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColor.gradient1,
              AppColor.gradient2,
              AppColor.gradient3,
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: AppPadding.h32,
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    LoginHeader(),
                    AppSize.s40.verticalSpace,
                    const CustomText(
                      text: AppText.welcomeBack,
                      color: AppColor.white,
                      fontSize: AppSize.s40,
                    ),
                    AppSize.s8.verticalSpace,
                    const CustomText(
                      text: AppText.signAccount,
                      color: AppColor.white70,
                      fontSize: AppSize.s18,
                    ),
                    AppSize.s60.verticalSpace,
                    LoginContent(
                      isLoading: isLoading,
                      onPressed: () async {
                        if (formKey.currentState!.validate()) {
                          login(
                            _emailController.text.trim(),
                            _passwordController.text.trim(),
                          );
                        }
                      },
                      emailController: _emailController,
                      passwordController: _passwordController,
                      isPasswordVisible: _isPasswordVisible,
                      onPasswordVisibilityButton: onPasswordVisibilityButton,
                    ),
                    AppSize.s50.verticalSpace,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomText(
                          text: AppText.dontHaveAccount,
                          color: AppColor.black87,
                          fontSize: AppSize.s15,
                          fontWeight: AppFontWeight.w600,
                        ),
                        TextButton(
                          onPressed: () {
                            Go.to(context, RegisterPage());
                          },
                          child: CustomText(
                            text: AppText.registerNow,
                            color: AppColor.white,
                            fontSize: AppSize.s15,
                            fontWeight: AppFontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
