# 🏗️ ARCHITECTURE DOCUMENTATION

## Overview

Cinema Pulse sử dụng **Clean Architecture** kết hợp **BLoC Pattern** để quản lý trạng thái và tách biệt logic nghiệp vụ từ UI.

---

## 📐 Architecture Layers

```
┌─────────────────────────────────────┐
│    PRESENTATION LAYER (UI)          │
│  ├── Screens                        │
│  ├── Widgets                        │
│  └── Theme/Localization             │
└────────────┬────────────────────────┘
             │
┌────────────▼────────────────────────┐
│    STATE MANAGEMENT LAYER           │
│  ├── BLoC (MovieBloc)              │
│  ├── Provider (ThemeProvider)       │
│  └── Events & States                │
└────────────┬────────────────────────┘
             │
┌────────────▼────────────────────────┐
│    DOMAIN/BUSINESS LOGIC LAYER      │
│  ├── Use Cases (implicit)          │
│  ├── Repositories (implicit)       │
│  └── Models & Entities              │
└────────────┬────────────────────────┘
             │
┌────────────▼────────────────────────┐
│    DATA ACCESS LAYER                │
│  ├── API Service (TMDB, Firebase)   │
│  ├── Database Helper (SQLite)       │
│  ├── Local Preferences              │
│  └── Remote Data Sources            │
└─────────────────────────────────────┘
```

---

## 🎯 Layer Descriptions

### **1. Presentation Layer (UI)**

**Trách nhiệm:**
- Hiển thị UI
- Xử lý user interactions
- Gửi events đến BLoC
- Hiển thị state updates

**Components:**
```
screens/
├── home_screen.dart           # Danh sách phim
├── search_screen.dart         # Tìm kiếm
├── movie_details_screen.dart  # Chi tiết phim
├── watchlist_screen.dart      # Watchlist
├── write_review_screen.dart   # Viết đánh giá
├── login_screen.dart          # Đăng nhập
├── profile_screen.dart        # Hồ sơ
└── welcome_home_screen.dart   # Màn hình chào

widgets/
└── movie_card.dart            # Reusable movie card
```

**Key Features:**
- ✅ Material Design 3
- ✅ Responsive layout
- ✅ Form validation
- ✅ Error handling
- ✅ Animations

---

### **2. State Management Layer**

**Pattern:** BLoC + Provider

#### **BLoC Pattern (MovieBloc)**

```dart
// Events (Input)
abstract class MovieEvent {}
class FetchMoviesEvent extends MovieEvent {}
class ToggleWatchlistEvent extends MovieEvent {
  final Movie movie;
}

// States (Output)
abstract class MovieState {}
class MovieLoadingState extends MovieState {}
class MovieLoadedState extends MovieState {
  final List<Movie> movies;
  final List<Movie> watchlist;
}
class MovieErrorState extends MovieState {
  final String message;
}

// BLoC
class MovieBloc extends Bloc<MovieEvent, MovieState> {
  MovieBloc() : super(MovieLoadingState()) {
    on<FetchMoviesEvent>(_onFetchMovies);
    on<ToggleWatchlistEvent>(_onToggleWatchlist);
  }
  
  // Event handlers...
}
```

**Flow:**
```
UI (Screen)
  ↓
Event (FetchMoviesEvent)
  ↓
BLoC (MovieBloc)
  ↓
Service (ApiService, DatabaseHelper)
  ↓
Data (API/Database)
  ↓
State (MovieLoadedState)
  ↓
UI Update (BlocBuilder)
```

#### **Provider Pattern**

```dart
// ThemeProvider - Quản lý theme
class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;
  
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  
  void toggleTheme(bool isDark) {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners(); // Notify UI to rebuild
  }
}

// AppLanguage - Quản lý ngôn ngữ
class AppLanguage with ChangeNotifier {
  Locale _currentLocale = Locale('vi');
  
  void setLanguage(String code) {
    _currentLocale = Locale(code);
    notifyListeners();
  }
}
```

