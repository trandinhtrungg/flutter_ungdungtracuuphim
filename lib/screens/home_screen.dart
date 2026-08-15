import 'dart:async';
import 'package:flutter/material.dart';

import '../data/mock_movies.dart';
import '../models/movie.dart';
import '../widgets/movie_card.dart';
import 'movie_details_screen.dart';

class HomeScreen extends StatefulWidget {
  final Set<String> watchlistIds;
  final Function(String) onToggleWatchlist;

  const HomeScreen({
    super.key,
    required this.watchlistIds,
    required this.onToggleWatchlist,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late PageController _pageController;

  int _currentPage = 0;
  Timer? _autoSlideTimer;

  late List<Movie> _heroMovies;

  // Thể loại đang chọn
  String _selectedGenre = 'All';

  // Danh sách phim sau khi lọc
  List<Movie> _filteredMovies = [];

  // Danh sách thể loại
  final List<String> _genres = [
    'All',
    'Action',
    'Drama',
    'Sci-Fi',
    'Thriller',
    'Documentary',
    'Animation',
  ];

  @override
  void initState() {
    super.initState();

    _pageController = PageController();

    // ================= HERO MOVIES =================

    _heroMovies = MOCK_MOVIES
        .where(
          (movie) =>
              movie.featured ||
              movie.popularThisWeek ||
              movie.nowPlaying,
        )
        .take(6)
        .toList();

    if (_heroMovies.isEmpty) {
      _heroMovies = MOCK_MOVIES.take(5).toList();
    }

    // Danh sách ban đầu
    _filteredMovies = List.from(MOCK_MOVIES);

    // Tự động chuyển banner
    _startAutoSlide();
  }

  // =========================================================
  // AUTO SLIDE
  // =========================================================

  void _startAutoSlide() {
    _autoSlideTimer?.cancel();

    _autoSlideTimer = Timer.periodic(
      const Duration(seconds: 4),
      (timer) {
        if (!mounted || _heroMovies.isEmpty) return;

        final nextPage =
            (_currentPage + 1) % _heroMovies.length;

        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeInOutCubic,
        );
      },
    );
  }

  // =========================================================
  // FILTER GENRE
  // =========================================================

  void _filterByGenre(String genre) {
    setState(() {
      _selectedGenre = genre;

      if (genre == 'All') {
        _filteredMovies = List.from(MOCK_MOVIES);
      } else {
        _filteredMovies = MOCK_MOVIES.where(
          (movie) => movie.genres.any(
            (g) => g.toLowerCase() == genre.toLowerCase(),
          ),
        ).toList();
      }
    });
  }

  // =========================================================
  // MOVIE DETAILS
  // =========================================================

  void _openMovieDetails(Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MovieDetailsScreen(
          movie: movie,
          isWatchlisted:
              widget.watchlistIds.contains(movie.id),
          onToggleWatchlist: () =>
              widget.onToggleWatchlist(movie.id),
        ),
      ),
    );
  }

  // =========================================================
  // SEARCH
  // =========================================================

  void _showSearchDialog() {
    final TextEditingController controller =
        TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        List<Movie> results = [];

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: const Color(0xFF1C1C1C),
              title: const Text(
                'Search Movies',
                style: TextStyle(color: Colors.white),
              ),
              content: SizedBox(
                width: 450,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: controller,
                      autofocus: true,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Enter movie name...',
                        hintStyle: const TextStyle(
                          color: Colors.white54,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Colors.red,
                        ),
                        filled: true,
                        fillColor: const Color(0xFF2A2A2A),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: (value) {
                        final query = value.toLowerCase();

                        setDialogState(() {
                          results = MOCK_MOVIES.where(
                            (movie) => movie.title
                                .toLowerCase()
                                .contains(query),
                          ).toList();
                        });
                      },
                    ),

                    const SizedBox(height: 16),

                    if (controller.text.isNotEmpty)
                      SizedBox(
                        height: 250,
                        child: results.isEmpty
                            ? const Center(
                                child: Text(
                                  'No movies found',
                                  style: TextStyle(
                                    color: Colors.white54,
                                  ),
                                ),
                              )
                            : ListView.builder(
                                itemCount: results.length,
                                itemBuilder:
                                    (context, index) {
                                  final movie =
                                      results[index];

                                  return ListTile(
                                    leading:
                                        ClipRRect(
                                      borderRadius:
                                          BorderRadius
                                              .circular(6),
                                      child: Image.network(
                                        movie.posterUrl,
                                        width: 45,
                                        height: 65,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (
                                          context,
                                          error,
                                          stackTrace,
                                        ) {
                                          return Container(
                                            width: 45,
                                            height: 65,
                                            color:
                                                Colors.grey,
                                            child:
                                                const Icon(
                                              Icons.movie,
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                    title: Text(
                                      movie.title,
                                      style:
                                          const TextStyle(
                                        color: Colors.white,
                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),
                                    subtitle: Text(
                                      '${movie.year} • ⭐ ${movie.rating}',
                                      style:
                                          const TextStyle(
                                        color:
                                            Colors.white54,
                                      ),
                                    ),
                                    onTap: () {
                                      Navigator.pop(
                                        dialogContext,
                                      );

                                      _openMovieDetails(
                                        movie,
                                      );
                                    },
                                  );
                                },
                              ),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // =========================================================
  // NOTIFICATION
  // =========================================================

  void _showNotifications() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1C1C1C),
          title: const Row(
            children: [
              Icon(
                Icons.notifications,
                color: Colors.red,
              ),
              SizedBox(width: 8),
              Text(
                'Notifications',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(
                  Icons.movie,
                  color: Colors.red,
                ),
                title: Text(
                  'New movie added',
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  'Check out the latest movies now.',
                  style: TextStyle(color: Colors.white54),
                ),
              ),
              Divider(color: Colors.white12),
              ListTile(
                leading: Icon(
                  Icons.local_fire_department,
                  color: Colors.orange,
                ),
                title: Text(
                  'Popular this week',
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  'Discover movies everyone is watching.',
                  style: TextStyle(color: Colors.white54),
                ),
              ),
              Divider(color: Colors.white12),
              ListTile(
                leading: Icon(
                  Icons.star,
                  color: Colors.yellow,
                ),
                title: Text(
                  'Recommended for you',
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  'We found movies you might like.',
                  style: TextStyle(color: Colors.white54),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Close',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  // =========================================================
  // DRAWER MENU
  // =========================================================

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: const Color(0xFF181818),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30),

            const Icon(
              Icons.movie_filter,
              color: Colors.red,
              size: 55,
            ),

            const SizedBox(height: 10),

            const Text(
              'CINEPHILE',
              style: TextStyle(
                color: Colors.red,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            const Divider(
              color: Colors.white12,
            ),

            ListTile(
              leading: const Icon(
                Icons.home,
                color: Colors.white,
              ),
              title: const Text(
                'Home',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(
                Icons.search,
                color: Colors.white,
              ),
              title: const Text(
                'Search',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                _showSearchDialog();
              },
            ),

            ListTile(
              leading: const Icon(
                Icons.bookmark,
                color: Colors.white,
              ),
              title: const Text(
                'My Watchlist',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(
                Icons.notifications,
                color: Colors.white,
              ),
              title: const Text(
                'Notifications',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                _showNotifications();
              },
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // DISPOSE
  // =========================================================

  @override
  void dispose() {
    _autoSlideTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    final nowPlaying = _filteredMovies
        .where((movie) => movie.nowPlaying)
        .toList();

    final popular = _filteredMovies
        .where((movie) => movie.popularThisWeek)
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFF131313),

      // =====================================================
      // DRAWER
      // =====================================================

      drawer: _buildDrawer(),

      // =====================================================
      // APP BAR
      // =====================================================

      appBar: AppBar(
        backgroundColor: const Color(0xFF18171B),
        elevation: 0,

        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(
                Icons.menu,
                color: Colors.red,
              ),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),

        title: const Text(
          'CINEPHILE',
          style: TextStyle(
            color: Colors.red,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          // SEARCH
          IconButton(
            icon: const Icon(
              Icons.search,
              color: Colors.red,
            ),
            onPressed: _showSearchDialog,
          ),

          // NOTIFICATION
          IconButton(
            icon: const Icon(
              Icons.notifications_none,
              color: Colors.red,
            ),
            onPressed: _showNotifications,
          ),

          const SizedBox(width: 8),
        ],
      ),

      // =====================================================
      // BODY
      // =====================================================

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            // =================================================
            // HERO BANNER
            // =================================================

            SizedBox(
              height: 480,
              width: double.infinity,
              child: Stack(
                children: [
                  PageView.builder(
                    controller: _pageController,
                    itemCount: _heroMovies.length,

                    onPageChanged: (index) {
                      setState(() {
                        _currentPage = index;
                      });
                    },

                    itemBuilder:
                        (context, index) {
                      final movie =
                          _heroMovies[index];

                      return Stack(
                        fit: StackFit.expand,
                        children: [
                          // BACKDROP
                          Image.network(
                            movie.backdropUrl,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (
                              context,
                              error,
                              stackTrace,
                            ) {
                              return Container(
                                color: const Color(
                                  0xFF1C1B1B,
                                ),
                                child:
                                    const Center(
                                  child: Icon(
                                    Icons.movie,
                                    size: 64,
                                    color:
                                        Colors.white24,
                                  ),
                                ),
                              );
                            },
                          ),

                          // GRADIENT
                          Container(
                            decoration:
                                const BoxDecoration(
                              gradient:
                                  LinearGradient(
                                begin:
                                    Alignment.topCenter,
                                end:
                                    Alignment.bottomCenter,
                                colors: [
                                  Colors.black45,
                                  Colors.transparent,
                                  Color(0xAA131313),
                                  Color(0xFF131313),
                                ],
                                stops: [
                                  0.0,
                                  0.3,
                                  0.7,
                                  1.0,
                                ],
                              ),
                            ),
                          ),

                          // MOVIE INFORMATION
                          Positioned(
                            bottom: 45,
                            left: 20,
                            right: 20,
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [
                                // GENRES
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 4,
                                  children: movie
                                      .genres
                                      .map(
                                        (genre) =>
                                            Container(
                                          padding:
                                              const EdgeInsets
                                                  .symmetric(
                                            horizontal:
                                                10,
                                            vertical: 5,
                                          ),
                                          decoration:
                                              BoxDecoration(
                                            color: Colors
                                                .white
                                                .withOpacity(
                                                    0.18),
                                            borderRadius:
                                                BorderRadius
                                                    .circular(
                                                        6),
                                          ),
                                          child: Text(
                                            genre,
                                            style:
                                                const TextStyle(
                                              color:
                                                  Colors
                                                      .white,
                                              fontSize:
                                                  11,
                                              fontWeight:
                                                  FontWeight
                                                      .bold,
                                            ),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                ),

                                const SizedBox(
                                  height: 10,
                                ),

                                // TITLE
                                Text(
                                  movie.title,
                                  maxLines: 2,
                                  overflow:
                                      TextOverflow
                                          .ellipsis,
                                  style:
                                      const TextStyle(
                                    color: Colors.white,
                                    fontSize: 30,
                                    fontWeight:
                                        FontWeight.w900,
                                  ),
                                ),

                                const SizedBox(
                                  height: 8,
                                ),

                                // YEAR / DURATION / RATING
                                Row(
                                  children: [
                                    Text(
                                      '${movie.year}',
                                      style:
                                          const TextStyle(
                                        color: Colors
                                            .white70,
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    const Text(
                                      '•',
                                      style:
                                          TextStyle(
                                        color: Colors
                                            .white54,
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      '${movie.durationMinutes} MIN',
                                      style:
                                          const TextStyle(
                                        color: Colors
                                            .white70,
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    const Text(
                                      '•',
                                      style:
                                          TextStyle(
                                        color: Colors
                                            .white54,
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    const Icon(
                                      Icons.star,
                                      color:
                                          Colors.yellow,
                                      size: 17,
                                    ),
                                    const SizedBox(
                                      width: 4,
                                    ),
                                    Text(
                                      movie.rating
                                          .toString(),
                                      style:
                                          const TextStyle(
                                        color: Colors
                                            .white,
                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(
                                  height: 14,
                                ),

                                // BUTTONS
                                Row(
                                  children: [
                                    // PLAY NOW
                                    ElevatedButton.icon(
                                      style:
                                          ElevatedButton
                                              .styleFrom(
                                        backgroundColor:
                                            const Color(
                                                0xFFE50914),
                                        padding:
                                            const EdgeInsets
                                                .symmetric(
                                          horizontal:
                                              22,
                                          vertical: 13,
                                        ),
                                        shape:
                                            RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius
                                                  .circular(
                                                      8),
                                        ),
                                      ),
                                      onPressed: () {
                                        _openMovieDetails(
                                            movie);
                                      },
                                      icon: const Icon(
                                        Icons
                                            .play_arrow,
                                        color:
                                            Colors.white,
                                      ),
                                      label:
                                          const Text(
                                        'Play Now',
                                        style:
                                            TextStyle(
                                          color:
                                              Colors
                                                  .white,
                                          fontWeight:
                                              FontWeight
                                                  .bold,
                                        ),
                                      ),
                                    ),

                                    const SizedBox(
                                      width: 10,
                                    ),

                                    // DETAILS
                                    OutlinedButton.icon(
                                      style:
                                          OutlinedButton
                                              .styleFrom(
                                        foregroundColor:
                                            Colors.white,
                                        side:
                                            const BorderSide(
                                          color: Colors
                                              .white30,
                                        ),
                                        padding:
                                            const EdgeInsets
                                                .symmetric(
                                          horizontal:
                                              18,
                                          vertical: 13,
                                        ),
                                        shape:
                                            RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius
                                                  .circular(
                                                      8),
                                        ),
                                      ),
                                      onPressed: () {
                                        _openMovieDetails(
                                            movie);
                                      },
                                      icon: const Icon(
                                        Icons
                                            .info_outline,
                                        size: 20,
                                      ),
                                      label:
                                          const Text(
                                        'Details',
                                      ),
                                    ),

                                    const SizedBox(
                                      width: 10,
                                    ),

                                    // BOOKMARK
                                    IconButton(
                                      style:
                                          IconButton
                                              .styleFrom(
                                        backgroundColor:
                                            Colors
                                                .white12,
                                      ),
                                      icon: Icon(
                                        widget
                                                .watchlistIds
                                                .contains(
                                                    movie
                                                        .id)
                                            ? Icons
                                                .bookmark
                                            : Icons
                                                .bookmark_border,
                                        color: widget
                                                .watchlistIds
                                                .contains(
                                                    movie
                                                        .id)
                                            ? const Color(
                                                0xFFE50914)
                                            : Colors.white,
                                      ),
                                      onPressed: () {
                                        widget
                                            .onToggleWatchlist(
                                                movie.id);
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  // =================================================
                  // LEFT BUTTON
                  // =================================================

                  Positioned(
                    left: 8,
                    top: 200,
                    child: IconButton(
                      style: IconButton
                          .styleFrom(
                        backgroundColor:
                            Colors.black54,
                      ),
                      icon: const Icon(
                        Icons.chevron_left,
                        color: Colors.white,
                        size: 30,
                      ),
                      onPressed: () {
                        if (_heroMovies.isEmpty)
                          return;

                        final previous =
                            (_currentPage -
                                    1 +
                                    _heroMovies
                                        .length) %
                                _heroMovies.length;

                        _pageController.animateToPage(
                          previous,
                          duration:
                              const Duration(
                            milliseconds: 500,
                          ),
                          curve:
                              Curves.easeInOut,
                        );
                      },
                    ),
                  ),

                  // =================================================
                  // RIGHT BUTTON
                  // =================================================

                  Positioned(
                    right: 8,
                    top: 200,
                    child: IconButton(
                      style: IconButton
                          .styleFrom(
                        backgroundColor:
                            Colors.black54,
                      ),
                      icon: const Icon(
                        Icons.chevron_right,
                        color: Colors.white,
                        size: 30,
                      ),
                      onPressed: () {
                        if (_heroMovies.isEmpty)
                          return;

                        final next =
                            (_currentPage + 1) %
                                _heroMovies.length;

                        _pageController.animateToPage(
                          next,
                          duration:
                              const Duration(
                            milliseconds: 500,
                          ),
                          curve:
                              Curves.easeInOut,
                        );
                      },
                    ),
                  ),

                  // =================================================
                  // PAGE INDICATORS
                  // =================================================

                  Positioned(
                    bottom: 15,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children:
                          List.generate(
                        _heroMovies.length,
                        (index) {
                          return AnimatedContainer(
                            duration:
                                const Duration(
                              milliseconds: 300,
                            ),
                            margin:
                                const EdgeInsets
                                    .symmetric(
                              horizontal: 4,
                            ),
                            width:
                                _currentPage ==
                                        index
                                    ? 24
                                    : 8,
                            height: 8,
                            decoration:
                                BoxDecoration(
                              color:
                                  _currentPage ==
                                          index
                                      ? const Color(
                                          0xFFE50914)
                                      : Colors
                                          .white24,
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                5,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // =================================================
            // GENRE FILTER
            // =================================================

            Padding(
              padding:
                  const EdgeInsets.only(
                top: 20,
                bottom: 15,
              ),
              child: SizedBox(
                height: 48,
                child: ListView.builder(
                  scrollDirection:
                      Axis.horizontal,
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),
                  itemCount:
                      _genres.length,
                  itemBuilder:
                      (context, index) {
                    final genre =
                        _genres[index];

                    final selected =
                        _selectedGenre ==
                            genre;

                    return GestureDetector(
                      onTap: () {
                        _filterByGenre(
                            genre);
                      },
                      child: AnimatedContainer(
                        duration:
                            const Duration(
                          milliseconds: 200,
                        ),
                        margin:
                            const EdgeInsets
                                .only(
                          right: 10,
                        ),
                        padding:
                            const EdgeInsets
                                .symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        decoration:
                            BoxDecoration(
                          color: selected
                              ? const Color(
                                  0xFFE50914)
                              : const Color(
                                  0xFF202020),
                          borderRadius:
                              BorderRadius
                                  .circular(
                            25,
                          ),
                          border: Border.all(
                            color: selected
                                ? const Color(
                                    0xFFE50914)
                                : Colors
                                    .white12,
                          ),
                        ),
                        child: Text(
                          genre,
                          style:
                              TextStyle(
                            color: Colors.white,
                            fontWeight:
                                selected
                                    ? FontWeight
                                        .bold
                                    : FontWeight
                                        .normal,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // =================================================
            // NOW PLAYING + SEE ALL
            // =================================================

            Padding(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,
                children: [
                  const Text(
                    'Now Playing',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  TextButton(
                    onPressed: () {
                      setState(() {
                        _selectedGenre =
                            'All';
                        _filteredMovies =
                            List.from(
                                MOCK_MOVIES);
                      });
                    },
                    child: const Text(
                      'See All',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // =================================================
            // NOW PLAYING LIST
            // =================================================

            SizedBox(
              height: 240,
              child: nowPlaying.isEmpty
                  ? const Center(
                      child: Text(
                        'No movies found',
                        style: TextStyle(
                          color:
                              Colors.white54,
                        ),
                      ),
                    )
                  : ListView.builder(
                      scrollDirection:
                          Axis.horizontal,
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 16,
                      ),
                      itemCount:
                          nowPlaying.length,
                      itemBuilder:
                          (context, index) {
                        final movie =
                            nowPlaying[index];

                        return Container(
                          width: 140,
                          margin:
                              const EdgeInsets
                                  .only(
                            right: 14,
                          ),
                          child: MovieCard(
                            movie: movie,

                            // KHÔNG truyền
                            // isWatchlisted
                            // onToggleWatchlist
                            // vì MovieCard hiện
                            // tại của bạn không có
                            // 2 parameter này.

                            onTap: () {
                              _openMovieDetails(
                                  movie);
                            },
                          ),
                        );
                      },
                    ),
            ),

            // =================================================
            // POPULAR
            // =================================================

            Padding(
              padding:
                  const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,
                children: [
                  const Text(
                    'Popular This Week',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  TextButton(
                    onPressed: () {
                      setState(() {
                        _selectedGenre =
                            'All';
                        _filteredMovies =
                            List.from(
                                MOCK_MOVIES);
                      });
                    },
                    child: const Text(
                      'See All',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // =================================================
            // POPULAR GRID
            // =================================================

            GridView.builder(
              shrinkWrap: true,
              physics:
                  const NeverScrollableScrollPhysics(),
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
              ),
              itemCount: popular.length,
              itemBuilder:
                  (context, index) {
                final movie =
                    popular[index];

                return MovieCard(
                  movie: movie,
                  onTap: () {
                    _openMovieDetails(
                        movie);
                  },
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