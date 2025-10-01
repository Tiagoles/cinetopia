import 'package:objectbox/objectbox.dart';
import 'package:treinamento_flutter/app/data/models/movie/database/db_movie.dart';

@Entity()
class DbPosterMovie {
  @Id()
  int id = 0;
  String poster;

  @Unique(onConflict: ConflictStrategy.replace)
  final dbMovie = ToOne<DbMovie>();

  DbPosterMovie(this.poster);

  String toEntity() {
    return poster;
  }

}
