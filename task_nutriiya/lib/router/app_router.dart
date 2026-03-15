import 'package:go_router/go_router.dart';
import 'package:task_nutriiya/Persentation/Movie/movies_details_screen.dart';
import 'package:task_nutriiya/Persentation/bottomBar/bottom_bar_screen.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const BottomNavBarScreen()),
    GoRoute(
      path: '/movie/:imdbId', // dynamic parameter
      builder: (context, state) {
        final imdbId = state.pathParameters['imdbId']!;
        return MovieDetailScreen(imdbId: imdbId);
      },
    ),
  ],
);
