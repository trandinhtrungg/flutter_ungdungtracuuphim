import '../data/mock_movies.dart';
import '../models/movie.dart';

class ApiService {
  static Future<List<Movie>> fetchMovies() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return MOCK_MOVIES;
  }
}