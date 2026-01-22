import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_task/prefs/my_shared_prefs.dart';
import 'package:project_task/prefs/prefs_constant.dart';
import 'package:project_task/ui/pages/auth/login_page.dart';
import 'package:project_task/ui/widgets/main_button.dart';
import 'package:project_task/ui/widgets/option_button.dart';

import '../../../cubit/languge_cubit.dart';
import '../../../utils/app_strings.dart';
import '../../../utils/app_colors.dart';
class LanguagePage extends StatelessWidget {
   LanguagePage({super.key});
  final TextStyle textStyle=TextStyle(
    color: AppColors.blackColor,
    fontSize: 18,
    fontWeight: FontWeight.w500
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.symmetric(vertical: 80,horizontal: 40),
        child: BlocBuilder<LanguageCubit, int>(
          builder: (context, selectedIndex) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(AppStrings.chooseLangAr),
                const SizedBox(height:20 ,),
                Text(AppStrings.chooseLangEn),
                SizedBox(height: 50),
                OptionButton(
                  title: 'العربية',
                  isSelected: selectedIndex == 0,
                  onTap: () =>
                      context.read<LanguageCubit>().selectLanguage(0),
                ),
                 SizedBox(height: 12),
                OptionButton(
                  title: 'English',
                  isSelected: selectedIndex == 1,
                  onTap: () =>
                      context.read<LanguageCubit>().selectLanguage(1),
                ),
                SizedBox(height: 100,),
                MainButton(
                  buttonTitle: (AppStrings.continueText).tr(),
                  onPressed: () async {
                    MySharedPrefs prefs = MySharedPrefs();
                    String selectedLang = selectedIndex == 0 ? 'ar' : 'en';
                    
                    // Save language to SharedPreferences
                    await prefs.setStringVal(PrefsConstant.lang, selectedLang);
                    
                    // Change app locale
                    if (selectedIndex == 0) {
                      await context.setLocale(Locale('ar', 'SA'));
                    } else {
                      await context.setLocale(Locale('en', 'US'));
                    }
                    
                    // Navigate to LoginPage
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  },
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
