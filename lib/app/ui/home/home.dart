import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:treinamento_flutter/app/ui/core/widgets/navbar.dart';
import 'package:treinamento_flutter/app/utils/extensions/context_extensions.dart';
import '../../ui/movies/viewmodels/movie_viewmodel.dart';
import '../../ui/movies/widgets/movie_card.dart';

class HomePage extends StatefulWidget {
  final MovieViewmodel movieViewModel;

  const HomePage({super.key, required this.movieViewModel});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: const Navbar(imageUrl: 'assets/images/brand.png', height: 48.0),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: ListenableBuilder(
              listenable: widget.movieViewModel.getCommand,
              builder: (context, _) {
                if (widget.movieViewModel.getCommand.running) {
                  return Center(child: CircularProgressIndicator());
                }
                if (widget.movieViewModel.movies.value.isNotEmpty) {
                  return ListView.builder(
                    itemCount: widget.movieViewModel.movies.value.length,
                    itemBuilder: (context, index) {
                      final p = widget.movieViewModel.movies.value[index];
                      return MovieCard(
                        onPressed:
                            () => Modular.to.pushNamed('/movie/', arguments: p),
                        movie: p,
                        movieViewModel: widget.movieViewModel,
                      );
                    },
                  );
                }
                return Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: context.colors.error.withAlpha(50),
                        border: Border.all(
                          color: context.colors.errorContainer,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        widget.movieViewModel.getCommand.errorMessage ??
                            'Erro ao carregar filmes',
                        style: textTheme.bodyMedium!.copyWith(
                          color: context.colors.error,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
