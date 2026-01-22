part of 'otp_bloc.dart';

@immutable
sealed class OtpEvent {}

final class OtpVerifyButtonPressed extends OtpEvent {
  final String phoneNumber;
  final int otpCode;
  OtpVerifyButtonPressed({required this.otpCode,required this.phoneNumber});
}
final class OtpSubmitted extends OtpEvent{
  final int otpCode;
  OtpSubmitted(this.otpCode);
}
