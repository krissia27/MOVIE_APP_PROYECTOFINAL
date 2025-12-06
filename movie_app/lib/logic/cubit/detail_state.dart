import 'package:equatable/equatable.dart';
import '../../data/models/movie_detail_model.dart';

abstract class DetailState extends Equatable {
  @override
  List<Object?> get props => [];
}
class DetailInitial extends DetailState {}
class DetailLoading extends DetailState {}
class DetailLoaded extends DetailState {
  final MovieDetail movie;
  DetailLoaded(this.movie);
  @override
  List<Object?> get props => [movie];
}
class DetailError extends DetailState {
  final String message;
  DetailError(this.message);
  @override
  List<Object?> get props => [message];
}