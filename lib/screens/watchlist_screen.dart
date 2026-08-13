import 'package:flutter/material.dart';
import '../data/mock_movies.dart';
import '../widgets/movie_card.dart';
import 'movie_details_screen.dart';

class WatchlistScreen extends StatelessWidget {
  final Set<String> watchlistIds;
  final Function(String) onToggleWatchlist;

  const WatchlistScreen({
    super.key,
    required this.watchlistIds,
    required this.onToggleWatchlist,
  });

  @override
  Widget build(BuildContext context) {
    final watchlistedMovies = MOCK_MOVIES.where((m) => watchlistIds.contains(m.id)).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF131313),
      appBar: AppBar(
        backgroundColor: const Color(0xFF131313),
        elevation: 0,
        title: Text('My Watchlist (${watchlistedMovies.length})', style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: watchlistedMovies.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.bookmark_border, size: 64, color: Colors.white24),
                  SizedBox(height: 16),
                  Text('Your watchlist is empty', style: TextStyle(color: Colors.white54, fontSize: 16)),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: watchlistedMovies.length,
              itemBuilder: (context, index) {
                final movie = watchlistedMovies[index];
                return MovieCard(
                  movie: movie,
                  isWatchlisted: true,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MovieDetailsScreen(
                        movie: movie,
                        isWatchlisted: true,
                        onToggleWatchlist: () => onToggleWatchlist(movie.id),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}