import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:project_task/bloc/otp/otp_bloc.dart';
import 'package:project_task/ui/pages/auth/signup_page.dart';
import 'package:project_task/ui/pages/home/home_page.dart';
import 'package:project_task/ui/widgets/main_button.dart';
import 'package:project_task/utils/app_colors.dart';
import 'package:project_task/utils/app_strings.dart';
import 'package:project_task/utils/responsive_extension.dart';

class OtpPage extends StatelessWidget {
  final String phoneNumber;
  OtpPage(this.phoneNumber);
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OtpBloc(),
      child: OtpPageContent(this.phoneNumber),
    );
  }
}

class OtpPageContent extends StatelessWidget {
  OtpPageContent(this._phoneNumber);
  final String _phoneNumber;

  @override
  Widget build(BuildContext context) {
    final otpBloc=context.read<OtpBloc>();
    return Scaffold(
      appBar: AppBar(),
      body: BlocListener<OtpBloc, OtpState>(
        listener: (context, otpState) {
          if (otpState is OtpLoaded) {
            if (context.read<OtpBloc>().loginResponse.firstLogin) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => SignupPage(this._phoneNumber)),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomePage()),
              );
            }
          } else if (otpState is OtpError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(otpState.error),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Form(
          key: otpBloc.formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                AppStrings.login.tr(),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 10.h),
              Text(AppStrings.enterOtp.tr()),
              SizedBox(height:20.h ,),
              Text(_phoneNumber),
              SizedBox(height: 30.h,),
              OtpTextField(
                numberOfFields: 4,
                borderColor: AppColors.grayColor,
                borderRadius: BorderRadius.circular(25),
                fieldWidth: 70,
                showFieldAsBox: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onSubmit: (String verificationCode) {
                  otpBloc.otpCode = int.parse(verificationCode);
                  context.read<OtpBloc>().add(OtpSubmitted(otpBloc.otpCode));
                }, // end onSubmit
              ),
              SizedBox(height: 40.h,),
              BlocBuilder<OtpBloc, OtpState>(
                builder: (context, otpState) {
                  if (otpState is OtpLoading) {
                    return CircularProgressIndicator();
                  }
                  return MainButton(
                    buttonTitle: AppStrings.verify,
                    onPressed:
                        (otpState is OtpWritten)
                            ? () {
                              context.read<OtpBloc>().add(
                                OtpVerifyButtonPressed(
                                  otpCode: otpBloc.otpCode,
                                  phoneNumber: _phoneNumber,
                                ),
                              );
                            }
                            : null,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
