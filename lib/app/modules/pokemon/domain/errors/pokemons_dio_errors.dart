import 'package:treinamento_flutter/app/modules/pokemon/domain/errors/pokemon_error.dart';

class PokemonConnectionTimeoutError extends PokemonError{
  PokemonConnectionTimeoutError(String? message) : super(message ?? 'O tempo de conexão com o servidor esgotou. Verifique sua conexão com a internet e tente novamente.');
}
class PokemonSendTimeoutError extends PokemonError{
  PokemonSendTimeoutError(String? message) : super(message ?? 'O envio de dados para o servidor demorou mais do que o esperado. Por favor, tente novamente.');
}
class PokemonReceiveTimeoutError extends PokemonError{
  PokemonReceiveTimeoutError(String? message) : super(message ?? 'A resposta do servidor demorou muito para ser recebida. Tente novamente mais tarde.');
}
class PokemonBadCertificateError extends PokemonError{
  PokemonBadCertificateError(String? message) : super(message ?? 'Houve um problema com o certificado de segurança do servidor. Verifique as configurações de segurança ou tente acessar o serviço mais tarde.');
}
class PokemonBadResponseError extends PokemonError{
  PokemonBadResponseError(String? message) : super(message ?? 'Recebemos uma resposta inesperada do servidor. Por favor, tente novamente.');
}
class PokemonCancelError extends PokemonError{
  PokemonCancelError(String? message) : super(message ?? 'A requisição foi cancelada. Se isso não foi intencional, por favor, tente novamente.');
}
class PokemonConnectionError extends PokemonError{
  PokemonConnectionError(String? message) : super(message ?? 'Não foi possível estabelecer uma conexão com o servidor. Verifique sua conexão com a internet e tente novamente.');
}
class PokemonUnknownError extends PokemonError{
  PokemonUnknownError(String? message) : super(message ?? 'Ocorreu um erro inesperado. Por favor, tente novamente mais tarde ou entre em contato com o suporte técnico.');
}