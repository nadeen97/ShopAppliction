part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}
final class HomeScreenOpend extends HomeEvent{}
final class SearchProviders extends HomeEvent {
  final String query;
  final int? sortBy;
  SearchProviders({required this.query, this.sortBy});
}
