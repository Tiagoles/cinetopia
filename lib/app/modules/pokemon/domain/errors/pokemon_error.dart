import 'package:treinamento_flutter/app/modules/core/domain/errors/base_error.dart';

abstract class PokemonError extends BaseError{
  PokemonError(super.message);
}