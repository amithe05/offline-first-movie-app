class Movie {
  final int id;
  final String title;
  final String poster;
  final String releaseDate;

  // 🔥 ADD THESE
  final String? overview;
  final double? rating;
  final bool isBookmarked;

  Movie({
    required this.id,
    required this.title,
    required this.poster,
    required this.releaseDate,
    this.overview,
    this.rating,
    this.isBookmarked = false, // 🔥 IMPORTANT
  });

  Movie copyWith({bool? isBookmarked}) {
    return Movie(
      id: id,
      title: title,
      poster: poster,
      releaseDate: releaseDate,
      overview: overview,
      rating: rating,
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }
}
