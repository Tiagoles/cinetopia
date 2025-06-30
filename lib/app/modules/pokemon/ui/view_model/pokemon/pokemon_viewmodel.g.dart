// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PokemonViewModel on PokemonViewModelBase, Store {
  late final _$stateAtom =
      Atom(name: 'PokemonViewModelBase.state', context: context);

  @override
  PagingState<int, Pokemon> get state {
    _$stateAtom.reportRead();
    return super.state;
  }

  @override
  set state(PagingState<int, Pokemon> value) {
    _$stateAtom.reportWrite(value, super.state, () {
      super.state = value;
    });
  }

  late final _$loadPokemonsAsyncAction =
      AsyncAction('PokemonViewModelBase.loadPokemons', context: context);

  @override
  Future<void> loadPokemons() {
    return _$loadPokemonsAsyncAction.run(() => super.loadPokemons());
  }

  late final _$syncLocalPokemonsAsyncAction =
      AsyncAction('PokemonViewModelBase.syncLocalPokemons', context: context);

  @override
  Future<void> syncLocalPokemons() {
    return _$syncLocalPokemonsAsyncAction.run(() => super.syncLocalPokemons());
  }

  late final _$syncRemotePokemonsAsyncAction =
      AsyncAction('PokemonViewModelBase.syncRemotePokemons', context: context);

  @override
  Future<void> syncRemotePokemons() {
    return _$syncRemotePokemonsAsyncAction
        .run(() => super.syncRemotePokemons());
  }

  late final _$fetchNextPageAsyncAction =
      AsyncAction('PokemonViewModelBase.fetchNextPage', context: context);

  @override
  Future<void> fetchNextPage() {
    return _$fetchNextPageAsyncAction.run(() => super.fetchNextPage());
  }

  @override
  String toString() {
    return '''
state: ${state}
    ''';
  }
}
