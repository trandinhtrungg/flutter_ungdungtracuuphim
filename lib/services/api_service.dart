import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class ApiService {
  static const String _baseUrl = 'https://api.themoviedb.org/3';
  static const String _apiKey = String.fromEnvironment(
    'TMDB_API_KEY',
    defaultValue: '89590438da686ea55a21a04ef5da8f66',
  );
  static const String _imgBase = 'https://image.tmdb.org/t/p/w500';
  static const String _backdropBase = 'https://image.tmdb.org/t/p/original';

  static bool get hasApiKey =>
      _apiKey.isNotEmpty && _apiKey != 'YOUR_TMDB_API_KEY' && _apiKey != 'YOUR_KEY_HERE';

  static Future<List<Movie>> getPopularMovies({int page = 1}) async {
    if (!hasApiKey) {
      throw Exception(
        'TMDB API key chưa được cấu hình. Hãy chạy app với --dart-define=TMDB_API_KEY=YOUR_KEY_HERE',
      );
    }

    try {
      final url = Uri.https('api.themoviedb.org', '/3/movie/popular', {
        'api_key': _apiKey,
        'language': 'vi-VN',
        'page': page.toString(),
      });
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List results = data['results'] ?? [];

        return results.map<Movie>((item) => _mapJsonToMovie(item)).toList();
      } else if (response.statusCode == 401) {
        throw Exception('TMDB API key không hợp lệ / hết hạn.');
      } else {
        throw Exception('Không thể tải danh sách phim từ API (Code: ${response.statusCode})');
      }
    } catch (e) {
      debugPrint('Lỗi ApiService.getPopularMovies: $e');
      rethrow;
    }
  }

  // 2. TÌM KIẾM PHIM THEO TỪ KHÓA TỪ API
  static Future<List<Movie>> searchMovies(String query) async {
    if (query.trim().isEmpty) return [];
    try {
      final url = Uri.https('api.themoviedb.org', '/3/search/movie', {
        'api_key': _apiKey,
        'language': 'vi-VN',
        'query': query,
      });
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List results = data['results'] ?? [];

        return results.map<Movie>((item) => _mapJsonToMovie(item)).toList();
      } else {
        throw Exception('Lỗi tìm kiếm phim');
      }
    } catch (e) {
      debugPrint('Lỗi ApiService.searchMovies: $e');
      return [];
    }
  }

  // =========================================================================
  // BƯỚC 1 GẮN Ở ĐÂY: HÀM LẤY KEY TRAILER TỪ TMDB API
  // =========================================================================
  // HÀM LẤY MÃ YOUTUBE TRAILER TỪ TMDB API
  static Future<String?> getYoutubeTrailerKey(int tmdbId) async {
    try {
      final url = Uri.https('api.themoviedb.org', '/3/movie/$tmdbId/videos', {
        'api_key': _apiKey,
        'language': 'en-US',
      });
      final response = await http.get(url).timeout(const Duration(seconds: 6));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List results = data['results'] ?? [];

        // Tìm video có type là "Trailer" trên YouTube
        final trailer = results.firstWhere(
          (v) => (v['type'] == 'Trailer' || v['type'] == 'Teaser') && v['site'] == 'YouTube',
          orElse: () => null,
        );

        if (trailer != null) {
          return trailer['key'] as String; // Ví dụ trả về: "TcMBFSGVi1c"
        }
      }
    } catch (e) {
      debugPrint("Lỗi lấy Youtube key từ TMDB: $e");
    }
    return null;
  }

  // Chuyển đổi JSON TMDB sang Model Movie
  static Movie _mapJsonToMovie(Map<String, dynamic> item) {
    final poster = item['poster_path'] != null
        ? '$_imgBase${item['poster_path']}'
        : 'https://image.tmdb.org/t/p/w500/or06FN3Dka5tukK1e9sl16pB3iy.jpg';

    final backdrop = item['backdrop_path'] != null
        ? '$_backdropBase${item['backdrop_path']}'
        : poster;

    final String releaseDate = item['release_date'] ?? '2024';
    final int year = int.tryParse(releaseDate.split('-').first) ?? 2024;

    // LẤY TRỰC TIẾP VIDEO KEY HOẶC ĐỂ TRỐNG ĐỂ MÀN HÌNH CHI TIẾT TỰ GỌI HÀM LẤY YOUTUBE
    // (Hoặc nếu Model Movie của bạn lưu chuỗi YouTube ID vào trường trailerUrl):
    final int tmdbId = (item['id'] is int) ? item['id'] as int : 0;

    return Movie(
      id: 'tmdb_$tmdbId',
      title: item['title'] ?? 'Chưa có tiêu đề',
      year: year,
      durationMinutes: 125,
      rating: ((item['vote_average'] ?? 7.5) as num).toDouble(),
      genres: ['Chiếu Rạp', 'Hành Động', 'Phiêu Lưu'],
      posterUrl: poster,
      backdropUrl: backdrop,
      synopsis: (item['overview'] != null && item['overview'].toString().isNotEmpty)
          ? item['overview']
          : 'Nội dung tóm tắt của bộ phim đang được cập nhật từ TMDB API.',
      
      // ĐỂ TRỐNG HOẶC XỬ LÝ ĐỂ MÀN HÌNH CHI TIẾT GỌI `ApiService.getYoutubeTrailerKey(tmdbId)`
      trailerUrl: '', 
      
      director: 'TMDB Director',
      writer: 'TMDB Writer',
      cast: const [],
      reviews: const [],
      nowPlaying: true,
      popularThisWeek: true,
      featured: false,
    );
  }
}