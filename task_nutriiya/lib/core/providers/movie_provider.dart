import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:task_nutriiya/core/model/movies_model.dart';
import 'package:task_nutriiya/core/services/movie_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class MovieProvider extends ChangeNotifier {
  final MovieService _movieService = MovieService();

  List<Movie> movies = [];
  bool isLoading = false;
  int page = 1;
  bool hasMore = true;

  // Load movies from local storage
  Future<void> loadLocalMovies() async {
    final prefs = await SharedPreferences.getInstance();
    final moviesString = prefs.getString('movies');
    if (moviesString != null) {
      final List decoded = jsonDecode(moviesString);
      movies = decoded.map((e) => Movie.fromJson(e)).toList();
      notifyListeners();
    }
  }

  // Save movies locally
  Future<void> saveMoviesLocally() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(movies.map((e) => e.toJson()));
    await prefs.setString('movies', encoded);
  }

  Future<void> getMovies(String search) async {
    if (isLoading || !hasMore) return;

    isLoading = true;
    notifyListeners();
    // Get list of connectivity results
    final List<ConnectivityResult> connectivityList = await Connectivity().checkConnectivity();
    // If the list contains only 'none', we are offline
    final isOnline = !connectivityList.contains(ConnectivityResult.none);
    if (!isOnline) {
      await loadLocalMovies(); // Load cached movies if offline
      isLoading = false;
      notifyListeners();
      return;
    }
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
        await saveMoviesLocally();
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching movies: $e");
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
