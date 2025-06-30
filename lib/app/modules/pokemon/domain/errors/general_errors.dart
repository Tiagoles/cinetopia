import 'package:treinamento_flutter/app/modules/pokemon/domain/errors/pokemon_error.dart';

class PokemonNotFoundError extends PokemonError{
  PokemonNotFoundError(String? message) : super(message ?? 'Não foi possível localizar a ordem de poda.');
}

class PokemonObjectboxError extends PokemonError{
  PokemonObjectboxError(String? message) : super(message ?? 'Não foi possível estabelecer conexão com nossa base de dados, tente novamente mais tarde.');
}

class PokemonValidationError extends PokemonError{
  PokemonValidationError(super.message);
}