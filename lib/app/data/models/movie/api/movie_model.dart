import 'package:json_annotation/json_annotation.dart';

part 'movie_model.g.dart';

@JsonSerializable(createToJson: false)
class MovieModel {
  final int? id;
  @JsonKey(name: 'Title')
  String? title;
  @JsonKey(name: 'Year')
  String? year;
  @JsonKey(name: 'Rated')
  String? rated;
  @JsonKey(name: 'Released')
  String? released;
  @JsonKey(name: 'Runtime')
  String? runtime;
  @JsonKey(name: 'Genre')
  String? genre;
  @JsonKey(name: 'Director')
  String? director;
  @JsonKey(name: 'Writer')
  String? writer;
  @JsonKey(name: 'Actors')
  String? actors;
  @JsonKey(name: 'Plot')
  String? plot;
  @JsonKey(name: 'Language')
  String? language;
  @JsonKey(name: 'Country')
  String? country;
  @JsonKey(name: 'Awards')
  String? awards;
  @JsonKey(name: 'Poster')
  String? poster;
  @JsonKey(name: 'Ratings')
  List<Map<String, String>>? ratings;
  @JsonKey(name: 'Metascore')
  String? metascore;
  @JsonKey(name: 'ImdbRating')
  String? imdbRating;
  @JsonKey(name: 'ImdbVotes')
  String? imdbVotes;

  @JsonKey(name: 'imdbID')
  String imdbID;
  @JsonKey(name: 'Type')
  String? type;
  @JsonKey(name: 'Dvd')
  String? dvd;
  @JsonKey(name: 'BoxOffice')
  String? boxOffice;
  @JsonKey(name: 'Production')
  String? production;
  @JsonKey(name: 'Website')
  String? website;
  @JsonKey(name: 'Response')
  String? response;

  MovieModel({
    required this.id,
    this.title,
    this.year,
    this.rated,
    this.released,
    this.runtime,
    this.genre,
    this.director,
    this.writer,
    this.actors,
    this.plot,
    this.language,
    this.country,
    this.awards,
    this.poster,
    this.ratings,
    this.metascore,
    this.imdbRating,
    this.imdbVotes,
    required this.imdbID,
    this.type,
    this.dvd,
    this.boxOffice,
    this.production,
    this.website,
    this.response,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) =>
      _$MovieModelFromJson(json);
}
