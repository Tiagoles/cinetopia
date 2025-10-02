import 'package:collection/collection.dart';
import 'package:result_dart/result_dart.dart';
import 'package:treinamento_flutter/app/data/repositories/movies/movies_local_repository.dart';
import 'package:treinamento_flutter/app/domain/usecases/sync_posters.dart';

import '../../data/repositories/movies/movies_repository.dart';
import '../entities/movies/movie.dart';

class SyncMovies {

  final SyncPosters _syncPosters;
  final MovieRepository _repository;
  final MoviesLocalRepository _localRepository;

  SyncMovies(this._repository, this._localRepository, this._syncPosters);

  AsyncResult<List<Movie>> call() async{
    return _repository.getAllMovies()
      .flatMap((movies) => _localRepository.putAllMoviesLocal(movies)
        .map((dbMovies) => dbMovies.mapIndexed((i, dbm) =>
          dbm.copyWith(poster: movies[i].poster)).toList()))
      .flatMap((movies) async => _syncPosters(movies).flatMap((posters) async {
        final relationedMovies = movies.mapIndexed((i,m) => _localRepository.putMovieAndPoster(m, posters[i]));
        return Success((await Future.wait(relationedMovies))
            .map((e) => e.getOrNull()).whereType<Movie>().toList());
    }));
  }
}