**Setup (main.dart):**
```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => ThemeProvider()),
    ChangeNotifierProvider(create: (_) => AppLanguage()),
    BlocProvider(create: (_) => MovieBloc()),
  ],
  child: const CinemaPulseApp(),
)
```

---

### **3. Domain/Business Logic Layer**

**Trách nhiệm:**
- Xác định entities & models
- Định nghĩa use cases
- Repository interfaces

**Components:**
```
models/
└── movie.dart  # Movie entity

// Use Cases (implicit, có thể tách riêng)
- GetPopularMovies
- SearchMovies
- AddToWatchlist
- RemoveFromWatchlist
- AddReview
```

**Movie Model:**
```dart
class Movie {
  final String id;
  final String title;
  final int year;
  final int durationMinutes;
  final double rating;
  final String posterUrl;
  final String backdropUrl;
  final String synopsis;
  final String trailerUrl;
  final List<String> genres;
  
  // Methods
  Movie copyWith({...});
  Map<String, dynamic> toJson() {...}
  factory Movie.fromJson(Map json) {...}
}
```

---

### **4. Data Access Layer**

**Trách nhiệm:**
- Kết nối API
- Quản lý database
- Caching & persistence

#### **A. API Service (Rest API)**

```dart
class ApiService {
  static const String _baseUrl = 'https://api.themoviedb.org/3';
  static const String _apiKey = '...';
  
  // Fetch popular movies
  static Future<List<Movie>> getPopularMovies({int page = 1}) async {
    final url = Uri.https('api.themoviedb.org', '/3/movie/popular', {
      'api_key': _apiKey,
      'language': 'vi-VN',
      'page': page.toString(),
    });
    
    final response = await http.get(url);
    
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['results'] as List)
        .map((item) => Movie.fromJson(item))
        .toList();
    } else {
      throw Exception('Failed to load movies');
    }
  }
  
  // Search movies
  static Future<List<Movie>> searchMovies(String query) async {...}
  
  // Get video URL
  static Future<String> getVideoUrl(String movieId) async {...}
}
```

**Endpoints:**
- `GET /movie/popular` - Popular movies
- `GET /search/movie?query=` - Search
- `GET /movie/{id}` - Movie details
- `GET /movie/{id}/videos` - Trailers

#### **B. Database Helper (SQLite)**

```dart
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('cinema_pulse.db');
    return _database!;
  }
  
  // CRUD Operations
  
  // Create
  Future<int> insertWatchlist(Movie movie) async {
    final db = await instance.database;
    return await db.insert('watchlist', {...});
  }
  
  // Read
  Future<List<Movie>> getWatchlist() async {
    final db = await instance.database;
    final result = await db.query('watchlist');
    return result.map((row) => Movie.fromJson(row)).toList();
  }
  
  // Update
  Future<int> updateWatchlist(Movie movie) async {
    final db = await instance.database;
    return await db.update('watchlist', {...});
  }
  
  // Delete
  Future<int> removeWatchlist(String movieId) async {
    final db = await instance.database;
    return await db.delete('watchlist', where: 'id = ?', whereArgs: [movieId]);
  }
}
```

**Database Schema:**

```sql
-- Watchlist Table
CREATE TABLE watchlist (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  year INTEGER NOT NULL,
  durationMinutes INTEGER NOT NULL,
  rating REAL NOT NULL,
  posterUrl TEXT NOT NULL,
  backdropUrl TEXT NOT NULL,
  synopsis TEXT NOT NULL,
  trailerUrl TEXT,
  addedAt TEXT NOT NULL
);

-- Custom Reviews Table
CREATE TABLE custom_reviews (
  id TEXT PRIMARY KEY,
  movieId TEXT NOT NULL,
  userName TEXT NOT NULL,
  userAvatarInitials TEXT NOT NULL,
  rating REAL NOT NULL,
  comment TEXT NOT NULL,
  date TEXT NOT NULL
);
```

