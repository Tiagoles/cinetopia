import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:treinamento_flutter/app/ui/core/widgets/buttons/bootstrap_button/bootstrap_button.d.dart';
import 'package:treinamento_flutter/app/utils/extensions/context_extensions.dart';
import '../../../domain/entities/movies/movies.dart';
import '../../core/widgets/navbar.dart';

class MoviesDetails extends StatelessWidget {
  final Movies movies;

  const MoviesDetails({Key? key, required this.movies}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final (textTheme, colors) = (context.textTheme, context.colors);

    Widget info(String label, String? value, IconData icon) =>
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Icon(icon, size: 18, color: Colors.deepPurpleAccent),
              const SizedBox(width: 8),
              Text(
                "$label: ",
                style: textTheme.labelLarge?.copyWith(
                  color: colors.onSecondary.withAlpha(450),
                ),
              ),
              Flexible(
                child: Text(
                  value ?? "-",
                  style: textTheme.titleMedium?.copyWith(
                      color: colors.onSecondary),
                ),
              ),
            ],
          ),
        );

    return Scaffold(
      appBar: const Navbar(imageUrl: 'assets/images/brand.png', height: 48.0),
      body: Container(
        color: Colors.black,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                BootstrapButtonWidget(
                    type: ButtonType.textButton,
                    icon: TablerIcons.arrow_left,
                    onPressed: () {
                      Modular.to.pop();
                    }
                ),
              ],
            ),
            SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: LayoutBuilder(
                      builder: (_, c) {
                        final isWide = c.maxWidth > 600;

                        final poster = ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            movies.poster ?? "",
                            width: isWide ? 220 : double.infinity,
                            height: 320,
                            fit: BoxFit.contain,
                            errorBuilder:
                                (_, __, ___) =>
                                Container(
                                  width: double.infinity,
                                  height: 320,
                                  color: Colors.grey.shade900,
                                  child: const Icon(
                                    Icons.movie,
                                    size: 64,
                                    color: Colors.deepPurple,
                                  ),
                                ),
                          ),
                        );

                        final details = Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              movies.title!,
                              style: textTheme.headlineSmall?.copyWith(
                                color: colors.onSecondary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Divider(
                                color: Colors.deepPurple, thickness: 2),
                            info("Lançamento", movies.year, Icons.event),
                            info(
                              "imdbID",
                              movies.imdbId,
                              Icons.confirmation_number,
                            ),
                            info("Tipo", movies.type, Icons.category),
                            const SizedBox(height: 8),
                          ],
                        );

                        return Container(
                            decoration: BoxDecoration(

                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.black.withAlpha(700),
                                    Colors.deepPurple.withAlpha(700),
                                    Colors.deepPurpleAccent.withAlpha(
                                        700),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: Colors.white10),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black45,
                                    blurRadius: 16,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.all(16),
                              child:
                              isWide
                                  ? Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  poster,
                                  const SizedBox(width: 20),
                                  Expanded(child: details),
                                ],
                              )
                                  : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  poster,
                                  const SizedBox(height: 16),
                                  details,
                                ],
                              ),
                            );
                        },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
