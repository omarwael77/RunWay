import 'package:flutter/material.dart';
import 'package:runaway/features/Home/View/Home.dart';
import 'package:runaway/features/auth/screens/sgin.dart';
// تأكد إنك مستورد صفحة التسجيل صح

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();

    // تأخير لمدة ثانيتين ثم الانتقال للشاشة التالية
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) =>
         
        Sgin()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(
          "Media/Logo.png",
          width: 180,
        ),
      ),
    );
  }
}
