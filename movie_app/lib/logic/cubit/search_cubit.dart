import 'package:bloc/bloc.dart';
import '../../data/repositories/movie_repository.dart';
import 'search_state.dart';
import '../../data/models/movie_model.dart';

class SearchCubit extends Cubit<SearchState> {
  final MovieRepository repo;
  SearchCubit(this.repo) : super(SearchInitial());

  String _query = '';
  int _page = 1;
 List<Movie> _movies = [];
  bool _loadingMore = false;

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      emit(SearchInitial());
      return;
    }
    emit(SearchLoading());
    try {
      _query = query;
      _page = 1;
      final res = await repo.searchMovies(query, page: _page);
      _movies = res;
      if (_movies.isEmpty) emit(SearchEmpty());
      else emit(SearchLoaded(movies: _movies, page: _page, hasReachedMax: false));
    } catch (e) {
      emit(SearchError(e.toString()));
    }
  }

  Future<void> loadMore() async {
    if (_loadingMore || _query.isEmpty) return;
    _loadingMore = true;
    _page += 1;
    try {
      final res = await repo.searchMovies(_query, page: _page);
      if (res.isEmpty) {
        emit(SearchLoaded(movies: _movies, page: _page - 1, hasReachedMax: true));
      } else {
        _movies.addAll(res);
        emit(SearchLoaded(movies: _movies, page: _page, hasReachedMax: false));
      }
    } catch (e) {
      emit(SearchError(e.toString()));
    } finally {
      _loadingMore = false;
    }
  }
}