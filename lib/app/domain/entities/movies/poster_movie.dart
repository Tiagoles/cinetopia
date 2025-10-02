import 'package:treinamento_flutter/app/domain/entities/movies/movie.dart';

class PosterMovie{

  final int id;
  final String poster;
  final int movieId;

  const PosterMovie({
    this.id = 0,
    required this.poster,
    required this.movieId,
  });
}