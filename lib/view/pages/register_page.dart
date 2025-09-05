import 'package:company/services/api_service.dart';
import 'package:company/utils/constants/app_color.dart';
import 'package:company/utils/constants/app_font_weight.dart';
import 'package:company/utils/constants/app_padding.dart';
import 'package:company/utils/constants/app_size.dart';
import 'package:company/utils/constants/app_text.dart';
import 'package:company/utils/helpers/go.dart';
import 'package:company/view/pages/chat_page.dart';
import 'package:company/utils/constants/app_logics.dart';
import 'package:company/view/pages/widgets/login/login_header.dart';
import 'package:company/view/pages/widgets/register/register_content.dart';
import 'package:company/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<RegisterPage> {
  final api = ApiService();
  final bool _isPasswordVisible = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isLoading = false;

  void register(String name, String email, String password) async {
    setState(() {
      isLoading = true;
    });

    try {
      final success = await api.register(name, email, password);
      if (!mounted) return;
      if (success) {
        Go.replace(context, ChatPage());
      } else {
        AppLogics.showSnackBar(
          Text(AppText.registerFailed),
          AppColor.red,
          context,
        );
      }
    } catch (e) {
      AppLogics.showSnackBar(
        Text('${AppText.registerFailed} $e'),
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
                    CustomText(
                      text: AppText.signUpAccount,
                      color: AppColor.white70,
                      fontSize: AppSize.s18,
                    ),
                    AppSize.s60.verticalSpace,
                    //!
                    RegisterContent(
                      nameController: _nameController,
                      emailController: _emailController,
                      passwordController: _passwordController,
                      isPasswordVisible: _isPasswordVisible,
                      onPasswordVisibilityButton: () {
                        setState(() {
                          AppLogics.onPasswordVisibilityButton(
                            _isPasswordVisible,
                          );
                        });
                      },
                      isLoading: isLoading,
                      onPressed: () async {
                        if (formKey.currentState!.validate()) {
                          register(
                            _nameController.text.trim(),
                            _emailController.text.trim(),
                            _passwordController.text.trim(),
                          );
                        }
                      },
                    ),
                    AppSize.s30.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CustomText(
                          text: AppText.dontHaveAccount,
                          color: AppColor.black87,
                          fontSize: AppSize.s16,
                          fontWeight: AppFontWeight.w500,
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
