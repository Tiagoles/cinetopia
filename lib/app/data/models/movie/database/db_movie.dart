import 'package:objectbox/objectbox.dart';
import 'package:treinamento_flutter/app/data/models/movie/database/db_poster_movie.dart';

import '../../../../domain/entities/movies/movie.dart';

@Entity()
class DbMovie {
  @Id()
  int id;

  String? title;

  String? year;

  @Unique(onConflict: ConflictStrategy.replace)
  String imdbID;

  String? type;

  final posterMovie = ToOne<DbPosterMovie>();

  DbMovie({
    required this.id,
    this.title,
    this.year,
    required this.imdbID,
    this.type,
  });

  factory DbMovie.fromMovie(Movie entity) {
    return DbMovie(
      id: entity.id,
      title: entity.title,
      year: entity.year,
      imdbID: entity.imdbId,
      type: entity.type,
    );
  }

  Movie toEntity() {
    return Movie(
      title: title!,
      year: year!,
      imdbId: imdbID,
      type: type!,
      id: id,
      poster: posterMovie.target?.toEntity().poster,
    );
  }

  DbMovie copyWith(DbMovie other) {
    return DbMovie(
      id: id,
      title: other.title ?? title,
      year: other.year ?? year,
      imdbID: other.imdbID,
      type: other.type ?? type,
    );
  }
}
