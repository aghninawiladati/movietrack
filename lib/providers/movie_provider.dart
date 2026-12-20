
import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/database_helper.dart';

class MovieProvider extends ChangeNotifier {
  List<Movie> _movies = [];

  bool _isLoading = false;

  String? _errorMessage;

  List<Movie> get movies => _movies;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  // Mengambil data film dari database
  Future<void> loadMovies() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _movies = await DatabaseHelper.instance.getAllMovies();
    } catch (e) {
      _errorMessage = 'Gagal memuat data film. Silakan coba lagi.';
      debugPrint('Gagal mengambil data film: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  // Menambahkan film
  Future<void> addMovie(Movie movie) async {
    await DatabaseHelper.instance.insertMovie(movie);
    await loadMovies();
  }

  // Mengubah film
  Future<void> updateMovie(Movie movie) async {
    await DatabaseHelper.instance.updateMovie(movie);
    await loadMovies();
  }

  // Menghapus film
  Future<void> deleteMovie(int id) async {
    await DatabaseHelper.instance.deleteMovie(id);
    await loadMovies();
  }

  // Mencari film berdasarkan judul
  List<Movie> searchMovies(String keyword) {
    return _movies.where((movie) {
      return movie.title.toLowerCase().contains(
        keyword.toLowerCase(),
      );
    }).toList();
  }
}
