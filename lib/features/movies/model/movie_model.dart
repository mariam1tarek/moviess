class MovieModel {
  const MovieModel({
    required this.id,
    required this.title,
    required this.year,
    required this.rating,
    required this.runtime,
    required this.likes,
    required this.genres,
    required this.poster,
    this.largePoster = '',
    this.screenshots = const [],
    this.trailerCode = '',
  });

  final int id;
  final String title;
  final int year;
  final double rating;
  final int runtime;
  final int likes;
  final List<String> genres;
  final String poster;
  final String largePoster;
  final List<String> screenshots;
  final String trailerCode;

  String? get trailerUrl => trailerCode.isEmpty
      ? null
      : 'https://www.youtube.com/watch?v=$trailerCode';

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    final medium = json['medium_cover_image'] as String? ?? '';

    final screenshots = <String>[
      for (final key in const [
        'large_screenshot_image1',
        'large_screenshot_image2',
        'large_screenshot_image3',
      ])
        if ((json[key] as String?)?.isNotEmpty ?? false) json[key] as String,
    ];

    final genres = (json['genres'] as List? ?? const [])
        .map((genre) => genre.toString().toLowerCase())
        .toList();

    return MovieModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: json['title'] as String? ?? '',
      year: (json['year'] as num?)?.toInt() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      runtime: (json['runtime'] as num?)?.toInt() ?? 0,
      likes: (json['like_count'] as num?)?.toInt() ?? 0,
      genres: genres,
      poster: medium,
      largePoster: json['large_cover_image'] as String? ?? medium,
      screenshots: screenshots,
      trailerCode: (json['yt_trailer_code'] as String?)?.trim() ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'year': year,
    'rating': rating,
    'runtime': runtime,
    'likes': likes,
    'genres': genres,
    'poster': poster,
    'largePoster': largePoster,
    'screenshots': screenshots,
    'trailerCode': trailerCode,
  };

  factory MovieModel.fromMap(Map<String, dynamic> map) => MovieModel(
    id: (map['id'] as num?)?.toInt() ?? 0,
    title: map['title'] as String? ?? '',
    year: (map['year'] as num?)?.toInt() ?? 0,
    rating: (map['rating'] as num?)?.toDouble() ?? 0,
    runtime: (map['runtime'] as num?)?.toInt() ?? 0,
    likes: (map['likes'] as num?)?.toInt() ?? 0,
    genres: List<String>.from(map['genres'] as List? ?? const []),
    poster: map['poster'] as String? ?? '',
    largePoster: map['largePoster'] as String? ?? '',
    screenshots: List<String>.from(map['screenshots'] as List? ?? const []),
    trailerCode: map['trailerCode'] as String? ?? '',
  );
}