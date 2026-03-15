class MovieDetail {
  final String title;
  final String year;
  final String rated;
  final String released;
  final String runtime;
  final String genre;
  final String director;
  final String writer;
  final String actors;
  final String plot;
  final String poster;
  final String imdbID;

  MovieDetail({
    required this.title,
    required this.year,
    required this.rated,
    required this.released,
    required this.runtime,
    required this.genre,
    required this.director,
    required this.writer,
    required this.actors,
    required this.plot,
    required this.poster,
    required this.imdbID,
  });

  factory MovieDetail.fromJson(Map<String, dynamic> json) {
    return MovieDetail(
      title: json["Title"] ?? "",
      year: json["Year"] ?? "",
      rated: json["Rated"] ?? "",
      released: json["Released"] ?? "",
      runtime: json["Runtime"] ?? "",
      genre: json["Genre"] ?? "",
      director: json["Director"] ?? "",
      writer: json["Writer"] ?? "",
      actors: json["Actors"] ?? "",
      plot: json["Plot"] ?? "",
      poster: json["Poster"] ?? "",
      imdbID: json["imdbID"] ?? "",
    );
  }
}
