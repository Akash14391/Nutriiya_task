import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_nutriiya/core/network/connectivity_provider.dart';
import 'package:task_nutriiya/core/providers/bottom_nav_bar_provider.dart';
import 'package:task_nutriiya/core/providers/movie_provider.dart';
import 'package:task_nutriiya/core/theme/app_theme.dart';
import 'package:task_nutriiya/router/app_router.dart';

void main() {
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
        ChangeNotifierProvider(
          create: (context) => MovieProvider()..getMovies("batman"),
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
