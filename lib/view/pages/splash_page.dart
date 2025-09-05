import 'package:company/services/app_token.dart';
import 'package:company/view/pages/chat_page.dart';
import 'package:company/view/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    checkPrefs();
  }

  void checkPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(AppToken.authToken);
    await Future.delayed(Duration(seconds: 5));
    if (!mounted) return;

    if (token != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ChatPage()), //token varsa chat -a 
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),// yoxsa token alsin
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.blueAccent,
        child: Center(
          child: Image.network(
            'https://cdn-icons-png.flaticon.com/512/17076/17076709.png',
            scale: 2,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