#### **C. Shared Preferences (Local Storage)**

```dart
// Store theme preference
final prefs = await SharedPreferences.getInstance();
prefs.setBool('isDarkMode', true);

// Retrieve
final isDark = prefs.getBool('isDarkMode') ?? true;
```

#### **D. Firebase Integration**

```dart
// Firebase Auth
FirebaseAuth.instance.signInWithEmailAndPassword(
  email: email,
  password: password,
);

// Firestore (optional sync)
FirebaseFirestore.instance
  .collection('users')
  .doc(uid)
  .set({'watchlist': watchlistIds});
```

---

## 🔄 Data Flow Example

### **Fetch Popular Movies Flow**

```
1. User opens app
   ↓
2. HomeScreen → BlocBuilder<MovieBloc>(
     builder: (context, state) {
       if (state is MovieLoadingState) return LoadingWidget();
       if (state is MovieLoadedState) return MoviesList(state.movies);
     }
   )
   ↓
3. BlocBuilder đăng ký listen MovieBloc
   ↓
4. initState() emit FetchMoviesEvent()
   ↓
5. MovieBloc._onFetchMovies() handler
   ├── emit(MovieLoadingState()) → UI shows loading
   │
   ├── Fetch from Database (SQLite)
   ├── Fetch from API (TMDB)
   │
   └── emit(MovieLoadedState(movies, watchlist)) → UI updates
   ↓
6. BlocBuilder catches new state
   ↓
7. MoviesList widget rebuilt with new data
   ↓
8. User sees populated movie list
```

---

## 🔒 Error Handling

**Layered Error Handling:**

```dart
// 1. API Level
try {
  final response = await http.get(url);
  if (response.statusCode != 200) throw Exception('API Error');
} catch (e) {
  // Log & rethrow
  debugPrint('API Error: $e');
  rethrow;
}

// 2. BLoC Level
try {
  final movies = await ApiService.getPopularMovies();
  emit(MovieLoadedState(movies: movies, watchlist: []));
} catch (e) {
  emit(MovieErrorState('Failed to load: $e'));
}

// 3. UI Level
if (state is MovieErrorState) {
  return ErrorWidget(message: state.message);
}
```

---

## 🧪 Testing Strategy

### **Unit Tests**
```dart
// Test BLoC logic
test('FetchMoviesEvent emits MovieLoadedState', () async {
  // Setup
  // Act
  // Assert
});
```

### **Widget Tests**
```dart
// Test UI rendering
testWidgets('HomeScreen shows movies', (tester) async {
  // Setup
  // Act
  // Assert
});
```

### **Integration Tests**
```dart
// Test full app flow
Future main() async {
  // Connect to app
  // Perform actions
  // Verify results
}
```

---

## 📚 Design Patterns Used

| Pattern | Usage | File |
|---------|-------|------|
| **BLoC** | State management | blocs/movie_bloc.dart |
| **Provider** | Dependency injection | main.dart |
| **Repository** | Data abstraction | services/ |
| **Singleton** | Database instance | DatabaseHelper |
| **Builder** | Widget building | Screens |
| **Consumer** | Listen to Provider | Widgets |
| **Factory** | Object creation | Movie.fromJson() |

---

## 🚀 Scalability Tips

1. **Separate Use Cases**: Tạo separate classes cho từng use case
2. **Repository Interface**: Tạo abstract repository class
3. **Dependency Injection**: Sử dụng get_it package
4. **Testing**: Viết unit tests cho mỗi layer
5. **Monitoring**: Thêm analytics & logging

---

## 📖 References

- [Flutter BLoC Docs](https://bloclibrary.dev/)
- [Clean Architecture](https://resocoder.com/flutter-clean-architecture)
- [Provider Documentation](https://pub.dev/packages/provider)
- [TMDB API](https://www.themoviedb.org/settings/api)
