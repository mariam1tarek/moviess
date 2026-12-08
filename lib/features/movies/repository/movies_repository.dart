import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movies_app/features/movies/model/movie_model.dart';

class MoviesApiException implements Exception {
  const MoviesApiException(this.message);

  final String message;

  @override
  String toString() => 'MoviesApiException: $message';
}

class MoviesRepository {
  const MoviesRepository();

  static const String _baseUrl = 'https://movies-api.accel.li/api/v2';
  static const Duration _timeout = Duration(seconds: 15);

  Future<List<MovieModel>> getMovies({
    int limit = 20,
    int page = 1,
    String sortBy = 'date_added',
    int minimumRating = 0,
  }) {
    return _list({
      'limit': '$limit',
      'page': '$page',
      'sort_by': sortBy,
      'minimum_rating': '$minimumRating',
    });
  }

  Future<List<MovieModel>> getMoviesByGenre(
      String genre, {
        int limit = 20,
        int page = 1,
        String sortBy = 'like_count',
      }) {
    return _list({
      'genre': _apiGenre(genre),
      'limit': '$limit',
      'page': '$page',
      'sort_by': sortBy,
    });
  }

  Future<List<MovieModel>> searchMovies(String query, {int limit = 20}) {
    final text = query.trim();
    if (text.isEmpty) return Future.value(const []);
    return _list({'query_term': text, 'limit': '$limit'});
  }

  Future<MovieModel> getMovieDetails(int id) async {
    final data = await _get('movie_details.json', {
      'movie_id': '$id',
      'with_images': 'true',
    });
    final movie = data['movie'];
    if (movie is! Map<String, dynamic>) {
      throw const MoviesApiException('movie_not_found');
    }
    return MovieModel.fromJson(movie);
  }

  Future<List<MovieModel>> _list(Map<String, String> params) async {
    final data = await _get('list_movies.json', params);
    final movies = data['movies'] as List? ?? const [];
    return movies
        .whereType<Map<String, dynamic>>()
        .map(MovieModel.fromJson)
        .toList();
  }

  Future<Map<String, dynamic>> _get(
      String endpoint,
      Map<String, String> params,
      ) async {
    final uri = Uri.parse('$_baseUrl/$endpoint').replace(
      queryParameters: params,
    );

    final response = await http.get(uri).timeout(_timeout);
    if (response.statusCode != 200) {
      throw MoviesApiException('http_${response.statusCode}');
    }

    final body = jsonDecode(utf8.decode(response.bodyBytes));
    if (body is! Map<String, dynamic> || body['status'] != 'ok') {
      throw const MoviesApiException('api_error');
    }

    final data = body['data'];
    return data is Map<String, dynamic> ? data : const {};
  }

  String _apiGenre(String key) {
    if (key.isEmpty) return key;
    return key[0].toUpperCase() + key.substring(1);
  }
}