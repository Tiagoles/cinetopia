import 'package:result_dart/result_dart.dart';
import 'package:treinamento_flutter/app/data/services/movie/movie_service.dart';

import '../../../domain/entities/movies/movies.dart';

class MovieRepository {
  final MovieService _service;

  MovieRepository(this._service);

  AsyncResult<List<Movies>> getAllMovies() async {
    return _service.getAll().map(
      (movies) => movies.map((movie) => Movies.fromMovieModel(movie)).toList(),
    );

  }
}
