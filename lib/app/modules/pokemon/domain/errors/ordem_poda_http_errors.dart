import 'package:treinamento_flutter/app/modules/pokemon/domain/errors/pokemon_error.dart';

class PokemonBadRequestError extends PokemonError {
  PokemonBadRequestError(String? message) : super(message ?? 'A solicitação de listar pokemons está incorreta. Verifique os dados informados e tente novamente.');
}

class PokemonConflictError extends PokemonError {
  PokemonConflictError(String? message) : super(message ?? 'Conflito encontrado durante o listar pokemons. Isso pode indicar que a solicitação já foi processada.');
}

class PokemonForbiddenError extends PokemonError {
  PokemonForbiddenError(String? message) : super(message ?? 'Você não tem permissão para acessar este recurso. Verifique suas credenciais e tente novamente.');
}

class PokemonMethodNotAllowedError extends PokemonError {
  PokemonMethodNotAllowedError(String? message) : super(message ?? 'O método utilizado para fazer a solicitação de listar pokemons não é permitido.');
}

class PokemonNotAcceptableError extends PokemonError {
  PokemonNotAcceptableError(String? message) : super(message ?? 'O servidor não pode processar a solicitação do listar pokemons com os dados fornecidos.');
}

class PokemonNotFoundError extends PokemonError {
  PokemonNotFoundError(String? message) : super(message ?? 'O recurso solicitado para listar pokemons não foi encontrado. Verifique a URL ou tente novamente mais tarde.');
}

class PokemonPaymentRequiredError extends PokemonError {
  PokemonPaymentRequiredError(String? message) : super(message ?? 'É necessário efetuar um pagamento para acessar este recurso. Entre em contato com o suporte se precisar de ajuda.');
}

class PokemonProxyAuthenticationRequiredError extends PokemonError {
  PokemonProxyAuthenticationRequiredError(String? message) : super(message ?? 'É necessária a autenticação do proxy para continuar. Verifique suas configurações de rede.');
}

class PokemonRequestTimeoutError extends PokemonError {
  PokemonRequestTimeoutError(String? message) : super(message ?? 'A solicitação de listar pokemons demorou muito para ser processada. Verifique sua conexão e tente novamente.');
}

class PokemonUnauthorizedError extends PokemonError {
  PokemonUnauthorizedError(String? message) : super(message ?? 'Suas credenciais de listar pokemons são inválidas. Verifique seu usuário e senha e tente novamente.');
}

class PokemonInternalServerError extends PokemonError {
  PokemonInternalServerError(String? message) : super(message ?? 'Ocorreu um erro interno no servidor durante a tentativa de listar pokemons. Tente novamente mais tarde.');
}

class PokemonServiceUnavailableError extends PokemonError {
  PokemonServiceUnavailableError(String? message) : super(message ?? '"Ops! Não conseguimos estabelecer uma conexão com o servidor. Verifique sua conexão com a internet e tente novamente. Se o problema persistir, pode ser que o serviço esteja temporariamente indisponível.');
}