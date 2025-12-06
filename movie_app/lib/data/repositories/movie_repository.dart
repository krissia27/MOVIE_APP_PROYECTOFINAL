import 'package:dio/dio.dart';
import '../models/movie_model.dart';
import '../models/movie_detail_model.dart';
import '../providers/api_provider.dart';

class MovieRepository {
  final ApiProvider api;

  MovieRepository(this.api);

  Future<List<Movie>> getPopular({int page = 1}) async {
    final res = await api.get('/movie/popular', params: {'page': page});
    final results = res.data['results'] as List<dynamic>;
    return results.map((e) => Movie.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<List<Movie>> getTrending({int page = 1, String mediaType = 'movie', String timeWindow = 'week'}) async {
    final res = await api.get('/trending/$mediaType/$timeWindow', params: {'page': page});
    final results = res.data['results'] as List<dynamic>;
    return results.map((e) => Movie.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<List<Movie>> searchMovies(String query, {int page = 1}) async {
    if (query.trim().isEmpty) return [];
    final res = await api.get('/search/movie', params: {'query': query, 'page': page});
    final results = res.data['results'] as List<dynamic>;
    return results.map((e) => Movie.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<MovieDetail> getMovieDetail(int id) async {
    final res = await api.get('/movie/$id');
    return MovieDetail.fromJson(res.data as Map<String, dynamic>);
  }
}