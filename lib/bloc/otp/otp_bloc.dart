import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:project_task/data/models/auth/login_response.dart';
import 'package:project_task/prefs/my_shared_prefs.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/api/auth_service.dart';
import '../../prefs/prefs_constant.dart';

part 'otp_event.dart';
part 'otp_state.dart';

class OtpBloc extends Bloc<OtpEvent, OtpState> {
  final AuthService _authService=AuthService();
  late LoginResponse loginResponse;
  final formKey = GlobalKey<FormState>();
  late int otpCode = 0;
  MySharedPrefs _prefs=MySharedPrefs();
  OtpBloc() : super(OtpInitial()) {
    on<OtpSubmitted>((e,emit){emit(OtpWritten());});
    on<OtpVerifyButtonPressed>(_onOtpVerifyButtonPressed);
  }

  Future<void> _onOtpVerifyButtonPressed(OtpVerifyButtonPressed event, Emitter<OtpState> emit) async {
    emit(OtpLoading());
    try{
      final response=await  _authService.verifyOtp(phoneNumber: event.phoneNumber, otp: event.otpCode);
      loginResponse=LoginResponse.fromJson(response);
        final String? _token=loginResponse.token;
        if (_token != null) {
          await _prefs.setStringVal(PrefsConstant.userToken, _token);
        }
      emit(OtpLoaded());
    }
    catch(e){
      emit(OtpError(e.toString()));
    }
  }
}
