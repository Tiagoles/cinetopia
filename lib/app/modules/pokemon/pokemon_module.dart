import 'package:flutter_modular/flutter_modular.dart';
import 'package:treinamento_flutter/app/modules/core/core_module.dart';
import 'package:treinamento_flutter/app/modules/core/external/http/dio_client.dart';
import 'package:treinamento_flutter/app/modules/pokemon/data/repositories/pokemon_local_repository.dart';
import 'package:treinamento_flutter/app/modules/pokemon/data/repositories/pokemon_repository.dart';
import 'package:treinamento_flutter/app/modules/pokemon/data/services/pokemon_local_service.dart';
import 'package:treinamento_flutter/app/modules/pokemon/data/services/pokemon_service.dart';
import 'package:treinamento_flutter/app/modules/pokemon/ui/view_model/pokemon/pokemon_viewmodel.dart';

class PokemonModule extends Module {

  @override
  List<Module> get imports => [
    CoreModule()
  ];

  @override
  void exportedBinds(Injector i) {
    i.addSingleton(PokemonViewModel.new);
  }

  @override
  void binds(Injector i) {
    i.add<PokemonService>(() => PokemonServiceImpl(i.get<DioClient>(key: 'default_client')));
    i.add<PokemonLocalService>(PokemonLocalServiceImpl.new);
    i.add<PokemonRepository>(PokemonRepositoryImpl.new);
    i.add<PokemonLocalRepository>(PokemonLocalRepositoryImpl.new);
  }

}