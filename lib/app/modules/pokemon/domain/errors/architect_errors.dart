import 'package:treinamento_flutter/app/modules/pokemon/domain/errors/pokemon_error.dart';

class PokemonDatasourceError extends PokemonError{
  PokemonDatasourceError(String? message) : super(message ?? 'Ocorreu um erro ao se conectar com nossa base de dados. Tente Novamente mais tarde.');
}

class PokemonRepositoryError extends PokemonError{
  PokemonRepositoryError(String? message) : super(message ?? 'Ocorreu um erro ao acesar os dados do Pokemon. Tente Novamente mais tarde.');
}

class PokemonUsecaseError extends PokemonError{
  PokemonUsecaseError(String? message) : super(message ?? 'Ocorreu um erro ao processar os dados do Pokemon. Tente Novamente mais tarde.');
}