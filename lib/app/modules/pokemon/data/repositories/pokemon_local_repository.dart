import 'package:objectbox/objectbox.dart';
import 'package:result_dart/result_dart.dart';
import 'package:treinamento_flutter/app/modules/pokemon/data/models/database_models/pokemon_local_filter_model.dart';
import 'package:treinamento_flutter/app/modules/pokemon/data/models/database_models/pokemon_local_model.dart';
import 'package:treinamento_flutter/app/modules/pokemon/data/services/pokemon_local_service.dart';
import 'package:treinamento_flutter/app/modules/pokemon/domain/errors/general_errors.dart';
import 'package:treinamento_flutter/app/modules/pokemon/domain/errors/pokemon_error.dart';
import 'package:treinamento_flutter/app/modules/pokemon/domain/models/pokemon.dart';

abstract class PokemonLocalRepository{
  Future<Result<List<Pokemon>, PokemonError>> getAll(PokemonLocalFilterModel? filter);
  Future<Result<List<Pokemon>, PokemonError>> saveAll(List<PokemonLocalModel> list);
  Future<Result<Pokemon, PokemonError>> save(PokemonLocalModel model);
  Result<int, PokemonError> getQtdPokemons();
}

class PokemonLocalRepositoryImpl implements PokemonLocalRepository{

  late final PokemonLocalService _service;

  PokemonLocalRepositoryImpl(this._service);

  @override
  Future<Result<List<Pokemon>, PokemonError>> getAll(PokemonLocalFilterModel? filter) async {
    try{
      final result = await _service.getAll(filter);
      return Success(
          result.map(
    (e) => Pokemon.fromPokemonLocalModel(e)
          ).toList()
      );
    }on ObjectBoxException catch (e){
      return Failure(PokemonObjectboxError(e.message));
    }
  }

  @override
  Future<Result<Pokemon, PokemonError>> save(PokemonLocalModel model) async {
    try{
      return Success(Pokemon.fromPokemonLocalModel(await _service.save(model)));
    }on ObjectBoxException catch (e){
      return Failure(PokemonObjectboxError(e.message));
    }
  }

  @override
  Future<Result<List<Pokemon>, PokemonError>> saveAll(List<PokemonLocalModel> list) async {
    try{
      final result = await _service.saveAll(list);
      return Success(result.map(
        (e) => Pokemon.fromPokemonLocalModel(e)
          ).toList()
      );
    }on ObjectBoxException catch (e){
      return Failure(PokemonObjectboxError(e.message));
    }
  }

  @override
  Result<int, PokemonError> getQtdPokemons() {
    try{
      final result =  _service.getQtdPokemons();
      return Success(result);
    }on ObjectBoxException catch (e){
      return Failure(PokemonObjectboxError(e.message));
    }
  }

}