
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

  static const Color cream = Color(0xFFFFFBF2);
  static const Color lavender = Color(0xFFEAE3F8);
  static const Color purple = Color(0xFF8872C5);
  static const Color darkPurple = Color(0xFF51466B);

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

  InputDecoration inputDecoration({
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon, color: purple),
      filled: true,
      fillColor: const Color(0xFFFAF8FD),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 17,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFE8E1F3)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: purple, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.movie != null;

    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        foregroundColor: darkPurple,
        elevation: 0,
        title: Text(
          isEditing ? 'Edit Film' : 'Tambah Film',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFEAE3F8),
                      Color(0xFFF3EDF9),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.movie_creation_outlined,
                        color: purple,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isEditing
                                ? 'Perbarui Film'
                                : 'Tambahkan Film Baru',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: darkPurple,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'Lengkapi informasi film favoritmu di sini.',
                            style: TextStyle(
                              fontSize: 12,
                              color: darkPurple,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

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
                'Isi detail film dengan lengkap dan benar.',
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 18),

              // Form card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: const Color(0xFFF0EBF6)),
                  boxShadow: [
                    BoxShadow(
                      color: purple.withValues(alpha: 0.07),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Judul Film',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: darkPurple,
                      ),
                    ),
                    const SizedBox(height: 9),
                    TextFormField(
                      controller: titleController,
                      decoration: inputDecoration(
                        label: 'Judul Film',
                        hint: 'Masukkan judul film',
                        icon: Icons.movie_outlined,
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Judul film wajib diisi';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Genre',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: darkPurple,
                      ),
                    ),
                    const SizedBox(height: 9),
                    TextFormField(
                      controller: genreController,
                      decoration: inputDecoration(
                        label: 'Genre Film',
                        hint: 'Contoh: Action, Comedy, Romance',
                        icon: Icons.category_outlined,
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Genre wajib diisi';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Tahun Rilis',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: darkPurple,
                      ),
                    ),
                    const SizedBox(height: 9),
                    TextFormField(
                      controller: yearController,
                      keyboardType: TextInputType.number,
                      decoration: inputDecoration(
                        label: 'Tahun Rilis',
                        hint: 'Contoh: 2024',
                        icon: Icons.calendar_month_outlined,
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

                    const SizedBox(height: 20),

                    const Text(
                      'Status Film',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: darkPurple,
                      ),
                    ),
                    const SizedBox(height: 9),
                    DropdownButtonFormField<String>(
                      initialValue: status,
                      decoration: inputDecoration(
                        label: 'Status Film',
                        hint: 'Pilih status film',
                        icon: Icons.visibility_outlined,
                      ),
                      borderRadius: BorderRadius.circular(16),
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
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Save button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: isSaving ? null : saveMovie,
                  icon: isSaving
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.check_circle_outline),
                  label: Text(
                    isSaving
                        ? 'Menyimpan...'
                        : isEditing
                            ? 'Simpan Perubahan'
                            : 'Simpan Film',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: purple,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: lavender,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(17),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              const Center(
                child: Text(
                  'MovieTrack • Simpan cerita favoritmu ✨',
                  style: TextStyle(
                    color: Colors.black45,
                    fontSize: 11,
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
