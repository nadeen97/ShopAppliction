import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:project_task/ui/pages/home/home_page.dart';
import 'package:project_task/ui/pages/settings/location_page.dart';
import 'package:project_task/ui/widgets/main_button.dart';
import 'package:project_task/utils/app_colors.dart';
import 'package:project_task/utils/app_strings.dart';
import 'package:project_task/utils/responsive_extension.dart';

class ShareLocationPermissionPage extends StatelessWidget {
  const ShareLocationPermissionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                AppStrings.shareLocation.tr(),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.blackColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                AppStrings.shareLocationMessage.tr(),
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.grayColor,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 60),
              CircleAvatar(
                child: Icon(
                  Icons.location_on,
                  size: 50.sp,
                  color: AppColors.primaryColor,
                ),
                backgroundColor: AppColors.lightSecondary,
                radius: 50.w,
              ),
              const SizedBox(height: 40),
              // Allow button
              MainButton(
                buttonTitle: AppStrings.allowLocation.tr(),
                onPressed: () {
                  // Handle location permission request
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => LocationPage()),
                  );
                },
                width: 320.w,
                height: 50.h,
                buttonColor: AppColors.primaryColor,
              ),
              const SizedBox(height: 16),

              MainButton(
                buttonTitle: AppStrings.skip.tr(),
                onPressed: () {
                  // Handle location permission request
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage()),
                  );
                },
                width: 320.w,
                height: 50.h,
                buttonColor: AppColors.grayColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
