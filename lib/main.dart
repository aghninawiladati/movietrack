
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/movie_provider.dart';
import 'screens/dashboard_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => MovieProvider()..loadMovies(),
        ),
      ],
      child: const MovieTrackApp(),
    ),
  );
}

class MovieTrackApp extends StatelessWidget {
  const MovieTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MovieTrack',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB9A7E8),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF9F0),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFF9F0),
          foregroundColor: Color(0xFF51466B),
          elevation: 0,
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}
