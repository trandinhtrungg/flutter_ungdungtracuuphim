import 'dart:async';
import 'package:flutter/material.dart';
import '../models/movie.dart';
import 'write_review_screen.dart';

class MovieDetailsScreen extends StatefulWidget {
  final Movie movie;
  final bool isWatchlisted;
  final VoidCallback onToggleWatchlist;

  const MovieDetailsScreen({
    super.key,
    required this.movie,
    required this.isWatchlisted,
    required this.onToggleWatchlist,
  });

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  late Movie _currentMovie;

  @override
  void initState() {
    super.initState();
    _currentMovie = widget.movie;
  }

  void _openTrailerModal(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (ctx) => TrailerPlayerDialog(movie: _currentMovie),
    );
  }

  @override
  Widget build(BuildContext context) {
    final castList = _currentMovie.cast.isNotEmpty
        ? _currentMovie.cast
        : [
            CastMember(id: 'c1', name: 'Elias Thorne', role: 'Detective Vane', avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300'),
            CastMember(id: 'c2', name: 'Sora Vance', role: 'The Echo', avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300'),
            CastMember(id: 'c3', name: 'Arthur Black', role: 'Director', avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=300'),
            CastMember(id: 'c4', name: 'Mira Khol', role: 'Tech Analyst', avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=300'),
            CastMember(id: 'c5', name: 'Leonid S.', role: 'Enforcer', avatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=300'),
          ];

    final reviewList = _currentMovie.reviews.isNotEmpty
        ? _currentMovie.reviews
        : [
            Review(
              id: 'r1',
              userName: 'John Doe',
              userAvatarInitials: 'JD',
              rating: 5.0,
              comment: 'A visual masterpiece. The world-building is second to none, and the score absolutely pulls you in. Highly recommended for any sci-fi fan.',
              date: '2 days ago',
            ),
          ];

    return Scaffold(
      backgroundColor: const Color(0xFF131313),
      body: CustomScrollView(
        slivers: [
          // Banner đĩa xem trailer ở đầu
          SliverAppBar(
            expandedHeight: 340,
            pinned: true,
            backgroundColor: const Color(0xFF131313),
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: Colors.black54,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundColor: Colors.black54,
                  child: IconButton(
                    icon: Icon(
                      widget.isWatchlisted ? Icons.bookmark : Icons.bookmark_border,
                      color: widget.isWatchlisted ? const Color(0xFFE50914) : Colors.white,
                      size: 20,
                    ),
                    onPressed: widget.onToggleWatchlist,
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    _currentMovie.backdropUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: const Color(0xFF1C1B1B),
                      child: const Center(
                        child: Icon(Icons.movie_creation_outlined, size: 64, color: Colors.white24),
                      ),
                    ),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black54, Colors.transparent, Color(0xFF131313)],
                        stops: [0.0, 0.5, 1.0],
                      ),
                    ),
                  ),
                  Center(
                    child: GestureDetector(
                      onTap: () => _openTrailerModal(context),
                      child: Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.6), blurRadius: 16, spreadRadius: 3),
                          ],
                        ),
                        child: const Icon(Icons.play_arrow_rounded, color: Color(0xFFE50914), size: 40),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Nội dung chi tiết
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _currentMovie.title.toUpperCase(),
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 0.5, height: 1.2),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('${_currentMovie.year}', style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w600)),
                      const Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('•', style: TextStyle(color: Colors.white38))),
                      Text('${_currentMovie.durationMinutes} MIN', style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w600)),
                      const Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('•', style: TextStyle(color: Colors.white38))),
                      const Icon(Icons.star, color: Color(0xFFFFDB3C), size: 16),
                      const SizedBox(width: 4),
                      Text('${_currentMovie.rating}', style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Nút Watch Trailer & Add Watchlist
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE50914),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          onPressed: () => _openTrailerModal(context),
                          icon: const Icon(Icons.play_circle_fill, size: 20),
                          label: const Text('WATCH TRAILER', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 0.5)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            backgroundColor: const Color(0xFF1E1E1E),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: const BorderSide(color: Colors.white24),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          onPressed: widget.onToggleWatchlist,
                          icon: Icon(
                            widget.isWatchlisted ? Icons.bookmark : Icons.bookmark_border,
                            size: 20,
                            color: widget.isWatchlisted ? const Color(0xFFE50914) : Colors.white,
                          ),
                          label: Text(
                            widget.isWatchlisted ? 'WATCHLISTED' : 'ADD TO WATCHLIST',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 0.5),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),

                  // Synopsis
                  const Text('Synopsis', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFE50914))),
                  const SizedBox(height: 10),
                  Text(_currentMovie.synopsis, style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.6)),
                  const SizedBox(height: 28),

                  // Cast & Crew
                  const Text('Cast & Crew', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFE50914))),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 110,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: castList.length,
                      itemBuilder: (context, index) {
                        final cast = castList[index];
                        return Container(
                          width: 85,
                          margin: const EdgeInsets.only(right: 14),
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 28,
                                backgroundColor: const Color(0xFF1E1E1E),
                                backgroundImage: NetworkImage(cast.avatarUrl),
                                onBackgroundImageError: (_, __) {},
                              ),
                              const SizedBox(height: 8),
                              Text(cast.name, maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 2),
                              Text(cast.role, maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white54, fontSize: 10)),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Reviews
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Reviews', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFE50914))),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFFE50914)),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => WriteReviewScreen(
                                movie: _currentMovie,
                                onAddReview: (newReview) {
                                  setState(() {
                                    _currentMovie.reviews.insert(0, newReview);
                                  });
                                },
                              ),
                            ),
                          );
                        },
                        child: const Text('Write Review', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text('${_currentMovie.rating}', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: List.generate(
                              5,
                              (i) => Icon(i < _currentMovie.rating.floor() ? Icons.star : Icons.star_half, color: const Color(0xFFFFDB3C), size: 16),
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text('From 1.2k users', style: TextStyle(color: Colors.white54, fontSize: 11)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Card Review
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: reviewList.length,
                    itemBuilder: (context, index) {
                      final rev = reviewList[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E1E1E),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white.withOpacity(0.05)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 16,
                                      backgroundColor: const Color(0xFFE50914),
                                      child: Text(rev.userAvatarInitials, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(rev.userName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                                  ],
                                ),
                                Row(
                                  children: List.generate(
                                    5,
                                    (i) => Icon(i < rev.rating ? Icons.star : Icons.star_border, color: const Color(0xFFFFDB3C), size: 14),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text('"${rev.comment}"', style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4, fontStyle: FontStyle.italic)),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= TRAILER PLAYER DIALOG (KHÔNG BỊ LỖI OVERFLOW & 404) =================
class TrailerPlayerDialog extends StatefulWidget {
  final Movie movie;

  const TrailerPlayerDialog({super.key, required this.movie});

  @override
  State<TrailerPlayerDialog> createState() => _TrailerPlayerDialogState();
}

class _TrailerPlayerDialogState extends State<TrailerPlayerDialog> {
  bool _isPlaying = true;
  double _progressSeconds = 0.0;
  final double _totalDurationSeconds = 145.0; // 2 phút 25 giây
  Timer? _playbackTimer;
  bool _isMuted = false;

  @override
  void initState() {
    super.initState();
    _startPlaybackTimer();
  }

  void _startPlaybackTimer() {
    _playbackTimer?.cancel();
    _playbackTimer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      if (!mounted) return;
      if (_isPlaying) {
        setState(() {
          _progressSeconds += 0.5;
          if (_progressSeconds >= _totalDurationSeconds) {
            _progressSeconds = _totalDurationSeconds;
            _isPlaying = false;
          }
        });
      }
    });
  }

  void _togglePlay() {
    setState(() {
      if (_progressSeconds >= _totalDurationSeconds) {
        _progressSeconds = 0;
      }
      _isPlaying = !_isPlaying;
    });
  }

  String _formatTime(double sec) {
    final int minutes = (sec / 60).floor();
    final int seconds = (sec % 60).floor();
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _playbackTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF0F0F0F),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Colors.white12),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 650,
          maxHeight: 520,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Khung Video Player
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Ảnh Backdrop nền Video với cơ chế Fallback chống 404
                    Image.network(
                      widget.movie.backdropUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: const Color(0xFF1F1F1F),
                        child: const Center(
                          child: Icon(Icons.movie_rounded, size: 64, color: Colors.white24),
                        ),
                      ),
                    ),

                    // Lớp tối nhẹ
                    Container(
                      color: Colors.black.withOpacity(0.4),
                    ),

                    // Nút Play/Pause ở chính giữa màn hình
                    Center(
                      child: GestureDetector(
                        onTap: _togglePlay,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE50914).withOpacity(0.9),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.6), blurRadius: 16, spreadRadius: 2),
                            ],
                          ),
                          child: Icon(
                            _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                      ),
                    ),

                    // Huy hiệu HD & Live Trailer
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE50914),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.fiber_manual_record, size: 10, color: Colors.white),
                            SizedBox(width: 4),
                            Text('OFFICIAL TRAILER HD', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),

                    // Nút Tắt (Close) ở góc phải video
                    Positioned(
                      top: 8,
                      right: 8,
                      child: IconButton(
                        style: IconButton.styleFrom(backgroundColor: Colors.black54),
                        icon: const Icon(Icons.close, color: Colors.white, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ],
                ),
              ),

              // Thanh điều khiển Video (Scrubber, Play/Pause, Thời gian, Volume)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                color: const Color(0xFF181818),
                child: Column(
                  children: [
                    // Slider tiến độ phát video
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 4,
                        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                        activeTrackColor: const Color(0xFFE50914),
                        inactiveTrackColor: Colors.white24,
                        thumbColor: const Color(0xFFE50914),
                        overlayColor: const Color(0x33E50914),
                      ),
                      child: Slider(
                        value: _progressSeconds.clamp(0.0, _totalDurationSeconds),
                        min: 0.0,
                        max: _totalDurationSeconds,
                        onChanged: (val) {
                          setState(() {
                            _progressSeconds = val;
                          });
                        },
                      ),
                    ),

                    // Các nút điều khiển phía dưới thanh trượt
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white),
                              onPressed: _togglePlay,
                            ),
                            IconButton(
                              icon: const Icon(Icons.replay_10_rounded, color: Colors.white70),
                              onPressed: () {
                                setState(() {
                                  _progressSeconds = (_progressSeconds - 10).clamp(0.0, _totalDurationSeconds);
                                });
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.forward_10_rounded, color: Colors.white70),
                              onPressed: () {
                                setState(() {
                                  _progressSeconds = (_progressSeconds + 10).clamp(0.0, _totalDurationSeconds);
                                });
                              },
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${_formatTime(_progressSeconds)} / ${_formatTime(_totalDurationSeconds)}',
                              style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(_isMuted ? Icons.volume_off_rounded : Icons.volume_up_rounded, color: Colors.white70),
                              onPressed: () {
                                setState(() {
                                  _isMuted = !_isMuted;
                                });
                              },
                            ),
                            TextButton(
                              style: TextButton.styleFrom(foregroundColor: const Color(0xFFE50914)),
                              onPressed: () => Navigator.pop(context),
                              child: const Text('ĐÓNG', style: TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Thông tin phim ngắn dưới trình phát
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.movie.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${widget.movie.genres.join(", ")} • ${widget.movie.year}',
                            style: const TextStyle(color: Colors.white54, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}