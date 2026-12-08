import 'dart:async';
import 'package:flutter/material.dart';
import 'package:movies_app/common/base_view_model.dart';
import 'package:movies_app/features/movies/model/movie_model.dart';
import 'package:movies_app/features/movies/repository/movies_repository.dart';

class SearchViewModel extends BaseViewModel {
  SearchViewModel({MoviesRepository? repository})
      : _repository = repository ?? const MoviesRepository();

  static const Duration _debounceDuration = Duration(milliseconds: 500);

  final MoviesRepository _repository;
  final TextEditingController searchController = TextEditingController();

  Timer? _debounce;

  List<MovieModel> _results = const [];
  List<MovieModel> get results => _results;

  void onQueryChanged(String query) {
    _debounce?.cancel();
    if (query.trim().isEmpty) {
      _results = const [];
      errorCode = null;
      notifyListeners();
      return;
    }
    _debounce = Timer(_debounceDuration, () => _search(query));
  }

  Future<void> retry() => _search(searchController.text);

  Future<void> _search(String query) async {
    if (query.trim().isEmpty) return;
    await runGuarded(() async {
      final data = await _repository.searchMovies(query);
      if (searchController.text.trim() != query.trim()) return;
      _results = data;
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    searchController.dispose();
    super.dispose();
  }
}