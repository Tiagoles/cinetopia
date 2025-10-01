import 'package:treinamento_flutter/app/data/models/movie/database/db_movie.dart';
import 'package:treinamento_flutter/app/data/models/movie/api/movie_model.dart';

class Movies {
  final int id;
  final String? title;
  final String? year;
  final String imdbId;
  final String? type;
  final String? poster;

  Movies({
    required this.id,
    required this.title,
    required this.year,
    required this.imdbId,
    required this.type,
    this.poster
  });

  factory Movies.fromMovieModel(MovieModel model) {
    return Movies(
      id: model.id ?? 0,
      title: model.title,
      year: model.year ?? 'Ano Desconhecido',
      imdbId: model.imdbID,
      type: model.type,
      poster: model.poster,
    );
  }

  factory Movies.fromMovieLocalModel(DbMovie model) {
    return Movies(
      title: model.title!,
      year: model.year!,
      imdbId: model.imdbID,
      type: model.type!,
      id: model.id,
    );
  }
}
