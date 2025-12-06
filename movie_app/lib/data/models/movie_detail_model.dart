import 'movie_model.dart';

class MovieDetail extends Movie {
  final List<String> genres;

  MovieDetail({
    required int id,
    required String title,
    String? posterPath,
    required double rating,
    String? overview,
    String? releaseDate,
    required this.genres,
  }) : super(
          id: id,
          title: title,
          posterPath: posterPath,
          rating: rating,
          overview: overview,
          releaseDate: releaseDate,
        );

  factory MovieDetail.fromJson(Map<String, dynamic> json) {
    final genres = (json['genres'] as List<dynamic>?)
            ?.map((g) => g['name'] as String)
            .toList() ??
        [];
    return MovieDetail(
      id: json['id'],
      title: json['title'] ?? json['name'] ?? '',
      posterPath: json['poster_path'],
      rating: (json['vote_average'] ?? 0).toDouble(),
      overview: json['overview'],
      releaseDate: json['release_date'] ?? json['first_air_date'],
      genres: genres,
    );
  }
}
