
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/movie.dart';
import '../providers/movie_provider.dart';
import 'movie_form_screen.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;

  const MovieDetailScreen({
    super.key,
    required this.movie,
  });

  static const Color cream = Color(0xFFFFFBF2);
  static const Color lavender = Color(0xFFEAE3F8);
  static const Color purple = Color(0xFF8872C5);
  static const Color darkPurple = Color(0xFF51466B);

  Future<void> deleteMovie(
    BuildContext context,
    Movie currentMovie,
  ) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: cream,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          icon: const Icon(
            Icons.delete_outline_rounded,
            color: Colors.redAccent,
            size: 35,
          ),
          title: const Text(
            'Hapus Film?',
            style: TextStyle(
              color: darkPurple,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'Apakah kamu yakin ingin menghapus "${currentMovie.title}" dari koleksimu?',
            textAlign: TextAlign.center,
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text(
                'Batal',
                style: TextStyle(color: darkPurple),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    if (confirm == true && context.mounted) {
      await context.read<MovieProvider>().deleteMovie(
            currentMovie.id!,
          );

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Film berhasil dihapus!'),
        ),
      );

      Navigator.pop(context);
    }
  }

  void editMovie(BuildContext context, Movie currentMovie) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MovieFormScreen(
          movie: currentMovie,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MovieProvider>(
      builder: (context, provider, child) {
        final matchingMovies = provider.movies.where(
          (item) => item.id == movie.id,
        );

        final currentMovie = matchingMovies.isNotEmpty
            ? matchingMovies.first
            : movie;

        final isWatched = currentMovie.status == 'Sudah Ditonton';

        return Scaffold(
          backgroundColor: cream,
          appBar: AppBar(
            backgroundColor: cream,
            foregroundColor: darkPurple,
            elevation: 0,
            title: const Text(
              'Detail Film',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                tooltip: 'Edit Film',
                onPressed: () => editMovie(context, currentMovie),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline_rounded),
                tooltip: 'Hapus Film',
                onPressed: () => deleteMovie(context, currentMovie),
              ),
              const SizedBox(width: 5),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Movie header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 30,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFEAE3F8),
                        Color(0xFFF4EFFA),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 112,
                        height: 112,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: purple.withValues(alpha: 0.10),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.movie_creation_outlined,
                          size: 65,
                          color: purple,
                        ),
                      ),
                      const SizedBox(height: 22),
                      Text(
                        currentMovie.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: darkPurple,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isWatched
                              ? const Color(0xFFE3F3E8)
                              : Colors.white.withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isWatched
                                  ? Icons.check_circle_outline
                                  : Icons.schedule_rounded,
                              size: 16,
                              color: isWatched
                                  ? const Color(0xFF43865B)
                                  : purple,
                            ),
                            const SizedBox(width: 7),
                            Text(
                              currentMovie.status,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: isWatched
                                    ? const Color(0xFF43865B)
                                    : darkPurple,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                const Text(
                  'Informasi Film',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: darkPurple,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Berikut detail film dalam koleksimu.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 18),

                _detailItem(
                  label: 'Genre',
                  value: currentMovie.genre,
                  icon: Icons.category_outlined,
                ),
                _detailItem(
                  label: 'Tahun Rilis',
                  value: currentMovie.year.toString(),
                  icon: Icons.calendar_month_outlined,
                ),
                _detailItem(
                  label: 'Status Tontonan',
                  value: currentMovie.status,
                  icon: Icons.visibility_outlined,
                ),

                const SizedBox(height: 18),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton.icon(
                    onPressed: () => editMovie(context, currentMovie),
                    icon: const Icon(Icons.edit_note_rounded),
                    label: const Text(
                      'Edit Informasi Film',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: purple,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(17),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                const Center(
                  child: Text(
                    'MovieTrack • Setiap film punya cerita ✨',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.black45,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _detailItem({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFECE6F4),
        ),
        boxShadow: [
          BoxShadow(
            color: purple.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: lavender,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: purple,
              size: 23,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: darkPurple,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
