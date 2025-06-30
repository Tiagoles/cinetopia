import 'package:treinamento_flutter/app/modules/core/domain/errors/dio_errors/dio_error_map.dart';
import 'package:treinamento_flutter/app/modules/core/domain/errors/http_exceptions/http_error_map.dart';
import 'package:treinamento_flutter/app/modules/core/domain/errors/http_exceptions/http_exception_handler.dart';
import 'package:treinamento_flutter/app/modules/pokemon/domain/errors/ordem_poda_http_errors.dart';
import 'package:treinamento_flutter/app/modules/pokemon/domain/errors/pokemon_error.dart';
import 'package:treinamento_flutter/app/modules/pokemon/domain/errors/pokemons_dio_errors.dart';

class PokemonExceptionHandler extends HttpExceptionHandler<PokemonError>{
  PokemonExceptionHandler() : super(
    httpErrorConstructors: HttpErrorMapConstructors<PokemonError>(
        badRequestException: PokemonBadRequestError.new,
        conflictException: PokemonConflictError.new,
        forbiddenRequestException: PokemonConflictError.new,
        methodNotAllowedException: PokemonMethodNotAllowedError.new,
        notAcceptableException: PokemonNotAcceptableError.new,
        notFoundException: PokemonNotFoundError.new,
        paymentRequiredException: PokemonPaymentRequiredError.new,
        proxyAuthenticationRequiredException: PokemonProxyAuthenticationRequiredError.new,
        requestTimeoutException: PokemonRequestTimeoutError.new,
        unauthorizedRequestException: PokemonUnauthorizedError.new,
        internalServerErrorException: PokemonInternalServerError.new,
        serviceUnavailableException: PokemonServiceUnavailableError.new
    ),
    dioErrorConstructors: DioErrorMapConstructors<PokemonError>(
      badCertificateException: PokemonBadCertificateError.new,
      badResponseException: PokemonBadResponseError.new,
      cancelException: PokemonCancelError.new,
      connectionErrorException: PokemonConnectionError.new,
      connectionTimeoutException: PokemonConnectionTimeoutError.new,
      receiveTimeoutException: PokemonReceiveTimeoutError.new,
      sendTimeoutException: PokemonSendTimeoutError.new,
      unknowException: PokemonUnknownError.new
    )
  );
}