class CastMember {
  final String id;
  final String name;
  final String role;
  final String avatarUrl;

  CastMember({
    required this.id,
    required this.name,
    required this.role,
    required this.avatarUrl,
  });

  factory CastMember.fromJson(Map<String, dynamic> json) {
    return CastMember(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      role: json['role'] ?? '',
      avatarUrl: json['avatarUrl'] ?? '',
    );
  }
}

class Review {
  final String id;
  final String userName;
  final String userAvatarInitials;
  final double rating;
  final String comment;
  final String date;

  Review({
    required this.id,
    required this.userName,
    required this.userAvatarInitials,
    required this.rating,
    required this.comment,
    required this.date,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id']?.toString() ?? '',
      userName: json['userName'] ?? 'Anonymous',
      userAvatarInitials: json['userAvatarInitials'] ?? 'U',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      comment: json['comment'] ?? '',
      date: json['date'] ?? '',
    );
  }
}

class Movie {
  final String id;
  final String title;
  final int year;
  final int durationMinutes;
  final double rating;

  final List<String> genres;

  final String posterUrl;
  final String backdropUrl;

  final String synopsis;
  final String? trailerUrl;

  final String director;
  final String writer;

  final List<CastMember> cast;
  final List<Review> reviews;

  final bool featured;
  final bool nowPlaying;
  final bool popularThisWeek;
  final bool recommended;

  Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.durationMinutes,
    required this.rating,
    required this.genres,
    required this.posterUrl,
    required this.backdropUrl,
    required this.synopsis,
     this.trailerUrl = 'https://www.youtube.com/watch?v=TcMBFSGVi1c',
    this.director = '',
    this.writer = '',
    required this.cast,
    required this.reviews,
    this.featured = false,
    this.nowPlaying = false,
    this.popularThisWeek = false,
    this.recommended = false,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id']?.toString() ??
          DateTime.now().millisecondsSinceEpoch.toString(),

      title: json['title'] ?? 'Untitled',

      year: json['year'] ?? 2024,

      durationMinutes: json['duration'] ?? 120,

      rating: (json['rating'] as num?)?.toDouble() ?? 8.0,

      genres: json['genres'] != null
          ? List<String>.from(json['genres'])
          : ['Action'],

      posterUrl: json['posterUrl'] ??
          'https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=500',

      backdropUrl: json['backdropUrl'] ??
          'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?w=1000',

      synopsis: json['synopsis'] ?? 'A cinematic masterpiece.',

      trailerUrl: json['trailerUrl'],

      director: json['director'] ?? '',

      writer: json['writer'] ?? '',

      cast: json['cast'] != null
          ? (json['cast'] as List)
              .map((e) => CastMember.fromJson(e))
              .toList()
          : [],

      reviews: json['reviews'] != null
          ? (json['reviews'] as List)
              .map((e) => Review.fromJson(e))
              .toList()
          : [],

      featured: json['featured'] ?? false,

      nowPlaying: json['nowPlaying'] ?? false,

      popularThisWeek: json['popularThisWeek'] ?? false,

      recommended: json['recommended'] ?? false,
    );
  }
}