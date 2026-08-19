import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/movie.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('cinema_pulse.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    // Bảng Watchlist (Lưu phim yêu thích)
    await db.execute('''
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
      )
    ''');

    // Bảng Reviews (Lưu đánh giá CRUD)
    await db.execute('''
      CREATE TABLE custom_reviews (
        id TEXT PRIMARY KEY,
        movieId TEXT NOT NULL,
        userName TEXT NOT NULL,
        userAvatarInitials TEXT NOT NULL,
        rating REAL NOT NULL,
        comment TEXT NOT NULL,
        date TEXT NOT NULL
      )
    ''');
  }

  // ================= CRUD CHO WATCHLIST =================
  // 1. Create (Thêm phim vào watchlist)
  Future<int> insertWatchlist(Movie movie) async {
    final db = await instance.database;
    return await db.insert(
      'watchlist',
      {
        'id': movie.id,
        'title': movie.title,
        'year': movie.year,
        'durationMinutes': movie.durationMinutes,
        'rating': movie.rating,
        'posterUrl': movie.posterUrl,
        'backdropUrl': movie.backdropUrl,
        'synopsis': movie.synopsis,
        'trailerUrl': movie.trailerUrl,
        'addedAt': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // 2. Read (Lấy tất cả phim trong watchlist)
  Future<List<Movie>> getWatchlist() async {
    final db = await instance.database;
    final maps = await db.query('watchlist', orderBy: 'addedAt DESC');

    if (maps.isEmpty) return [];

    return maps.map((json) => Movie(
      id: json['id'] as String,
      title: json['title'] as String,
      year: json['year'] as int,
      durationMinutes: json['durationMinutes'] as int,
      rating: (json['rating'] as num).toDouble(),
      genres: ['Action', 'Drama'],
      posterUrl: json['posterUrl'] as String,
      backdropUrl: json['backdropUrl'] as String,
      synopsis: json['synopsis'] as String,
      trailerUrl: json['trailerUrl'] as String? ?? 'assets/videos/endgame.mp4',
       cast: const [],       
      reviews: const [],    
    )).toList();
  }

  // 3. Delete (Xóa phim khỏi watchlist)
  Future<int> removeWatchlist(String movieId) async {
    final db = await instance.database;
    return await db.delete(
      'watchlist',
      where: 'id = ?',
      whereArgs: [movieId],
    );
  }

  // 4. Kiểm tra phim có trong Watchlist không
  Future<bool> isInWatchlist(String movieId) async {
    final db = await instance.database;
    final maps = await db.query(
      'watchlist',
      where: 'id = ?',
      whereArgs: [movieId],
    );
    return maps.isNotEmpty;
  }
}