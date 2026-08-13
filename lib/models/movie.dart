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
    this.trailerUrl,
    required this.cast,
    required this.reviews,
    this.featured = false,
    this.nowPlaying = false,
    this.popularThisWeek = false,
    this.recommended = false,
  });
}