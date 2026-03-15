import 'package:logger/logger.dart';
import 'package:task_nutriiya/constant/api_constant.dart';
import 'package:task_nutriiya/core/model/movies_model.dart';
import 'package:task_nutriiya/core/network/api_client.dart';

class MovieService {
  final ApiClient _apiClient = ApiClient();
  final Logger _logger = Logger();
  Future<List<Movie>> fetchMovies(String search, int page) async {
    try {
      _logger.i("Fetching movies: search='$search', page=$page");

      final response = await _apiClient.getRequest(
        "",
        queryParameters: {
          "apikey": ApiConstants.apiKey,
          "s": search,
          "page": page,
        },
      );
      _logger.i("Response status code: ${response.statusCode}");
      _logger.i("Response data: ${response.data}");
      List movies = response.data["Search"] ?? [];
      return movies.map((e) => Movie.fromJson(e)).toList();
    } catch (e, stackTrace) {
      _logger.e("Error fetching movies", error: e, stackTrace: stackTrace);
      rethrow;
    }
  }
}
