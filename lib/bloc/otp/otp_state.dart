part of 'otp_bloc.dart';

@immutable
sealed class OtpState {}

final class OtpInitial extends OtpState {}
final class OtpWritten extends OtpState{}
final class OtpLoading extends OtpState{}
final class OtpLoaded extends OtpState{}
final class OtpError extends OtpState{
  final String error;
  OtpError(this.error);
}