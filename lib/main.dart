import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_task/cubit/languge_cubit.dart';
import 'package:project_task/prefs/my_shared_prefs.dart';
import 'package:project_task/prefs/prefs_constant.dart';
import 'package:project_task/ui/pages/spalsh_screen.dart';
import 'package:project_task/utils/size_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  MySharedPrefs prefs = MySharedPrefs();
  
  bool containLang = await prefs.containKey(PrefsConstant.lang);
  
  Locale startLocal;
  if (containLang) {
    String lang = await prefs.getStringVal(PrefsConstant.lang);
    if (lang == 'ar') {
      startLocal = const Locale('ar', 'SA');
    } else {
      startLocal = const Locale('en', 'US');
    }
  } else {
    // Default to Arabic if no language is selected yet
    startLocal = const Locale('ar', 'SA');
  }

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp])
      .then((_) {
    runApp(
      EasyLocalization(
        supportedLocales: const [
          Locale('ar', 'SA'),
          Locale('en', 'US'),
        ], 
        startLocale: startLocal, 
        path: 'assets/lang', 
        child: const MyApp()
      )
    );
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return MaterialApp(
      title: 'Flutter Demo',
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      builder: (context, child) {
        return Directionality(
          textDirection: context.locale.languageCode == 'ar' 
              ? ui.TextDirection.rtl
              : ui.TextDirection.ltr,
          child: child!,
        );
      },
      theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        fontFamily: "Cairo"
      ),
      home: BlocProvider(
        create: (_) => LanguageCubit(),
        child: SplashScreen(),
      ),
    );
  }
}

