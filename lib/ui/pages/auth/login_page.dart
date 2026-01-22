import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_task/ui/pages/auth/otp_page.dart';
import 'package:project_task/ui/widgets/custom_field.dart';
import 'package:project_task/ui/widgets/main_button.dart';
import 'package:project_task/ui/widgets/rounded_container.dart';
import 'package:project_task/utils/app_strings.dart';
import 'package:project_task/utils/responsive_extension.dart';
import 'dart:ui' as ui;

import '../../../bloc/login/login_bloc.dart';
import '../../../generated/assets.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginBloc(),
      child: LoginContent(),
    );
  }
}

class LoginContent extends StatelessWidget {
  const LoginContent({super.key});

  @override
  Widget build(BuildContext context) {
    final loginBloc = context.read<LoginBloc>();
    return Scaffold(
      appBar: AppBar(),
      body: BlocListener<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state is LoginLoaded) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => OtpPage(loginBloc.phoneController.text),
              ),
            );
          } else if (state is LoginError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(AppStrings.somethingWentWrong.tr()),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            children: [
              Text(
                AppStrings.login.tr(),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(AppStrings.enterPhone.tr()),
              const SizedBox(height: 20),
              Form(
                key: loginBloc.formKey,
                child: Column(
                  children: [
                    Directionality(
                      textDirection: ui.TextDirection.ltr,
                      child: Row(
                        children: [
                          RoundedContainer(height: 60.h,child: Row(children: [Image.asset(Assets.imagesSaudi),Text("+966")],)),
                          SizedBox(width: 5.w,),
                          Expanded(
                            child: CustomTextField(
                              hintText: AppStrings.enterPhone.tr(),
                              controller: loginBloc.phoneController,
                              textInputType: TextInputType.phone,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppStrings.pleaseEnterPhone.tr();
                                }
                                if (value.length < 9) {
                                  return AppStrings.phoneMinLength.tr();
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 100),
                    BlocBuilder<LoginBloc, LoginState>(
                      builder: (context, state) {
                        if (state is LoginLoading) {
                          return const CircularProgressIndicator();
                        }
                        return MainButton(
                          buttonTitle: AppStrings.login.tr(),
                          onPressed: () {
                            if (loginBloc.formKey.currentState!.validate()) {
                              print("phone ${loginBloc.phoneController.text}");
                              context.read<LoginBloc>().add(
                                LoginButtonPressed(
                                  phoneNumber: loginBloc.phoneController.text,
                                  fcmToken: '1234567891',
                                ),
                              );
                            }
                          },
                          height: 50,
                          width: 320,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
