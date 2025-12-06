import 'package:bloc/bloc.dart';
import '../../data/repositories/movie_repository.dart';
import '../cubit/movie._list_state.dart';
import '../../data/models/movie_model.dart';

class MovieListCubit extends Cubit<MovieListState> {
  final MovieRepository repository;
  final bool trending;
  MovieListCubit({required this.repository, this.trending = false}) : super(MovieListInitial());

  int _page = 1;
  bool _loadingMore = false;
  List<Movie> movies = [];

  Future<void> fetchFirst() async {
    emit(MovieListLoading());
    try {
      _page = 1;
      final result = trending ? await repository.getTrending(page: _page) : await repository.getPopular(page: _page);
      movies = result;
      if (movies.isEmpty) emit(MovieListEmpty());
      else emit(MovieListLoaded(movies: movies, page: _page, hasReachedMax: false));
    } catch (e) {
      emit(MovieListError(e.toString()));
    }
  }

  Future<void> fetchMore() async {
    if (_loadingMore) return;
    _loadingMore = true;
    _page += 1;
    try {
      final result = trending ? await repository.getTrending(page: _page) : await repository.getPopular(page: _page);
      if (result.isEmpty) {
        emit(MovieListLoaded(movies: movies, page: _page - 1, hasReachedMax: true));
      } else {
        movies.addAll(result);
        emit(MovieListLoaded(movies: movies, page: _page, hasReachedMax: false));
      }
    } catch (e) {
      emit(MovieListError(e.toString()));
    } finally {
      _loadingMore = false;
    }
  }

  Future<void> refresh() async {
    await fetchFirst();
  }
}