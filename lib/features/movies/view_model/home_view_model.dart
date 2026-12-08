import 'package:flutter/material.dart';
import 'package:movies_app/common/base_view_model.dart';
import 'package:movies_app/features/movies/model/movie_model.dart';
import 'package:movies_app/features/movies/repository/movies_repository.dart';

class HomeViewModel extends BaseViewModel {
  HomeViewModel({MoviesRepository? repository})
      : _repository = repository ?? const MoviesRepository();

  static const int _featuredCount = 5;
  static const int _sectionCount = 10;
  static const int _initialPage = 1;

  final MoviesRepository _repository;
  final PageController pageController = PageController(
    viewportFraction: 0.5,
    initialPage: _initialPage,
  );

  List<MovieModel> _featured = const [];
  List<MovieModel> _action = const [];

  int _currentIndex = _initialPage;
  int get currentIndex => _currentIndex;

  List<MovieModel> get featured => _featured;

  Map<String, List<MovieModel>> get categories => {
    if (_action.isNotEmpty) 'action': _action,
  };

  Future<void> load() async {
    await runGuarded(() async {
      final results = await Future.wait([
        _repository.getMovies(
          limit: _featuredCount,
          sortBy: 'like_count',
          minimumRating: 7,
        ),
        _repository.getMoviesByGenre('action', limit: _sectionCount),
      ]);
      _featured = results[0];
      _action = results[1];
    });
  }

  void onPageChanged(int index) {
    if (_currentIndex == index) return;
    _currentIndex = index;
    notifyListeners();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}