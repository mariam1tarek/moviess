import 'package:movies_app/common/base_view_model.dart';
import 'package:movies_app/features/movies/model/movie_model.dart';
import 'package:movies_app/features/movies/repository/movies_repository.dart';

class BrowseViewModel extends BaseViewModel {
  BrowseViewModel({MoviesRepository? repository})
      : _repository = repository ?? const MoviesRepository();

  static const List<String> genres = [
    'action',
    'adventure',
    'animation',
    'biography',
    'drama',
  ];

  static const int _pageSize = 20;

  final MoviesRepository _repository;

  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  List<MovieModel> _movies = const [];
  List<MovieModel> get movies => _movies;

  int _page = 1;
  bool _hasMore = true;
  bool _closed = false;

  bool _isLoadingMore = false;
  bool get isLoadingMore => _isLoadingMore;

  Future<void> load() => _fetchFirstPage();

  Future<void> selectGenre(int index) async {
    if (_selectedIndex == index) return;
    _selectedIndex = index;
    _movies = const [];
    notifyListeners();
    await _fetchFirstPage();
  }

  Future<void> loadMore() async {
    if (_isLoadingMore || !_hasMore || isLoading || _movies.isEmpty) return;

    final genre = genres[_selectedIndex];
    final nextPage = _page + 1;

    _isLoadingMore = true;
    notifyListeners();

    try {
      final data = await _repository.getMoviesByGenre(
        genre,
        page: nextPage,
        limit: _pageSize,
      );
      if (genres[_selectedIndex] == genre) {
        _page = nextPage;
        _movies = [..._movies, ...data];
        _hasMore = data.length >= _pageSize;
      }
    } catch (_) {
      _hasMore = true;
    } finally {
      _isLoadingMore = false;
      if (!_closed) notifyListeners();
    }
  }

  Future<void> _fetchFirstPage() async {
    final genre = genres[_selectedIndex];
    _page = 1;
    _hasMore = true;

    await runGuarded(() async {
      final data = await _repository.getMoviesByGenre(
        genre,
        page: 1,
        limit: _pageSize,
      );
      if (genres[_selectedIndex] != genre) return;
      _movies = data;
      _hasMore = data.length >= _pageSize;
    });
  }

  @override
  void dispose() {
    _closed = true;
    super.dispose();
  }
}