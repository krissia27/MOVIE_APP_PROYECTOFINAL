import 'package:equatable/equatable.dart';

class Movie extends Equatable {
  final int id;
  final String title;
  final String? posterPath;
  final double rating;
  final String? overview;
  final String? releaseDate;

  const Movie({
    required this.id,
    required this.title,
    this.posterPath,
    required this.rating,
    this.overview,
    this.releaseDate,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'],
      title: json['title'] ?? json['name'] ?? '',
      posterPath: json['poster_path'],
      rating: (json['vote_average'] ?? 0).toDouble(),
      overview: json['overview'],
      releaseDate: json['release_date'] ?? json['first_air_date'],
    );
  }

  @override
  List<Object?> get props => [id, title, posterPath, rating, overview, releaseDate];
}