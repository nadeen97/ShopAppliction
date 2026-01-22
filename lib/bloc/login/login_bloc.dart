import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../data/api/auth_service.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthService _authService = AuthService();
  final formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();
  
  LoginBloc() : super(LoginInitial()) {
    on<LoginButtonPressed>(_onLoginPressed);
  }
  
  @override
  Future<void> close() {
    phoneController.dispose();
    return super.close();
  }
  
  Future<void> _onLoginPressed(
      LoginButtonPressed event,
      Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());
    try {
      print("event phone: ${event.phoneNumber}");
      await _authService.login(event.phoneNumber, event.fcmToken);
      emit(LoginLoaded());
    } catch (e) {
      emit(LoginError(e.toString()));
    }
  }
}
