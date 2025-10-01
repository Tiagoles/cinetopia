import 'package:result_dart/result_dart.dart';
import 'package:treinamento_flutter/app/data/repositories/movies/movies_local_repository.dart';

import '../../data/repositories/movies/movies_repository.dart';
import '../entities/movies/movies.dart';

class SyncMovies {
  final MovieRepository _repository;
  final MoviesLocalRepository _localRepository;
  SyncMovies(this._repository, this._localRepository);

  AsyncResult<List<Movies>> call() async{
    var movies = await _repository.getAllMovies()
        .flatMap((list) => _localRepository.putAllMoviesLocal(list));

    return movies;
  }
}