import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:result_dart/result_dart.dart';
import 'package:treinamento_flutter/app/data/repositories/pokemon/pokemon_local_repository.dart';
import 'package:treinamento_flutter/app/data/repositories/pokemon/pokemon_repository.dart';
import 'package:treinamento_flutter/app/domain/entities/pokemon/pokemon.dart';
import 'package:treinamento_flutter/app/domain/exceptions/pokemon_exception.dart';
import 'package:treinamento_flutter/app/utils/command.dart';

const _limit = 10;

class PokemonViewModel implements Disposable{

  final PokemonRepository _remoteRepository;
  final PokemonLocalRepository _localRepository;
  late final Command0<List<Pokemon>> syncCommand;

  final pokemons = ValueNotifier<List<Pokemon>>([]);

  PokemonViewModel(this._remoteRepository, this._localRepository){

    _localRepository.watch()
        .onSuccess((stream){
      stream.listen((data){
        pokemons.value = data;
      });
    });

    syncCommand = Command0(_sync);
    syncCommand.execute();

  }

  final filterController = TextEditingController();

  final state = ValueNotifier(PagingState<int, Pokemon>());

  AsyncResult<List<Pokemon>> _sync(){
    return _remoteRepository.getAllByFilter()
      .flatMap((list) => _localRepository.saveAll(list.pokemons));
  }

  AsyncResult<Unit> fetchNextPage() async {
    if(pokemons.value.isEmpty) return Failure(PokemonException('Nenhum Pokémon encontrado.'));
    if(state.value.isLoading) return Failure(PokemonException('Carregamento em andamento.'));
    state.value = state.value.copyWith(error: null,isLoading: true);
    final lastKey = state.value.keys?.last ?? 0;
    final newKey = (lastKey + _limit).clamp(
        0,
        pokemons.value.isNotEmpty ? pokemons.value.length - 1 : 0
    );
    final result = pokemons.value.sublist(lastKey, newKey);
    state.value = state.value.copyWith(
        pages: [...?state.value.pages, result],
        keys: [...?state.value.keys, newKey],
        hasNextPage: pokemons.value.length > newKey,
        isLoading: false
    );
    return Success(unit);
  }

  @override
  void dispose() {
  }

}