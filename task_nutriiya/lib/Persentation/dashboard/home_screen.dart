import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:task_nutriiya/core/providers/movie_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    final provider = context.read<MovieProvider>();
    provider.getMovies("batman");

    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<MovieProvider>().getMovies("batman");
    }
  }

  void _checkIfScrollable() {
    if (_scrollController.hasClients) {
      if (_scrollController.position.maxScrollExtent <= 0) {
        context.read<MovieProvider>().getMovies("batman");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Movie List"), centerTitle: true),
      body: Consumer<MovieProvider>(
        builder: (context, movieProvider, child) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (movieProvider.hasMore && !movieProvider.isLoading) {
              _checkIfScrollable();
            }
          });

          return Skeletonizer(
            enabled: movieProvider.isLoading,
            child: ListView.builder(
              controller: _scrollController,
              itemCount:
                  movieProvider.movies.length +
                  (movieProvider.isLoading ? 15 : 0),
              itemBuilder: (context, index) {
                if (index < movieProvider.movies.length) {
                  final movie = movieProvider.movies[index];
                  return ListTile(
                    leading: Image.network(
                      movie.poster,
                      width: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 50,
                          height: 50,
                          color: Colors.grey[300],
                          child: const Icon(Icons.movie, color: Colors.white),
                        );
                      },
                    ),
                    title: Text(movie.title),
                    subtitle: Text(movie.year),
                  );
                } else {
                  return const ListTile(
                    leading: CircleAvatar(radius: 25),
                    title: Text("Loading movie title"),
                    subtitle: Text("Loading year"),
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
