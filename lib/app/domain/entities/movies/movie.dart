import 'package:treinamento_flutter/app/data/models/movie/database/db_movie.dart';
import 'package:treinamento_flutter/app/data/models/movie/api/movie_model.dart';

class Movie {
  final int id;
  final String? title;
  final String? year;
  final String imdbId;
  final String? type;
  final String? poster;

  Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.imdbId,
    required this.type,
    this.poster
  });

  factory Movie.fromMovieModel(MovieModel model) {
    return Movie(
      id: model.id ?? 0,
      title: model.title,
      year: model.year ?? 'Ano Desconhecido',
      imdbId: model.imdbID,
      type: model.type,
      poster: model.poster,
    );
  }

  factory Movie.fromMovieLocalModel(DbMovie model) {
    return Movie(
      title: model.title!,
      year: model.year!,
      imdbId: model.imdbID,
      type: model.type!,
      id: model.id,
    );
  }

  Movie copyWith({
    int? id,
    String? title,
    String? year,
    String? imdbId,
    String? type,
    String? poster,
  }) {
    return Movie(
      id: id ?? this.id,
      title: title ?? this.title,
      year: year ?? this.year,
      imdbId: imdbId ?? this.imdbId,
      type: type ?? this.type,
      poster: poster ?? this.poster,
    );
  }

}
