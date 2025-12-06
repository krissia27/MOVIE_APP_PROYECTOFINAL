import 'package:equatable/equatable.dart';
import '../../data/models/movie_model.dart';

abstract class MovieListState extends Equatable {
  @override
  List<Object?> get props => [];
}

class MovieListInitial extends MovieListState {}
class MovieListLoading extends MovieListState {}
class MovieListLoaded extends MovieListState {
  final List<Movie> movies;
  final int page;
  final bool hasReachedMax;
  MovieListLoaded({required this.movies, required this.page, required this.hasReachedMax});
  @override
  List<Object?> get props => [movies, page, hasReachedMax];
}
class MovieListEmpty extends MovieListState {}
class MovieListError extends MovieListState {
  final String message;
  MovieListError(this.message);
  @override
  List<Object?> get props => [message];
}