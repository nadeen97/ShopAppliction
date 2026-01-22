import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_task/bloc/signup/signup_bloc.dart';
import 'package:project_task/ui/pages/home/home_page.dart';
import 'package:project_task/ui/pages/settings/location_page.dart';
import 'package:project_task/utils/responsive_extension.dart';

import '../../../data/models/auth/city.dart';
import '../../../data/models/auth/new_user.dart';
import '../../../utils/app_strings.dart';
import '../../widgets/custom_field.dart';
import '../../widgets/main_button.dart';

class SignupPage extends StatelessWidget {
  final String phone;
  SignupPage(this.phone);
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SignupBloc(),
      child: SignupContent(phone),
    );
  }
}

class SignupContent extends StatelessWidget {
  SignupContent(this._phone, {super.key});
  SizedBox _sizedBox = SizedBox(height: 12.h);
  final String _phone;

  @override
  Widget build(BuildContext context) {
    final signupBloc = context.read<SignupBloc>();

    return Scaffold(
      appBar: AppBar(),
      body: BlocListener<SignupBloc, SignupState>(
        listenWhen: (previous, current) {
          // Only listen when state changes to SignupLoaded or SignupError
          return current is SignupLoaded || current is SignupError;
        },
        listener: (context, state) {
          print("SignupBloc state changed to: $state");
          if (state is SignupLoaded) {
            print("Navigating to LocationPage");
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => LocationPage()),
            );
          } else if (state is SignupError) {
            print("Signup error: ${state.error}");
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(AppStrings.signup.tr(), style: TextStyle()),
                Form(
                  key: signupBloc.formKey,
                  child: Column(
                    children: [
                      CustomTextField(
                        hintText: AppStrings.enterFullName.tr(),
                        label: AppStrings.fullName.tr(),
                        controller: signupBloc.nameController,
                      ),
                      _sizedBox,
                      CustomTextField(
                        hintText: AppStrings.enterEmail.tr(),
                        label: AppStrings.email.tr(),
                        controller: signupBloc.emailController,
                      ),
                      _sizedBox,

                      // CustomTextField(
                      //   hintText: AppStrings.enterCity.tr(),
                      //   label: AppStrings.city.tr(),
                      // ),
                      BlocBuilder<SignupBloc, SignupState>(
                        builder: (context, state) {
                          if (state is SignupLoading||state is CityLoading) {
                            return const CircularProgressIndicator();
                          }
                          return Column(
                            children: [
                     if(state is CityLoaded) DropdownButtonFormField<City>(
                                // value: signupBloc.selectedCity,
                                hint: const Text(
                                  'تحديد المدينة',
                                  style: TextStyle(color: Colors.grey),
                                ),
                                icon: const Icon(Icons.keyboard_arrow_down),
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16.sp),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16.sp),
                                    borderSide: const BorderSide(
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                                items:
                                    signupBloc.cities.map((city) {
                                      return DropdownMenuItem<City>(
                                        value: city,
                                        child: Text(city.name),
                                      );
                                    }).toList(),
                                onChanged: (value) {
                                  signupBloc.add(SignupCityChoosed(city: value!));
                                  // setState(() {
                                  //   selectedCity = value;
                                  // });
                                },
                              ),
                              SizedBox(height: 100),

                              MainButton(
                                buttonTitle: AppStrings.signup.tr(),
                                onPressed: () {
                                  if (signupBloc.formKey.currentState!
                                      .validate()) {
                                    signupBloc.add(
                                      SignupButtonPressed(
                                        newUser: NewUser(
                                          email:
                                              signupBloc.emailController.text,
                                          fullName:
                                              signupBloc.nameController.text,
                                          phoneNumber: _phone,
                                          city: signupBloc.selectedCity!=null?signupBloc.selectedCity!.id:0,
                                        ),
                                      ),
                                    );
                                  }
                                },
                                height: 50,
                                width: 320,
                              ),
                            ],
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
      ),
    );
  }
}
