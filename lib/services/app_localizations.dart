import 'package:flutter/material.dart';

class AppLanguage with ChangeNotifier {
  Locale _currentLocale = const Locale('vi', 'VN'); // Mặc định Tiếng Việt

  Locale get currentLocale => _currentLocale;
  bool get isVietnamese => _currentLocale.languageCode == 'vi';

  void toggleLanguage() {
    if (_currentLocale.languageCode == 'vi') {
      _currentLocale = const Locale('en', 'US');
    } else {
      _currentLocale = const Locale('vi', 'VN');
    }
    notifyListeners();
  }

  // Từ điển song ngữ Anh - Việt
  static final Map<String, Map<String, String>> _localizedValues = {
    'vi': {
      'app_title': 'Cinema Pulse',
      'home': 'Trang Chủ',
      'search': 'Tìm Kiếm',
      'notifications': 'Thông Báo',
      'explore': 'Khám Phá',
      'watchlist': 'Yêu Thích',
      'profile': 'Hồ Sơ',
      'search_hint': 'Tìm kiếm phim, diễn viên...',
      'watch_trailer': 'XEM TRAILER',
      'add_watchlist': 'THÊM VÀO YÊU THÍCH',
      'in_watchlist': 'ĐÃ LƯU YÊU THÍCH',
      'reviews': 'Đánh Giá',
      'write_review': 'Viết Đánh Giá',
      'dark_mode': 'Chế độ Tối',
      'light_mode': 'Chế độ Sáng',
      'language': 'Ngôn Ngữ',
      'logout': 'Đăng Xuất',
      'login': 'Đăng Nhập',
      'register': 'Đăng Ký',
      'sync_cloud': 'Đồng bộ Firebase Cloud',
    },
    'en': {
      'app_title': 'Cinema Pulse',
      'home': 'Home',
      'search': 'Search',
      'notifications': 'Notifications',
      'explore': 'Explore',
      'watchlist': 'Watchlist',
      'profile': 'Profile',
      'search_hint': 'Search movies, actors...',
      'watch_trailer': 'WATCH TRAILER',
      'add_watchlist': 'ADD TO WATCHLIST',
      'in_watchlist': 'SAVED IN WATCHLIST',
      'reviews': 'Reviews',
      'write_review': 'Write a Review',
      'dark_mode': 'Dark Mode',
      'light_mode': 'Light Mode',
'language': 'Language',
      'logout': 'Log Out',
      'login': 'Log In',
      'register': 'Sign Up',
      'sync_cloud': 'Sync to Firebase Cloud',
    },
  };

  String translate(String key) {
    return _localizedValues[_currentLocale.languageCode]?[key] ?? key;
  }
}
