import 'package:result_dart/result_dart.dart';
import 'package:treinamento_flutter/app/data/models/movie/database/db_movie.dart';
import 'package:treinamento_flutter/app/data/models/movie/database/db_movie_filter.dart';
import 'package:treinamento_flutter/app/data/models/movie/database/db_poster_movie.dart';
import 'package:treinamento_flutter/app/data/models/objectbox/objectbox.g.dart';
import 'package:treinamento_flutter/app/data/services/database_service.dart';

import '../../exceptions/core_exceptions.dart';

class MovieLocalService {
  final DatabaseService _databaseService;

  MovieLocalService({required DatabaseService databaseService})
    : _databaseService = databaseService;

  AsyncResult<List<DbMovie>> getAll(DbMovieFilter filter) async {
    return filterQuery(
      filter,
    ).map((query) => query.order(DbMovie_.id).build().findAsync());
  }

  AsyncResult<QueryBuilder<DbMovie>> filterQuery(DbMovieFilter? filter) async {
    var conditions = DbMovie_.title.notNull();

    if (filter == null) {
      return _databaseService.query(conditions);
    }

    if (filter.id != null) {
      conditions = DbMovie_.id.equals(filter.id!);
    }

    if (filter.title != null) {
      conditions = DbMovie_.title.contains(filter.title!, caseSensitive: false);
    }
    return _databaseService.query(conditions);
  }

  AsyncResult<Unit> clear() async {
    return _databaseService.reset<DbMovie>();
  }

  AsyncResult<List<DbMovie>> putAndGetMany(List<DbMovie> movies) async {
    return _databaseService.putAndGetMany<DbMovie>(movies);
  }

  AsyncResult<DbMovie> put(DbMovie movie) async {
    return _databaseService.put<DbMovie>(movie);
  }

  AsyncResult<DbMovie> findByImdbId(String imdbId) async {
    return _databaseService
        .query<DbMovie>(DbMovie_.imdbID.equals(imdbId))
        .map((q) => q.build().findFirstAsync())
        .flatMap((movie) async {
          final result = await movie;
          if (result == null) {
            return Failure(
              (LocalDatabaseException('ImbdbId ${imdbId} não encontrado')),
            );
          }
          return Success(result);
        });
  }

  AsyncResult<DbPosterMovie> putPosterMovie(DbPosterMovie poster) {
    return _databaseService.put<DbPosterMovie>(poster);
  }
}
