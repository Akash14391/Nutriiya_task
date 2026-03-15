import 'package:flutter/foundation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:task_nutriiya/core/model/movies_model.dart';
import 'package:task_nutriiya/core/services/movie_service.dart';

class MovieProvider extends ChangeNotifier {
  List<Movie> movies = [];
  bool isLoading = false;
  int page = 1;
  bool hasMore = true;

  final MovieService _movieService;

  MovieProvider({required MovieService movieService})
    : _movieService = movieService;

  Future<void> getMovies(String search) async {
    if (isLoading || !hasMore) return;
    isLoading = true;
    notifyListeners();
    try {
      final List<Movie> newMovies = await _movieService.fetchMovies(
        search,
        page,
      );
      if (newMovies.isEmpty) {
        hasMore = false;
      } else {
        movies.addAll(newMovies);
        page++;
      }
    } catch (e) {
      if (kDebugMode) print("Error fetching movies: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }


}
