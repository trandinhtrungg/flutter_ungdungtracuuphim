 import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/movie.dart';
import '../data/mock_movies.dart';
import '../services/api_service.dart';
import '../services/database_helper.dart';

// Events
abstract class MovieEvent {}
class FetchMoviesEvent extends MovieEvent {}
class ToggleWatchlistEvent extends MovieEvent {
  final Movie movie;
  ToggleWatchlistEvent(this.movie);
}

// States
abstract class MovieState {}
class MovieLoadingState extends MovieState {}
class MovieLoadedState extends MovieState {
  final List<Movie> movies;
  final List<Movie> watchlist;
  MovieLoadedState({required this.movies, required this.watchlist});
}
class MovieErrorState extends MovieState {
  final String message;
  MovieErrorState(this.message);
}

// BLoC Implementation
class MovieBloc extends Bloc<MovieEvent, MovieState> {
  MovieBloc() : super(MovieLoadingState()) {
    on<FetchMoviesEvent>(_onFetchMovies);
    on<ToggleWatchlistEvent>(_onToggleWatchlist);
  }

  void _onFetchMovies(FetchMoviesEvent event, Emitter<MovieState> emit) async {
    emit(MovieLoadingState());
    try {
      final dbWatchlist = await DatabaseHelper.instance.getWatchlist();
      List<Movie> allMovies = List.from(mockMovies);

      try {
        final apiMovies = await ApiService.getPopularMovies();
        if (apiMovies.isNotEmpty) {
          allMovies = [...mockMovies, ...apiMovies];
        }
      } catch (_) {}

      emit(MovieLoadedState(movies: allMovies, watchlist: dbWatchlist));
    } catch (e) {
      emit(MovieErrorState('Lỗi tải danh sách phim: $e'));
    }
  }
void _onToggleWatchlist(ToggleWatchlistEvent event, Emitter<MovieState> emit) async {
    if (state is MovieLoadedState) {
      final currentState = state as MovieLoadedState;
      final currentWatchlist = List<Movie>.from(currentState.watchlist);

      final exists = currentWatchlist.any((m) => m.id == event.movie.id);
      if (exists) {
        await DatabaseHelper.instance.removeWatchlist(event.movie.id);
        currentWatchlist.removeWhere((m) => m.id == event.movie.id);
      } else {
        await DatabaseHelper.instance.insertWatchlist(event.movie);
        currentWatchlist.insert(0, event.movie);
      }

      emit(MovieLoadedState(movies: currentState.movies, watchlist: currentWatchlist));
    }
  }
}
