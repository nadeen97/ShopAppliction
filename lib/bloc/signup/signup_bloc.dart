import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:project_task/data/models/auth/city.dart';
import 'package:project_task/data/models/auth/new_user.dart';

import '../../data/api/auth_service.dart';

part 'signup_event.dart';
part 'signup_state.dart';


class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final AuthService _authService = AuthService();
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
List<City>cities=[];
late City? selectedCity=City(id: 0, name: "all");
  SignupBloc() : super(SignupInitial()) {
    on<SignupButtonPressed>(_onSignupPressed);
    on<SignupPageOpend>(_onSignupPageOpened);
    on<SignupCityChoosed>(_onSignupCityChoosed);
    add(SignupPageOpend());

  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    return super.close();
  }

  Future<void> _onSignupPressed(
      SignupButtonPressed event,
      Emitter<SignupState> emit,
      ) async {
    emit(SignupLoading());
    try {
      await _authService.signup(newUser: event.newUser);
      emit(SignupLoaded());
    } catch (e) {
      emit(SignupError(e.toString()));
    }
  }
  Future<void> _onSignupPageOpened(
      SignupPageOpend event,
      Emitter<SignupState> emit,
      ) async {
    emit(CityLoading());
    try {
      final response=await _authService.getCities();
      print("cities $response");
    cities=City.fromJsonList( response);
    print("citiessss $cities");
      emit(CityLoaded());
    } catch (e) {
      emit(SignupError(e.toString()));
    }
  }
  Future<void> _onSignupCityChoosed(
      SignupCityChoosed event,
      Emitter<SignupState> emit,
      ) async {
    selectedCity=event.city;
    // emit(CityChoosed());
  }

  }
