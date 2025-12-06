import 'package:bloc/bloc.dart';
import '../../data/repositories/movie_repository.dart';
import 'detail_state.dart';

class DetailCubit extends Cubit<DetailState> {
  final MovieRepository repo;
  DetailCubit(this.repo) : super(DetailInitial());

  Future<void> fetchDetail(int id) async {
    emit(DetailLoading());
    try {
      final movie = await repo.getMovieDetail(id);
      emit(DetailLoaded(movie));
    } catch (e) {
      emit(DetailError(e.toString()));
    }
  }
}