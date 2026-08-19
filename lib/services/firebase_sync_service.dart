import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../models/movie.dart';

class FirebaseSyncService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  static User? get currentUser => _auth.currentUser;

  // 1. Đồng bộ Watchlist lên Cloud Firestore
  static Future<void> syncWatchlistToCloud(List<Movie> watchlist) async {
    final user = _auth.currentUser;
    if (user == null) return;

    try {
      final batch = _firestore.batch();
final userWatchlistRef = _firestore.collection('users').doc(user.uid).collection('watchlist');

      for (var movie in watchlist) {
        final docRef = userWatchlistRef.doc(movie.id);
        batch.set(docRef, {
          'id': movie.id,
          'title': movie.title,
          'year': movie.year,
          'rating': movie.rating,
          'posterUrl': movie.posterUrl,
          'synopsis': movie.synopsis,
          'syncedAt': FieldValue.serverTimestamp(),
        });
      }
      await batch.commit();
      debugPrint("☁️ Đã đồng bộ ${watchlist.length} phim lên Firebase Cloud!");
    } catch (e) {
      debugPrint("Lỗi đồng bộ Firebase: $e");
    }
  }

  // 2. Kéo Watchlist từ Cloud về khi đăng nhập máy mới
  static Future<List<String>> fetchWatchlistIdsFromCloud() async {
    final user = _auth.currentUser;
    if (user == null) return [];

    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('watchlist')
          .get();

      return snapshot.docs.map((doc) => doc.id).toList();
    } catch (e) {
      debugPrint("Lỗi tải từ Firebase: $e");
      return [];
    }
  }
}
