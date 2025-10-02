import 'package:flutter_modular/flutter_modular.dart';
import 'package:treinamento_flutter/app/data/repositories/movies/movies_local_repository.dart';
import 'package:treinamento_flutter/app/data/services/movie/movie_local_service.dart';
import 'package:treinamento_flutter/app/domain/useCases/sync_movies.dart';
import 'package:treinamento_flutter/app/ui/movies/viewmodels/movie_viewmodel.dart';

import '../../data/repositories/movies/movies_repository.dart';
import '../../data/services/core/clients/client_http.dart';
import '../../data/services/movie/movie_service.dart';
import '../../domain/usecases/sync_posters.dart';
import '../../ui/movies/widgets/movies_details.dart';
import 'core_module.dart';

class MovieModule extends Module {
  @override
  List<Module> get imports => [CoreModule()];

  @override
  void exportedBinds(Injector i) {
    i.addSingleton(MovieViewmodel.new);
  }

  @override
  void binds(Injector i) {
    i.add<MovieService>(() => MovieService(i.get<ClientHttp>()));
    i.add(MovieLocalService.new);
    i.add<MovieRepository>(MovieRepository.new);
    i.add(MoviesLocalRepository.new);
    i.add(SyncMovies.new);
    i.add(SyncPosters.new);
  }

  @override
  void routes(RouteManager r) {
    r.child(
      Modular.initialRoute,
      child: (context) {
        return MoviesDetails(movies: Modular.args.data);
      },
    );
  }
}
