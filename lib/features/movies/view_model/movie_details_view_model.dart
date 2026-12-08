import 'package:movies_app/common/base_view_model.dart';
import 'package:movies_app/features/movies/model/movie_model.dart';
import 'package:movies_app/features/movies/repository/movies_repository.dart';
import 'package:movies_app/features/movies/repository/user_movies_repository.dart';

class MovieDetailsViewModel extends BaseViewModel {
  MovieDetailsViewModel({
    required MovieModel movie,
    MoviesRepository? moviesRepository,
    UserMoviesRepository? userMoviesRepository,
  })  : _movie = movie,
        _moviesRepository = moviesRepository ?? const MoviesRepository(),
        _userMoviesRepository = userMoviesRepository ?? UserMoviesRepository();

  final MoviesRepository _moviesRepository;
  final UserMoviesRepository _userMoviesRepository;

  MovieModel _movie;
  MovieModel get movie => _movie;

  bool _isSaved = false;
  bool get isSaved => _isSaved;

  bool _closed = false;

  Future<void> load() async {
    await Future.wait([_loadSaved(), _loadDetails()]);
  }

  Future<void> _loadSaved() async {
    try {
      final saved = await _userMoviesRepository.isInWatchlist(_movie.id);
      if (_closed) return;
      _isSaved = saved;
      notifyListeners();
    } catch (_) {
      return;
    }
  }

  Future<void> _loadDetails() async {
    await runGuarded(() async {
      final details = await _moviesRepository.getMovieDetails(_movie.id);
      if (_closed) return;
      _movie = details;
    });
  }

  Future<void> toggleSaved() async {
    final next = !_isSaved;
    _isSaved = next;
    notifyListeners();

    final success = await runGuarded(() {
      return next
          ? _userMoviesRepository.addToWatchlist(_movie)
          : _userMoviesRepository.removeFromWatchlist(_movie.id);
    });

    if (!success && !_closed) {
      _isSaved = !next;
      notifyListeners();
    }
  }

  Future<void> watch() async {
    await runGuarded(() => _userMoviesRepository.addToHistory(_movie));
  }

  @override
  void dispose() {
    _closed = true;
    super.dispose();
  }
}