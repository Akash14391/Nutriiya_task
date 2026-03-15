import 'package:hive/hive.dart';
import 'package:logger/logger.dart';
import 'package:task_nutriiya/constant/api_constant.dart';
import 'package:task_nutriiya/core/model/movie_detail_model.dart';
import 'package:task_nutriiya/core/model/movies_model.dart';
import 'package:task_nutriiya/core/network/api_client.dart';
import 'package:task_nutriiya/core/network/connectivity_provider.dart';

class NoCachedDataException implements Exception {
  final String message;
  NoCachedDataException([this.message = "No cached data available."]);
}

class MovieService {
  final ApiClient _apiClient = ApiClient();
  final Logger _logger = Logger();
  final Box moviesBox = Hive.box('movies');
  final Box detailsBox = Hive.box('movieDetails');
  final ConnectivityProvider connectivity;
  MovieService({required this.connectivity});
  Future<List<Movie>> fetchMovies(String search, int page) async {
    final cacheKey = "$search-$page";
    // Offline → return cached data if available, else throw
    if (!connectivity.isOnline) {
      if (moviesBox.containsKey(cacheKey)) {
        final cached = moviesBox.get(cacheKey) as List<dynamic>;
        return cached
            .map((e) => Movie.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      } else {
        _logger.w("Offline and no cached movies for $cacheKey");
        throw NoCachedDataException("Please check your internet connection.");
      }
    }
    // Online → fetch from API
    try {
      final response = await _apiClient.getRequest(
        "",
        queryParameters: {
          "apikey": ApiConstants.apiKey,
          "s": search,
          "page": page,
        },
      );
      List movies = response.data["Search"] ?? [];
      moviesBox.put(cacheKey, movies);
      return movies.map((e) => Movie.fromJson(e)).toList();
    } catch (e) {
      if (moviesBox.containsKey(cacheKey)) {
        final cached = moviesBox.get(cacheKey) as List<dynamic>;
        return cached
            .map((e) => Movie.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }
      rethrow;
    }
  }

  Future<MovieDetail> fetchMovieDetail(String imdbId) async {
    if (!connectivity.isOnline) {
      if (detailsBox.containsKey(imdbId)) {
        final cached = detailsBox.get(imdbId) as Map;
        return MovieDetail.fromJson(Map<String, dynamic>.from(cached));
      } else {
        _logger.w("Offline and no cached movie detail for $imdbId");
        throw NoCachedDataException("Please check your internet connection.");
      }
    }

    try {
      final response = await _apiClient.getRequest(
        "",
        queryParameters: {
          "apikey": ApiConstants.apiKey,
          "i": imdbId,
          "plot": "full",
        },
      );
      detailsBox.put(imdbId, response.data);
      return MovieDetail.fromJson(response.data);
    } catch (e) {
      if (detailsBox.containsKey(imdbId)) {
        final cached = detailsBox.get(imdbId) as Map;
        return MovieDetail.fromJson(Map<String, dynamic>.from(cached));
      }
      rethrow;
    }
  }
}
