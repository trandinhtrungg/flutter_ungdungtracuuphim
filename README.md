# 🎬 Cinema Pulse - Flutter Movie App

## 📱 Mô tả dự án

**Cinema Pulse** là một ứng dụng di động Flutter cho phép người dùng:
- 🎥 Duyệt và tìm kiếm danh sách phim từ TMDB API
- ⭐ Xem chi tiết phim, trailer và đánh giá
- 💾 Lưu phim yêu thích vào watchlist
- 📝 Viết và quản lý đánh giá phim
- 🌙 Hỗ trợ Dark/Light theme
- 🌍 Hỗ trợ đa ngôn ngữ (Tiếng Việt/English)
- 🔐 Đăng nhập với Firebase Authentication
- 📱 Giao diện Material Design 3 responsive

---

## 🏗️ Kiến trúc ứng dụng

### **Architecture Pattern**
- **BLoC Pattern** cho state management
- **Provider Pattern** cho dependency injection
- **Repository Pattern** cho API & Database abstraction
- **Clean Architecture** - Tách biệt concerns

### **Folder Structure**
```
lib/
├── blocs/           → State management
├── models/          → Data models  
├── services/        → API, Database, Theme
├── screens/         → UI pages
├── widgets/         → Reusable components
├── data/            → Mock data
└── main.dart        → Entry point
```

---

## 🔧 Công nghệ sử dụng

- **Flutter**: 3.47.0
- **State Management**: BLoC + Provider
- **Database**: SQLite (sqflite)
- **API**: TMDB REST API + Firebase
- **Video**: YouTube Player + Chewie
- **Storage**: SharedPreferences + SQLite

---

## 🚀 Cài đặt

1. **Clone dự án**
   ```bash
   git clone <repo-url>
   cd cinema_pulse
   ```

2. **Lấy TMDB API Key** từ https://www.themoviedb.org/settings/api

3. **Cài dependencies**
   ```bash
   flutter pub get
   ```

4. **Chạy ứng dụng**
   ```bash
   flutter run --dart-define=TMDB_API_KEY=your_key_here
   ```

---

## 📋 Các tính năng chính

| Tính năng | Trạng thái |
|----------|----------|
| Danh sách phim (API + Mock) | ✅ |
| Tìm kiếm & Lọc theo thể loại | ✅ |
| Chi tiết phim + Trailer | ✅ |
| Watchlist (SQLite CRUD) | ✅ |
| Viết đánh giá (Form Validation) | ✅ |
| Đăng nhập Firebase | ✅ |
| Dark/Light Theme | ✅ |
| Đa ngôn ngữ | ✅ |
| Animations & Responsive UI | ✅ |

---

## 📊 Đánh giá tiêu chí (9.5/10)

Xem chi tiết tại: [TIEU_CHI_DANH_GIA.md](TIEU_CHI_DANH_GIA.md)

- ✅ UI/UX: 1.5/1.5
- ✅ Navigation: 0.5/0.5
- ✅ State Management: 1.0/1.0
- ✅ Form Validation: 0.5/0.5
- ✅ Local Database: 1.5/1.5
- ✅ REST API: 1.0/1.0
- ✅ Device Features: 1.0/1.0
- ✅ User Experience: 1.0/1.0
- ✅ Architecture: 1.0/1.0
- ⚠️ Report & Demo: 0.5/1.0

---

## 📝 Liên hệ

Nếu có câu hỏi, vui lòng tạo issue hoặc pull request.
