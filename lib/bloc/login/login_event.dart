part of 'login_bloc.dart';

@immutable
sealed class LoginEvent {}

class LoginButtonPressed extends LoginEvent{
  final String phoneNumber;
  late String fcmToken;
  LoginButtonPressed({
    required this.phoneNumber,
     this.fcmToken="1234567891",
  });
}
