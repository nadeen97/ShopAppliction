part of 'signup_bloc.dart';

@immutable
sealed class SignupState {}

final class SignupInitial extends SignupState {}
final class SignupLoading extends SignupState {}
final class SignupLoaded extends SignupState {}
final class SignupError extends SignupState {
  final String error;
  SignupError(this.error);
}
final class CityLoading extends SignupState {}
final class CityLoaded extends SignupState {}
// final class CityChoosed extends SignupState {}
