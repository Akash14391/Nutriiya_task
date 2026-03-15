class Movie {
  final String title;
  final String year;
  final String poster;
  final String imdbID;

  Movie({
    required this.title,
    required this.year,
    required this.poster,
    required this.imdbID,
  });

  // From JSON (for parsing API or local storage)
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['Title'] ?? "",
      year: json['Year'] ?? "",
      poster: json['Poster'] ?? "",
      imdbID: json['imdbID'] ?? "",
    );
  }

  // To JSON (for saving locally)
  Map<String, dynamic> toJson() {
    return {'Title': title, 'Year': year, 'Poster': poster, 'imdbID': imdbID};
  }
}
