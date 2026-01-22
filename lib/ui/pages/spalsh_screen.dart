import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_task/cubit/languge_cubit.dart';
import 'package:project_task/ui/pages/auth/login_page.dart';
import 'package:project_task/ui/pages/home/home_page.dart';
import 'package:project_task/ui/pages/settings/language_page.dart';
import 'package:project_task/utils/app_colors.dart';
import 'package:project_task/utils/app_images.dart';
import 'package:project_task/utils/app_strings.dart';

import '../../prefs/my_shared_prefs.dart';
import '../../prefs/prefs_constant.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkLanguageAndNavigate();
  }

  _checkLanguageAndNavigate() async {
    MySharedPrefs prefs = MySharedPrefs();
    
    // First check if language is selected
    bool hasLanguage = await prefs.containKey(PrefsConstant.lang);
    
    Timer(Duration(seconds: 3), () {
      if (!hasLanguage) {
        // No language selected, navigate to LanguagePage
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => BlocProvider(
              create: (_) => LanguageCubit(),
              child: LanguagePage(),
            ),
          ),
        );
      } else {
        // Language is selected, check login status
        _checkLoginAndNavigate();
      }
    });
  }

  _checkLoginAndNavigate() async {
    MySharedPrefs prefs = MySharedPrefs();
    bool isLogged = await prefs.containKey(PrefsConstant.userToken);
    
    if (isLogged) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    }
  }

  Future<void> _goNext() async {
    await Future.delayed(const Duration(seconds: 2));
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) =>  LoginPage()),
    );
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.blackColor,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Opacity(
            opacity: 0.6,
            child: Image.asset(AppImages.splashImage),
            // child: Column(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Image.asset(AppImages.splashImage1),
            //     Image.asset(AppImages.splashImage2),
            //     Image.asset(AppImages.splashImage1),
            //     Image.asset(AppImages.splashImage2),
            //   ],
            // ),
          ),
          Text(AppStrings.appName,style: TextStyle(color: AppColors.whiteColor,fontFamily: "Cairo",fontSize: 56,fontWeight: FontWeight.bold),)


        ]
      ),
    );
  }
}
