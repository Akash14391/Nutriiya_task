import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:task_nutriiya/constant/app_colors.dart';
import 'package:task_nutriiya/core/model/movie_detail_model.dart';
import 'package:task_nutriiya/core/network/connectivity_provider.dart';
import 'package:task_nutriiya/core/services/movie_service.dart';

class MovieDetailScreen extends StatelessWidget {
  final String imdbId;
  const MovieDetailScreen({super.key, required this.imdbId});

  @override
  Widget build(BuildContext context) {
    final connectivityProvider = Provider.of<ConnectivityProvider>(
      context,
      listen: false,
    );
    final movieService = MovieService(connectivity: connectivityProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Movie Detail"),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            size: 24,
            color: blackDarkColor,
          ),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: FutureBuilder<MovieDetail>(
        future: movieService.fetchMovieDetail(imdbId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                strokeWidth: 1,
                color: primaryColor,
              ),
            );
          }
          if (snapshot.hasError) {
            if (snapshot.error is NoCachedDataException) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                showNoInternetDialog(context);
              });
              return const SizedBox();
            }
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          final movie = snapshot.data!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  movie.poster,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Center(
                        child: Icon(Icons.movie, color: Colors.white, size: 50),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  movie.title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(movie.plot),
                const SizedBox(height: 8),
                Text("Director: ${movie.director}"),
                Text("Actors: ${movie.actors}"),
                Text("Genre: ${movie.genre}"),
                Text("Released: ${movie.released}"),
              ],
            ),
          );
        },
      ),
    );
  }
}
