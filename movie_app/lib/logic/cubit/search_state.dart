import 'package:equatable/equatable.dart';
import '../../data/models/movie_model.dart';

abstract class SearchState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SearchInitial extends SearchState {}
class SearchLoading extends SearchState {}
class SearchLoaded extends SearchState {
  final List<Movie> movies;
  final int page;
  final bool hasReachedMax;
  SearchLoaded({required this.movies, required this.page, required this.hasReachedMax});
  @override
  List<Object?> get props => [movies, page, hasReachedMax];
}
class SearchEmpty extends SearchState {}
class SearchError extends SearchState {
  final String message;
  SearchError(this.message);
  @override
  List<Object?> get props => [message];
}