import 'package:flutter/material.dart';
import '../data/mock_movies.dart';
import '../widgets/movie_card.dart';
import 'movie_details_screen.dart';

class HomeScreen extends StatelessWidget {
  final Set<String> watchlistIds;
  final Function(String) onToggleWatchlist;

  const HomeScreen({
    super.key,
    required this.watchlistIds,
    required this.onToggleWatchlist,
  });

  @override
  Widget build(BuildContext context) {
    final heroMovie = MOCK_MOVIES.firstWhere((m) => m.featured, orElse: () => MOCK_MOVIES.first);
    final nowPlaying = MOCK_MOVIES.where((m) => m.nowPlaying).toList();
    final popular = MOCK_MOVIES.where((m) => m.popularThisWeek).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF131313),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Banner
            Stack(
              children: [
                SizedBox(
                  height: 440,
                  width: double.infinity,
                  child: Image.network(heroMovie.backdropUrl, fit: BoxFit.cover),
                ),
                Container(
                  height: 440,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0xFF131313)],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 24,
                  left: 16,
                  right: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        children: heroMovie.genres
                            .map((g) => Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(g, style: const TextStyle(fontSize: 11, color: Colors.white)),
                                ))
                            .toList(),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        heroMovie.title,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE50914),
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => MovieDetailsScreen(
                                    movie: heroMovie,
                                    isWatchlisted: watchlistIds.contains(heroMovie.id),
                                    onToggleWatchlist: () => onToggleWatchlist(heroMovie.id),
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.play_arrow, color: Colors.white),
                            label: const Text('Play Now', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(width: 12),
                          IconButton(
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.white10,
                            ),
                            icon: Icon(
                              watchlistIds.contains(heroMovie.id) ? Icons.bookmark : Icons.bookmark_border,
                              color: watchlistIds.contains(heroMovie.id) ? const Color(0xFFE50914) : Colors.white,
                            ),
                            onPressed: () => onToggleWatchlist(heroMovie.id),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Now Playing
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                'Now Playing',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            SizedBox(
              height: 230,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: nowPlaying.length,
                itemBuilder: (context, index) {
                  final movie = nowPlaying[index];
                  return Container(
                    width: 135,
                    margin: const EdgeInsets.only(right: 12),
                    child: MovieCard(
                      movie: movie,
                      isWatchlisted: watchlistIds.contains(movie.id),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MovieDetailsScreen(
                            movie: movie,
                            isWatchlisted: watchlistIds.contains(movie.id),
                            onToggleWatchlist: () => onToggleWatchlist(movie.id),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Popular This Week
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Popular This Week',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: popular.length,
              itemBuilder: (context, index) {
                final movie = popular[index];
                return MovieCard(
                  movie: movie,
                  isWatchlisted: watchlistIds.contains(movie.id),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MovieDetailsScreen(
                        movie: movie,
                        isWatchlisted: watchlistIds.contains(movie.id),
                        onToggleWatchlist: () => onToggleWatchlist(movie.id),
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}