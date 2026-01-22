part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}
final class HomeLoading extends HomeState{}
final class HomeLoaded extends HomeState{}
final class HomeError extends HomeState{
  final String error;
  HomeError(this.error);
}
final class SearchLoading extends HomeState{}
final class SearchLoaded extends HomeState{}
