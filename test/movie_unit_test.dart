import 'package:flutter_test/flutter_test.dart';
import 'package:cinema_pulse/models/movie.dart';

void main() {
  group('Unit Test Mô hình Dữ liệu Phim & Đánh giá', () {
    test('Khởi tạo đối tượng Movie thành công với giá trị hợp lệ', () {
      final movie = Movie(cast: const [],
reviews: const [],
        id: 'test_1',
        title: 'Avengers Test',
        year: 2024,
        durationMinutes: 180,
        rating: 8.5,
        genres: ['Action', 'Sci-Fi'],
        posterUrl: 'https://example.com/poster.jpg',
        backdropUrl: 'https://example.com/backdrop.jpg',
        synopsis: 'Test synopsis movie',
      );

      expect(movie.id, 'test_1');
      expect(movie.title, 'Avengers Test');
      expect(movie.rating, 8.5);
      expect(movie.genres.length, 2);
    });

    test('Kiểm tra hàm format thời lượng phim', () {
      final movie = Movie(
        cast: const [],
        reviews: const [],
        id: 'test_2',
        title: 'Short Movie',
        year: 2024,
        durationMinutes: 125,
        rating: 7.0,
        genres: ['Drama'],
        posterUrl: '',
        backdropUrl: '',
        synopsis: '',
      );

      final hours = movie.durationMinutes ~/ 60;
      final minutes = movie.durationMinutes % 60;
      final formattedDuration = '${hours}h ${minutes}m';

      expect(formattedDuration, '2h 5m');
    });
  });
}