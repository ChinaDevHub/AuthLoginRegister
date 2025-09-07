import 'package:company/provider/chat_provider.dart';
import 'package:company/view/pages/splash_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(428, 926),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MultiProvider(
          providers: [ChangeNotifierProvider(create: (_) => ChatController())],
          child: SplashPage(),
        ),
      ),
    );
  }
}
