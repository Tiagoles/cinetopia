import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:treinamento_flutter/app/modules/pokemon/domain/models/pokemon.dart';
import 'package:treinamento_flutter/app/modules/pokemon/ui/widgets/pokemon_card_label.dart';
import 'package:treinamento_flutter/app/styles/themes/app_theme.dart';

class PokemonCard extends StatelessWidget {

  final Pokemon pokemon;

  const PokemonCard({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    final (colors, customColors) = getNormalAndCustomColors(context);
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    return Container(
      padding: EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: getThemeColor(context, customColors.success).colorContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 32,
            children: [
              Text(pokemon.name, style: textTheme.titleLarge!.copyWith(
                color: colors.onInverseSurface,
                fontWeight: FontWeight.bold
              )),
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: pokemon.types.map(
                        (type) => PokemonCardLabel(text: type)
                ).toList(),
              )
            ],
          ),
          if(pokemon.photo != null) SvgPicture.network(
        pokemon.photo!,
            height: 200,
            fit: BoxFit.fill,
          )
        ],
      ),
    );
  }
}
