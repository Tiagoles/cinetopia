import 'package:result_dart/result_dart.dart';
import '../../../../env/env.dart';
import '../../models/movie/api/movie_model.dart';
import '../core/clients/client_http.dart';

class MovieService {
  final ClientHttp _client;

  MovieService(this._client);

  AsyncResult<List<MovieModel>> getAll() async {
    final result = await _client.get(
      '',
      queryParameters: {'apikey': Env.apiKey, 's': Env.s},
    );

    return result.map((resp) {
      final data = resp.data as Map<String, dynamic>;
      final results = data['Search'] as List<dynamic>? ?? [];

      final movies = results.map((e) => MovieModel.fromJson(e)).toList();
      return movies;
    });
  }
}
