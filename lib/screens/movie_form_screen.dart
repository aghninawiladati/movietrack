
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/movie.dart';
import '../providers/movie_provider.dart';

class MovieFormScreen extends StatefulWidget {
  final Movie? movie;

  const MovieFormScreen({super.key, this.movie});

  @override
  State<MovieFormScreen> createState() => _MovieFormScreenState();
}

class _MovieFormScreenState extends State<MovieFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final genreController = TextEditingController();
  final yearController = TextEditingController();

  String status = 'Belum Ditonton';
  bool isSaving = false;

  @override
  void initState() {
    super.initState();

    if (widget.movie != null) {
      titleController.text = widget.movie!.title;
      genreController.text = widget.movie!.genre;
      yearController.text = widget.movie!.year.toString();
      status = widget.movie!.status;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    genreController.dispose();
    yearController.dispose();
    super.dispose();
  }

  Future<void> saveMovie() async {
    if (isSaving) return;

    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isSaving = true;
    });

    final movie = Movie(
      id: widget.movie?.id,
      title: titleController.text.trim(),
      genre: genreController.text.trim(),
      year: int.parse(yearController.text.trim()),
      status: status,
    );

    try {
      final provider = context.read<MovieProvider>();

      if (widget.movie == null) {
        await provider.addMovie(movie);
      } else {
        await provider.updateMovie(movie);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.movie == null
                ? 'Film berhasil ditambahkan!'
                : 'Film berhasil diperbarui!',
          ),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Gagal menyimpan film. Silakan coba lagi.',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.movie != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Film' : 'Tambah Film'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Informasi Film',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF51466B),
                ),
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Judul Film',
                  hintText: 'Masukkan judul film',
                  prefixIcon: Icon(Icons.movie),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul film wajib diisi';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: genreController,
                decoration: const InputDecoration(
                  labelText: 'Genre',
                  hintText: 'Contoh: Action, Comedy, Romance',
                  prefixIcon: Icon(Icons.category),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Genre wajib diisi';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: yearController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Tahun Rilis',
                  hintText: 'Contoh: 2024',
                  prefixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Tahun rilis wajib diisi';
                  }

                  final year = int.tryParse(value.trim());

                  if (year == null ||
                      year < 1888 ||
                      year > DateTime.now().year + 1) {
                    return 'Masukkan tahun rilis yang valid';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                initialValue: status,
                decoration: const InputDecoration(
                  labelText: 'Status Film',
                  prefixIcon: Icon(Icons.visibility),
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Belum Ditonton',
                    child: Text('Belum Ditonton'),
                  ),
                  DropdownMenuItem(
                    value: 'Sudah Ditonton',
                    child: Text('Sudah Ditonton'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      status = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: isSaving ? null : saveMovie,
                  icon: isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.save),
                  label: Text(
                    isSaving
                        ? 'Menyimpan...'
                        : isEditing
                            ? 'Simpan Perubahan'
                            : 'Simpan Film',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB9A7E8),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(15),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
