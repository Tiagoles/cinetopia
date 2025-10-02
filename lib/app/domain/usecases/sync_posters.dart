import 'dart:io';

import 'package:result_dart/result_dart.dart';
import 'package:treinamento_flutter/app/data/repositories/movies/movies_local_repository.dart';
import 'package:treinamento_flutter/app/domain/entities/movies/poster_movie.dart';
import 'package:treinamento_flutter/app/utils/functions.dart';
import '../entities/movies/movie.dart';

class SyncPosters {

  final MoviesLocalRepository _repository;

  SyncPosters(this._repository);

  AsyncResult<List<PosterMovie>> call(List<Movie> movies) async {
    final posters = await Future.wait(movies.map((m) async {
      final path = await _dowloadPosters(m.poster ?? '');
      return PosterMovie(poster: path, movieId: m.id);
    }).toList());
    return _repository.putManyPosterMovie(posters);
  }

  Future<String> _dowloadPosters(String url) async {
    try{
      return (await downloadImageWithDio(url)).path;
    } on Exception catch(_){
      return url;
    }
  }

}
