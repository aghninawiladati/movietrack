
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/movie_provider.dart';
import 'movie_list_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'MovieTrack',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Cari Film',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const MovieListScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<MovieProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF9B87D4),
              ),
            );
          }

          if (provider.errorMessage != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 50,
                      color: Colors.redAccent,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      provider.errorMessage!,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 15),
                    ElevatedButton.icon(
                      onPressed: () => provider.loadMovies(),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            );
          }

          final total = provider.movies.length;

          final watched = provider.movies
              .where((movie) => movie.status == 'Sudah Ditonton')
              .length;

          final unwatched = total - watched;

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Halo, Movie Lovers! 🍿',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF51466B),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Catat dan kelola film favoritmu di sini.',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 25),

                const Text(
                  'Ringkasan Film',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),

                Row(
                  children: [
                    _summaryCard(
                      'Total Film',
                      total.toString(),
                      Icons.movie_outlined,
                    ),
                    const SizedBox(width: 10),
                    _summaryCard(
                      'Sudah Ditonton',
                      watched.toString(),
                      Icons.check_circle_outline,
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    _summaryCard(
                      'Belum Ditonton',
                      unwatched.toString(),
                      Icons.watch_later_outlined,
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Film Terbaru',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MovieListScreen(),
                          ),
                        );
                      },
                      child: const Text('Lihat Semua'),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Expanded(
                  child: provider.movies.isEmpty
                      ? const Center(
                          child: Text(
                            'Belum ada film.\nYuk, tambahkan film pertamamu!',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          itemCount: provider.movies.length,
                          itemBuilder: (context, index) {
                            final movie = provider.movies[index];

                            return Card(
                              color: Colors.white,
                              child: ListTile(
                                leading: const Icon(
                                  Icons.movie,
                                  color: Color(0xFF9B87D4),
                                ),
                                title: Text(movie.title),
                                subtitle: Text(
                                  '${movie.genre} • ${movie.year}',
                                ),
                                trailing: Text(
                                  movie.status == 'Sudah Ditonton'
                                      ? 'Sudah'
                                      : 'Belum',
                                  style: const TextStyle(
                                    color: Color(0xFF8872C5),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _summaryCard(
    String title,
    String value,
    IconData icon,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: const Color(0xFFEAE3F8),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: const Color(0xFF7763AD)),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF51466B),
              ),
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
