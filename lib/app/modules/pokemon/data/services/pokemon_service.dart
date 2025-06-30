import 'package:treinamento_flutter/app/modules/core/external/http/dio_client.dart';
import 'package:treinamento_flutter/app/modules/pokemon/data/models/pokeapi_list_result/pokeapi_list_result_model.dart';
import 'package:treinamento_flutter/app/modules/pokemon/data/models/pokemon_pokeapi/pokemon_pokeapi_model.dart';
import 'package:treinamento_flutter/app/modules/pokemon/domain/errors/pokemons_exception_handler.dart';

abstract class PokemonService {
  Future<PokeapiListResultModel> getReferenceList({required int limit, required int offset});
  Future<PokemonPokeapiModel> getByUrl(String url);
  Future<int> getQtdPokemons();
}

class PokemonServiceImpl implements PokemonService {

  final DioClient dioClient;
  final PokemonExceptionHandler exceptionHandler = PokemonExceptionHandler();

  PokemonServiceImpl(this.dioClient);

  @override
  Future<PokeapiListResultModel> getReferenceList({required int limit, required int offset}) async {
    final response = await dioClient.dio.get('/pokemon',
      queryParameters: {
        'limit': limit,
        'offset': offset
      }
    );
    if(response.statusCode == 200 && response.data != null){
      return PokeapiListResultModel.fromJson(response.data);
    }

    throw exceptionHandler.handle(response.statusCode, response);

  }

  @override
  Future<PokemonPokeapiModel> getByUrl(String url) async {

    final response = await dioClient.dio.get(url);
    if(response.statusCode == 200 && response.data != null){
      return PokemonPokeapiModel.fromJson(response.data);
    }

    throw exceptionHandler.handle(response.statusCode, response);

  }

  @override
  Future<int> getQtdPokemons() async {

    final response = await dioClient.dio.get('/pokemon',
        queryParameters: {
          'limit': 10,
          'offset': 0
        }
    );

    if(response.statusCode == 200 && response.data != null){
      final models = PokeapiListResultModel.fromJson(response.data);
      return models.count;
    }

    throw exceptionHandler.handle(response.statusCode, response);

  }

}

