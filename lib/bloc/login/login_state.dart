part of 'login_bloc.dart';

@immutable
sealed class LoginState {}

final class LoginInitial extends LoginState {}
class LoginLoading extends LoginState{}
class LoginLoaded extends LoginState{}
class LoginError extends LoginState {
   final String error;
  LoginError(this.error);
}


