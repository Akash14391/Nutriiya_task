import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:task_nutriiya/common_widgets/common_app_bar.dart';
import 'package:task_nutriiya/common_widgets/common_drawer_widget.dart';
import 'package:task_nutriiya/common_widgets/movie_card.dart';
import 'package:task_nutriiya/constant/app_colors.dart' as AppColors;
import 'package:task_nutriiya/core/providers/movie_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _scaffoldKey =
      GlobalKey<ScaffoldState>(); // new key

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
      key: _scaffoldKey,
      appBar: CommonAppBar(scaffoldKey: _scaffoldKey),
      endDrawer: const CommonDrawer(),
      body: Consumer<MovieProvider>(
        builder: (context, movieProvider, child) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (movieProvider.hasMore && !movieProvider.isLoading) {
              _checkIfScrollable();
            }
          });

          return ListView.builder(
            controller: _scrollController,
            itemCount:
                movieProvider.movies.length +
                (movieProvider.isLoading ? 15 : 0),
            itemBuilder: (context, index) {
              if (index < movieProvider.movies.length) {
                final movie = movieProvider.movies[index];
                return GestureDetector(
                  onTap: () {
                    context.push('/movie/${movie.imdbID}');
                  },
                  child: MovieCard(
                    title: movie.title,
                    year: movie.year,
                    posterUrl: movie.poster,
                  ),
                );
              } else {
                return const MovieCard(
                  title: "",
                  year: "",
                  posterUrl: "",
                  isLoading: true,
                );
              }
            },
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
