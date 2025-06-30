import 'dart:async';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:mobx/mobx.dart';
import 'package:treinamento_flutter/app/modules/pokemon/data/models/database_models/pokemon_local_model.dart';
import 'package:treinamento_flutter/app/modules/pokemon/data/repositories/pokemon_local_repository.dart';
import 'package:treinamento_flutter/app/modules/pokemon/data/repositories/pokemon_repository.dart';
import 'package:treinamento_flutter/app/modules/pokemon/domain/models/pokemon.dart';

part 'pokemon_viewmodel.g.dart';

class PokemonViewModel = PokemonViewModelBase with _$PokemonViewModel;

abstract class PokemonViewModelBase with Store{

  final PokemonRepository repository;
  final PokemonLocalRepository localRepository;

  PokemonViewModelBase({
    required this.repository,
    required this.localRepository,
  });

  ObservableList<Pokemon> pokemons = ObservableList<Pokemon>.of([]);
  
  final int _limit = 10;

  final filterController = TextEditingController();

  @observable
  PagingState<int, Pokemon> state = PagingState<int, Pokemon>();

  @action
  Future<void> loadPokemons() async {
    state = state.copyWith(
        error: null,
        isLoading: true
    );
    if(await _verifyIfNeedsToResync()){
      return await syncRemotePokemons();
    }
    return await syncLocalPokemons();
  }

  Future<bool> _verifyIfNeedsToResync() async {
    var result = await repository.getQtdPokemons();
    final qtdRemotePokemons = result.getOrDefault(0);
    result = localRepository.getQtdPokemons();
    final qtdLocalPokemons = result.getOrDefault(0);
    return qtdRemotePokemons > qtdLocalPokemons;
  }

  @action
  Future<void> syncLocalPokemons() async {
    final result = await localRepository.getAll(null);
    result.fold(
            (pokemonList){
          pokemons = ObservableList.of(pokemonList);
          state = state.copyWith(
              error: null,
              isLoading: false
          );

        },
            (error){
          state = state.copyWith(
              error: error,
              isLoading: false
          );
        });
  }

  @action
  Future<void> syncRemotePokemons() async {
    final result = await repository.getAllByFilter();
    result.fold(
            (pokemonList){
          localRepository.saveAll(
              pokemonList.pokemons.map(
                      (e) => PokemonLocalModel.fromPokemon(e)
              ).toList());
          pokemons = ObservableList.of(pokemonList.pokemons);
          state = state.copyWith(
              error: null,
              isLoading: false
          );
        },
            (error){
          state = state.copyWith(
              error: error,
              isLoading: false
          );
        });
  }

  @action
  Future<void> fetchNextPage() async {
    if(pokemons.isEmpty) await loadPokemons();
    if(state.isLoading) return;
    state = state.copyWith(
        error: null,
        isLoading: true
    );
    final lastKey = state.keys?.last ?? 0;
    final newKey = (lastKey + _limit).clamp(
        0,
        pokemons.isNotEmpty ? pokemons.length - 1 : 0
    );
    final result = pokemons.sublist(lastKey, newKey);
    state = state.copyWith(
        pages: [...?state.pages, result],
        keys: [...?state.keys, newKey],
        hasNextPage: pokemons.length > newKey,
        isLoading: false
    );
  }

}