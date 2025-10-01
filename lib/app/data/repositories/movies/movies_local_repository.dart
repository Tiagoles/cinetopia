import 'package:collection/collection.dart';
import 'package:result_dart/result_dart.dart';
import 'package:treinamento_flutter/app/data/models/movie/database/db_movie.dart';
import 'package:treinamento_flutter/app/data/models/movie/database/db_movie_filter.dart';
import 'package:treinamento_flutter/app/data/models/movie/database/db_poster_movie.dart';
import 'package:treinamento_flutter/app/data/services/movie/movie_local_service.dart';

import '../../../domain/entities/movies/movies.dart';
import '../../models/objectbox/objectbox.g.dart';

class MoviesLocalRepository {
  final MovieLocalService _service;

  MoviesLocalRepository(this._service);

  AsyncResult<List<Movies>> getAllMoviesLocal(DbMovieFilter filter) async {
    return await _service
        .getAll(filter)
        .map(
          (model) => model.map((e) => Movies.fromMovieLocalModel(e)).toList(),
        );
  }

  AsyncResult<List<Movies>> putAllMoviesLocal(List<Movies> movies) async {
    final dbMovies =
        movies.map((movie) {
          final dbMovie = DbMovie.fromMovie(movie);
          final dbPoster = movie.poster != null ? DbPosterMovie(movie.poster!) : null;
          return {"movie": dbMovie, "poster": dbPoster};
        }).toList();
    final result = await Future.wait(
      dbMovies.map(
            (e) => putMovie(
              e["movie"] as DbMovie,
              e["poster"] as DbPosterMovie?,
            ).map((dbMovie) => dbMovie.toEntity()),
          ).toList(),
    );
    final exception =
        result.firstWhereOrNull((r) => r.isError())?.exceptionOrNull();
    if (exception != null) {
      return Failure(exception);
    }
    return Success(
      result.map((r) => r.getOrNull()).whereType<Movies>().toList(),
    );
  }

  AsyncResult<DbMovie> putMovie(DbMovie movie, DbPosterMovie? poster) async {
    return _service.put(movie).flatMap((dbMovie) {
      if (poster != null) {
        poster.dbMovie.target = dbMovie;
        return _service.putPosterMovie(poster).flatMap((dbPoster) {
          dbMovie.posterMovie.target = dbPoster;
          return _service.put(dbMovie);
        });
      }
      return Success(dbMovie);
    });
  }

  AsyncResult<Unit> clear() async {
    return _service.clear();
  }

  AsyncResult<Stream<List<Movies>>> watch([DbMovieFilter? filter]) async {
    return _service
        .filterQuery(filter)
        .map(
          (q) => q
              .order(DbMovie_.id)
              .watch(triggerImmediately: true)
              .map((q) => q.find().map((list) => list.toEntity()).toList()),
        );
  }
}
