import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';
import 'package:treinamento_flutter/app/modules/pokemon/data/services/pokemon_service.dart';
import 'package:treinamento_flutter/app/modules/pokemon/domain/errors/pokemon_error.dart';
import 'package:treinamento_flutter/app/modules/pokemon/domain/errors/pokemons_exception_handler.dart';
import 'package:treinamento_flutter/app/modules/pokemon/domain/models/pokemon.dart';
import 'package:treinamento_flutter/app/modules/pokemon/domain/models/pokemon_list.dart';

abstract class PokemonRepository {
  Future<Result<PokemonList, PokemonError>> getAllByFilter({int limit=9999, int offset=0});
  Future<Result<Pokemon, PokemonError>> getByUrl(String url);
  Future<Result<int, PokemonError>> getQtdPokemons();
}

class PokemonRepositoryImpl implements PokemonRepository {
  final PokemonService service;
  final PokemonExceptionHandler handler = PokemonExceptionHandler();

  PokemonRepositoryImpl({required this.service});

  @override
  Future<Result<PokemonList, PokemonError>> getAllByFilter({int limit = 9999, int offset = 0}) async {
    try{
      final resp = await service.getReferenceList(
          limit: limit,
          offset: offset
      );
      final references = resp.results;
      final (next, prev) = (resp.next, resp.previous);
      final pokemons = <Pokemon>[];
      for (final reference in references) {
        final result = await getByUrl(reference.url);
        if(result.isError()) return Failure(result.exceptionOrNull()!);
        pokemons.add(result.getOrThrow());
      }
      return Success(PokemonList(pokemons: pokemons, next: next, prev: prev));
    } on PokemonError catch(e){
      return Failure(e);
    } on DioException catch(e){
      return Failure(handler.dioHandle(e));
    }
  }

  @override
  Future<Result<Pokemon, PokemonError>> getByUrl(String url) async {
    try{
      final result = await service.getByUrl(url);
      return Success(Pokemon.fromPokeApiModel(result));
    } on PokemonError catch(e){
      return Failure(e);
    } on DioException catch(e){
      return Failure(handler.dioHandle(e));
    }

  }

  @override
  Future<Result<int, PokemonError>> getQtdPokemons() async {
    try{
      final result = await service.getQtdPokemons();
      return Success(result);
    } on PokemonError catch(e){
      return Failure(e);
    } on DioException catch(e){
      return Failure(handler.dioHandle(e));
    }
  }

}