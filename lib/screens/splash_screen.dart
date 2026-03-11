import 'package:flutter/material.dart';
import '../core/app_constants.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        print("Navigation triggered");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppLayout.horizontalPadding(context),
        ),
        child: Center(
          child: Image.network(
            'https://media3.giphy.com/media/v1.Y2lkPTc5MGI3NjExZXpuZ3k2MHQwdTlrYXdreXQxaXdqaXQwZWd4bHViMngyMXJidDFoeiZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9cw/wgxStvRRs3m0EnQxx4/giphy.gif',
          ),
        ),
      ),
    );
  }
}
