import 'package:treinamento_flutter/app/modules/pokemon/data/models/database_models/pokemon_local_filter_model.dart';
import 'package:treinamento_flutter/app/modules/pokemon/data/models/database_models/pokemon_local_model.dart';
import 'package:treinamento_flutter/database/models/objectbox/objectbox.g.dart';
import 'package:treinamento_flutter/main.dart';

abstract class PokemonLocalService{
  Future<List<PokemonLocalModel>> getAll(PokemonLocalFilterModel? filter);
  Future<List<PokemonLocalModel>> saveAll(List<PokemonLocalModel> list);
  Future<PokemonLocalModel> save(PokemonLocalModel model);
  int getQtdPokemons();
}

class PokemonLocalServiceImpl implements PokemonLocalService{

  late final Box<PokemonLocalModel> _box;

  PokemonLocalServiceImpl(){
    _box = objectBox.store.box<PokemonLocalModel>();
  }

  @override
  Future<List<PokemonLocalModel>> getAll(PokemonLocalFilterModel? filter) async {
    var conditions = PokemonLocalModel_.id.notNull();
    if(filter != null){
      if(filter.id != null){
        conditions = conditions.and(PokemonLocalModel_.id.equals(filter.id!));
      }
      if(filter.name != null){
        conditions = conditions.and(PokemonLocalModel_.name.contains(filter.name!, caseSensitive: false));
      }
    }
    return _box.query(conditions).build().findAsync();
  }

  @override
  Future<PokemonLocalModel> save(PokemonLocalModel model) async {
    return _box.putAndGetAsync(model);
  }

  @override
  Future<List<PokemonLocalModel>> saveAll(List<PokemonLocalModel> list) async {
    return _box.putAndGetManyAsync(list);
  }

  @override
  int getQtdPokemons() {
    return _box.count();
  }
  
}