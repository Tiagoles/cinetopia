import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:result_dart/result_dart.dart';
import 'package:treinamento_flutter/app/data/repositories/movies/movies_repository.dart';
import 'package:treinamento_flutter/app/domain/useCases/sync_movies.dart';
import '../../../data/repositories/movies/movies_local_repository.dart';
import '../../../domain/entities/movies/movies.dart';
import '../../../utils/command.dart';

class MovieViewmodel extends ChangeNotifier {
  final MovieRepository _repository;
  final MoviesLocalRepository _localRepository;
  final movies = ValueNotifier<List<Movies>>([]);
  final SyncMovies _syncMovies;
  late final StreamSubscription? _subscription;
  late final Command0<List<Movies>> getCommand;

  // late final StreamSubscription? _subscription;

  MovieViewmodel(
    this._repository,
    this._syncMovies,
    this._localRepository
  ) {
    getCommand = Command0(_syncMovies.call);
    getCommand.execute();
    _localRepository.watch().onSuccess((stream) {
      _subscription = stream.listen((data) {
        movies.value = data;
      });
    });
  }
}
