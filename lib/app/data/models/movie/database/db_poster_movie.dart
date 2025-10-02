import 'package:objectbox/objectbox.dart';
import 'package:treinamento_flutter/app/data/models/movie/database/db_movie.dart';
import 'package:treinamento_flutter/app/domain/entities/movies/poster_movie.dart';

@Entity()
class DbPosterMovie {
  @Id()
  int id = 0;
  String poster;

  @Unique(onConflict: ConflictStrategy.replace)
  final dbMovie = ToOne<DbMovie>();

  DbPosterMovie(this.poster);

  factory DbPosterMovie.fromEntity(PosterMovie posterMovie) {
    final dbPoster = DbPosterMovie(posterMovie.poster);
    dbPoster.id = posterMovie.id ?? 0;
    dbPoster.dbMovie.targetId = posterMovie.movieId;
    return dbPoster;
  }

  PosterMovie toEntity() {
    return PosterMovie(
      id: id,
      poster: poster,
      movieId: dbMovie.targetId,
    );
  }

}
