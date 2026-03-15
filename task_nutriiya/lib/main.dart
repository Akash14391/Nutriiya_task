import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:task_nutriiya/core/network/connectivity_provider.dart';
import 'package:task_nutriiya/core/providers/bottom_nav_bar_provider.dart';
import 'package:task_nutriiya/core/providers/movie_provider.dart';
import 'package:task_nutriiya/core/theme/app_theme.dart';
import 'package:task_nutriiya/router/app_router.dart';
import 'package:task_nutriiya/core/services/movie_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('movies');
  await Hive.openBox('movieDetails');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ConnectivityProvider()),
        ChangeNotifierProvider(create: (_) => BottomNavBarProvider()),
        ChangeNotifierProxyProvider<ConnectivityProvider, MovieProvider>( create: (_) => MovieProvider(movieService: MovieService(connectivity: ConnectivityProvider()),
          ),
          update: (_, connectivity, movieProvider) => MovieProvider(movieService: MovieService(connectivity: connectivity),
          ),
        ),
      ],
      child: MaterialApp.router(
        title: 'Flutter Demo',
        theme: AppTheme.lightTheme,
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
