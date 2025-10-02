import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:treinamento_flutter/app/ui/movies/viewmodels/movie_viewmodel.dart';
import '../../../domain/entities/movies/movie.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onPressed;
  final MovieViewmodel movieViewModel;

  const MovieCard({super.key, required this.movie, this.onPressed, required this.movieViewModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.deepPurple.withAlpha(350),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.black.withAlpha(700),
                    Colors.deepPurple.withAlpha(700),
                    Colors.deepPurpleAccent.withAlpha(
                        700),
                  ],
                ),
                border: Border.all(
                  color: Colors.deepPurple.withAlpha(150),
                  width: 1,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(
                      File(movie.poster ?? ''),
                      width: 160,
                      height: 220,
                      fit: BoxFit.cover,
                      errorBuilder:
                          (ctx, err, st) => Container(
                            width: 160,
                            height: 220,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade900,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.movie,
                              color: Colors.deepPurple,
                              size: 48,
                            ),
                          ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    movie.title ?? 'Sem título',
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      shadows: [
                        Shadow(color: Colors.deepPurple, blurRadius: 8),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    movie.year ?? 'Ano desconhecido',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.deepPurple.shade200,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
