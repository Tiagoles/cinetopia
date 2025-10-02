import 'package:collection/collection.dart';
import 'package:result_dart/result_dart.dart';
import 'package:treinamento_flutter/app/data/models/movie/database/db_movie.dart';
import 'package:treinamento_flutter/app/data/models/movie/database/db_movie_filter.dart';
import 'package:treinamento_flutter/app/data/models/movie/database/db_poster_movie.dart';
import 'package:treinamento_flutter/app/data/services/movie/movie_local_service.dart';
import 'package:treinamento_flutter/app/domain/entities/movies/poster_movie.dart';

import '../../../domain/entities/movies/movie.dart';
import '../../models/objectbox/objectbox.g.dart';

class MoviesLocalRepository {
  final MovieLocalService _service;

  MoviesLocalRepository(this._service);

  AsyncResult<List<Movie>> getAllMoviesLocal(DbMovieFilter filter) async {
    return await _service
        .getAll(filter)
        .map(
          (model) => model.map((e) => Movie.fromMovieLocalModel(e)).toList(),
        );
  }

  AsyncResult<List<Movie>> putAllMoviesLocal(List<Movie> movies) async {
    return _service.putAndGetMany(movies.map((m) => DbMovie.fromMovie(m)).toList())
      .map((list) => list.map((e) => e.toEntity()).toList());
  }

  AsyncResult<Movie> putMovieAndPoster(Movie movie, PosterMovie poster) async {
      final dbMovie = DbMovie.fromMovie(movie);
      final dbPoster = DbPosterMovie.fromEntity(poster);
      return _service.putPosterMovie(dbPoster).flatMap((savedPoster) {
        dbMovie.posterMovie.target = savedPoster;
        return _service.put(dbMovie);
      }).map((e) => e.toEntity());
  }

  AsyncResult<List<PosterMovie>> putManyPosterMovie(List<PosterMovie> posters){
    return _service.putManyPosterMovie(posters.map((e) => DbPosterMovie.fromEntity(e)).toList())
      .map((list) => list.map((e) => e.toEntity()).toList());
  }

  AsyncResult<Unit> clear() async {
    return _service.clear();
  }

  AsyncResult<Stream<List<Movie>>> watch([DbMovieFilter? filter]) async {
    return _service
        .filterQuery(filter)
        .map(
          (q) => q
              .order(DbMovie_.id)
              .watch(triggerImmediately: true)
              .map((q) => q.find().map((list) => list.toEntity()).toList()),
        );
  }
  AsyncResult<Stream<String>> watchPoster() async {
    return (await _service.listenPosters()).flatMap(
        (queryBuilder) {
          final stream = queryBuilder.watch(triggerImmediately:  true)
              .asyncMap((q) async {
                final results = await q.findAsync();
                return results.isNotEmpty ? results.first.poster : "";
          });
          return Success(stream);
        }
    );
  }
}
