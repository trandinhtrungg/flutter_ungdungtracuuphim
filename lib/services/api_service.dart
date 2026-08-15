import 'dart:convert';
import '../models/movie.dart';

class ApiService {
  // Giả lập kết nối REST API Public có trễ mạng & xử lý lỗi JSON
  static Future<List<Movie>> fetchTrendingMoviesFromAPI() async {
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate HTTP request delay

    const String mockJsonResponse = '''
    [
      {
        "id": "api-1",
        "title": "CYBERPUNK REBELLION",
        "year": 2025,
        "duration": 135,
        "rating": 9.1,
        "genres": ["Sci-Fi", "Action"],
        "posterUrl": "https://images.unsplash.com/photo-1542751371-adc38448a05e?w=500",
        "backdropUrl": "https://images.unsplash.com/photo-1518709268805-4e9042af9f23?w=1000",
        "synopsis": "In a neon-drenched metropolis, rogue AI coders fight against dystopian megacorporations."
      },
      {
        "id": "api-2",
        "title": "CHRONO DRIFT",
        "year": 2024,
        "duration": 115,
        "rating": 8.7,
        "genres": ["Thriller", "Mystery"],
        "posterUrl": "https://images.unsplash.com/photo-1478760329108-5c3ed9d495a0?w=500",
        "backdropUrl": "https://images.unsplash.com/photo-1509198397868-475647b2a1e5?w=1000",
        "synopsis": "A time-travel experiment goes wrong when an engineer catches glimpses of the future."
      }
    ]
    ''';

    final List<dynamic> jsonList = jsonDecode(mockJsonResponse);
    return jsonList.map((item) => Movie.fromJson(item)).toList();
  }
}