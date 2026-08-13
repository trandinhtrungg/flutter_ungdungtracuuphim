import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../widgets/trailer_player_dialog.dart';

class MovieDetailsScreen extends StatelessWidget {
  final Movie movie;
  final bool isWatchlisted;
  final VoidCallback onToggleWatchlist;

  const MovieDetailsScreen({
    super.key,
    required this.movie,
    required this.isWatchlisted,
    required this.onToggleWatchlist,
  });

  void _openTrailerPlayer(BuildContext context, {String title = 'Official Trailer'}) {
    showDialog(
      context: context,
      builder: (_) => TrailerPlayerDialog(
        movie: movie,
        trailerTitle: title,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final trailers = [
      {'title': 'Official Main Trailer', 'duration': '2:15', 'type': 'Trailer'},
      {'title': 'Final Teaser Clip', 'duration': '1:05', 'type': 'Teaser'},
      {'title': 'Behind The Scenes & Cast', 'duration': '3:40', 'type': 'Featurette'},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF131313),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          movie.title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFFE50914)),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isWatchlisted ? Icons.bookmark : Icons.bookmark_border,
              color: isWatchlisted ? const Color(0xFFE50914) : Colors.white,
            ),
            onPressed: onToggleWatchlist,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: 260,
                  width: double.infinity,
                  child: Image.network(movie.backdropUrl, fit: BoxFit.cover),
                ),
                GestureDetector(
                  onTap: () => _openTrailerPlayer(context, title: 'Official Main Trailer'),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE50914).withOpacity(0.9),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.play_arrow, color: Colors.white, size: 36),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(movie.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('${movie.year}', style: const TextStyle(color: Colors.white60)),
                      const SizedBox(width: 12),
                      Text('${movie.durationMinutes} MIN', style: const TextStyle(color: Colors.white60)),
                      const SizedBox(width: 12),
                      const Icon(Icons.star, color: Color(0xFFFFDB3C), size: 16),
                      Text(' ${movie.rating}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE50914),
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () => _openTrailerPlayer(context, title: 'Official Main Trailer'),
                    icon: const Icon(Icons.play_circle_fill, color: Colors.white),
                    label: const Text('WATCH TRAILER', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 20),
                  const Text('Synopsis', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFE50914))),
                  const SizedBox(height: 8),
                  Text(movie.synopsis, style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.5)),
                  
                  const SizedBox(height: 24),
                  Row(
                    children: const [
                      Icon(Icons.video_library_rounded, color: Color(0xFFE50914), size: 20),
                      SizedBox(width: 8),
                      Text('Trailers & Clips', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...trailers.map((t) => Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C1B1B),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      leading: Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.network(
                              movie.backdropUrl,
                              width: 70,
                              height: 48,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Color(0xFFE50914),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.play_arrow, color: Colors.white, size: 14),
                          ),
                        ],
                      ),
                      title: Text(
                        t['title']!,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14),
                      ),
                      subtitle: Text(
                        '${t['type']} • ${t['duration']}',
                        style: const TextStyle(color: Colors.white54, fontSize: 12),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white38, size: 14),
                      onTap: () => _openTrailerPlayer(context, title: t['title']!),
                    ),
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}