part of 'signup_bloc.dart';

@immutable
sealed class SignupEvent {}

class SignupButtonPressed extends SignupEvent{
  final NewUser newUser;
  SignupButtonPressed({required this.newUser});
}
class SignupPageOpend extends SignupEvent{}
class SignupCityChoosed extends SignupEvent{
  final City city;
  SignupCityChoosed({required this.city});
}