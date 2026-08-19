import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:chewie/chewie.dart';

import '../models/movie.dart';
import '../services/api_service.dart';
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
  late bool _isWatchlisted;

  @override
  void initState() {
    super.initState();
    _currentMovie = widget.movie;
    _isWatchlisted = widget.isWatchlisted;
  }

  @override
  void didUpdateWidget(covariant MovieDetailsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isWatchlisted != widget.isWatchlisted) {
      _isWatchlisted = widget.isWatchlisted;
    }
  }

  void _toggleWatchlist() {
    setState(() {
      _isWatchlisted = !_isWatchlisted;
    });
    widget.onToggleWatchlist();
  }

  void _openTrailerModal(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (ctx) => Mp4TrailerPlayerDialog(movie: _currentMovie),
    );
  }

  @override
  Widget build(BuildContext context) {
    final castList = _currentMovie.cast.isNotEmpty
        ? _currentMovie.cast
        : [
            CastMember(
              id: 'c1',
              name: 'Elias Thorne',
              role: 'Detective Vane',
              avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300',
            ),
            CastMember(
              id: 'c2',
              name: 'Sora Vance',
              role: 'The Echo',
              avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300',
            ),
          ];

    final reviewList = _currentMovie.reviews.isNotEmpty
        ? _currentMovie.reviews
        : [
            Review(
              id: 'r1',
              userName: 'John Doe',
              userAvatarInitials: 'JD',
              rating: 5.0,
              comment: 'A visual masterpiece. Highly recommended for any cinema fan.',
              date: '2 days ago',
            ),
          ];

    return Scaffold(
      backgroundColor: const Color(0xFF131313),
      body: CustomScrollView(
        slivers: [
          // Banner xem trailer ở đầu trang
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
                      _isWatchlisted ? Icons.bookmark : Icons.bookmark_border,
                      color: _isWatchlisted ? const Color(0xFFE50914) : Colors.white,
                      size: 20,
                    ),
                    onPressed: _toggleWatchlist,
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

          // Chi tiết phim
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

                  // Nút Watch Trailer & Watchlist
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
                          onPressed: _toggleWatchlist,
                          icon: Icon(
                            _isWatchlisted ? Icons.bookmark : Icons.bookmark_border,
                            size: 20,
                            color: _isWatchlisted ? const Color(0xFFE50914) : Colors.white,
                          ),
                          label: Text(
                            _isWatchlisted ? 'WATCHLISTED' : 'ADD TO WATCHLIST',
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

                  // Review Cards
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

class Mp4TrailerPlayerDialog extends StatefulWidget {
  final Movie movie;

  const Mp4TrailerPlayerDialog({super.key, required this.movie});

  @override
  State<Mp4TrailerPlayerDialog> createState() => _Mp4TrailerPlayerDialogState();
}

class _Mp4TrailerPlayerDialogState extends State<Mp4TrailerPlayerDialog> {
  VideoPlayerController? _mp4Controller;
  ChewieController? _chewieController; // Đã thêm Chewie Controller
  YoutubePlayerController? _youtubeController;

  bool _isYoutube = false;
  bool _isInitialized = false;
  bool _hasError = false;
  String _sourceStatus = 'Đang tải Trailer...';

  @override
  void initState() {
    super.initState();
    _loadTrailer();
  }

  void _loadTrailer() async {
    try {
      setState(() {
        _sourceStatus = 'Đang kiểm tra nguồn Trailer...';
      });

      // BƯỚC 1: ƯU TIÊN KẾT NỐI TMDB API ĐỂ LẤY YOUTUBE TRAILER
      final String cleanId = widget.movie.id.replaceAll('tmdb_', '').replaceAll('api_', '').replaceAll('m', '');
      final int? numericId = int.tryParse(cleanId);
      String? youtubeKey;

      if (numericId != null && numericId > 0) {
        youtubeKey = await ApiService.getYoutubeTrailerKey(numericId);
      }

      // Nếu tìm thấy YouTube Key -> Khởi tạo Youtube Player
      if (youtubeKey != null && youtubeKey.isNotEmpty) {
        _youtubeController = YoutubePlayerController(
          initialVideoId: youtubeKey,
          flags: const YoutubePlayerFlags(
            autoPlay: true,
            mute: false,
            enableCaption: true,
            showLiveFullscreenButton: true,
          ),
        );

        if (mounted) {
          setState(() {
            _isYoutube = true;
            _isInitialized = true;
            _sourceStatus = 'YouTube Official Trailer (TMDB API)';
          });
        }
        return; // Thoát hàm luôn, không cần chạy xuống MP4 nữa
      }

      // BƯỚC 2: NẾU KHÔNG CÓ YOUTUBE -> FALLBACK SANG DÙNG LINK MP4 TĨNH (DỰ PHÒNG)
      final String rawPath = widget.movie.trailerUrl ?? '';
      if (rawPath.isNotEmpty) {
        setState(() {
          _isYoutube = false;
          _sourceStatus = rawPath.startsWith('http') ? 'Online MP4 Stream (Dự phòng)' : 'Offline MP4 Asset';
        });

        _mp4Controller = rawPath.startsWith('http')
            ? VideoPlayerController.networkUrl(Uri.parse(rawPath))
            : VideoPlayerController.asset(rawPath);

        await _mp4Controller!.initialize();

        _chewieController = ChewieController(
          videoPlayerController: _mp4Controller!,
          autoPlay: true,
          looping: false,
          allowFullScreen: true,
          materialProgressColors: ChewieProgressColors(
            playedColor: const Color(0xFFE50914),
            handleColor: const Color(0xFFE50914),
            backgroundColor: Colors.white24,
            bufferedColor: Colors.white54,
          ),
        );

        if (mounted) {
          setState(() => _isInitialized = true);
        }
        return;
      }

      // Nếu cả YouTube lẫn MP4 đều không có
      throw Exception('Không tìm thấy nguồn trailer hợp lệ');

    } catch (e) {
      debugPrint("Lỗi tải video trailer: $e");
      if (mounted) {
        setState(() => _hasError = true);
      }
    }
  }

  @override
  void dispose() {
    _mp4Controller?.dispose();
    _chewieController?.dispose();
    _youtubeController?.dispose();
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
        constraints: const BoxConstraints(maxWidth: 680, maxHeight: 560),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                color: const Color(0xFF1E1E1E),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE50914),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        _isYoutube ? Icons.play_circle_fill_rounded : Icons.folder_special_rounded,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.movie.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                          Text(
                            _sourceStatus,
                            style: const TextStyle(color: Colors.white54, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white70, size: 20),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),

              // KHUNG PHÁT VIDEO ĐÃ CÓ UI CHEWIE HOẶC YOUTUBE
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Container(
                  color: Colors.black,
                  child: _isInitialized
                      ? (_isYoutube && _youtubeController != null
                          ? YoutubePlayer(
                              controller: _youtubeController!,
                              showVideoProgressIndicator: true,
                              progressIndicatorColor: const Color(0xFFE50914),
                              progressColors: const ProgressBarColors(
                                playedColor: Color(0xFFE50914),
                                handleColor: Color(0xFFE50914),
                              ),
                            )
                          : (_chewieController != null
                              ? Chewie(controller: _chewieController!)
                              : const SizedBox.shrink()))
                      : (_hasError
                          ? Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.error_outline, color: Color(0xFFE50914), size: 40),
                                  const SizedBox(height: 8),
                                  const Text('Không thể tải trailer lúc này', style: TextStyle(color: Colors.white70)),
                                  const SizedBox(height: 8),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE50914)),
                                    onPressed: () {
                                      setState(() {
                                        _hasError = false;
                                        _isInitialized = false;
                                      });
                                      _loadTrailer();
                                    },
                                    child: const Text('Thử lại', style: TextStyle(color: Colors.white)),
                                  ),
                                ],
                              ),
                            )
                          : Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const CircularProgressIndicator(color: Color(0xFFE50914)),
                                  const SizedBox(height: 12),
                                  Text(_sourceStatus, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                                ],
                              ),
                            )),
                ),
              ),

              // Footer
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: const Color(0xFF181818),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Hỗ trợ tua tiến/lùi & phóng to toàn màn hình',
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(foregroundColor: const Color(0xFFE50914)),
                      onPressed: () => Navigator.pop(context),
                      child: const Text('ĐÓNG', style: TextStyle(fontWeight: FontWeight.bold)),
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