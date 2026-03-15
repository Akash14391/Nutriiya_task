class Movie {
  final String title;
  final String year;
  final String poster;

  Movie({required this.title, required this.year, required this.poster});

  // From JSON (for parsing API or local storage)
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie( 
      title: json['Title'] ?? "",
      year: json['Year'] ?? "",
      poster: json['Poster'] ?? "",
    );
  }

  // To JSON (for saving locally)
  Map<String, dynamic> toJson() {
    return {'Title': title, 'Year': year, 'Poster': poster};
  }
}
