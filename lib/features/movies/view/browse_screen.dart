import 'package:flutter/material.dart';
import 'package:movies_app/common/app_colors.dart';
import 'package:movies_app/common/localization/app_strings.dart';
import 'package:movies_app/features/movies/view/widgets/empty_search_view.dart';
import 'package:movies_app/features/movies/view/widgets/error_retry_view.dart';
import 'package:movies_app/features/movies/view/widgets/genre_chips.dart';
import 'package:movies_app/features/movies/view/widgets/movies_grid.dart';
import 'package:movies_app/features/movies/view_model/browse_view_model.dart';

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  late final BrowseViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = BrowseViewModel()..load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  Widget _buildBody(AppStrings s) {
    if (_viewModel.movies.isNotEmpty) {
      return MoviesGrid(
        movies: _viewModel.movies,
        onLoadMore: _viewModel.loadMore,
        isLoadingMore: _viewModel.isLoadingMore,
      );
    }

    if (_viewModel.isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.yellow),
      );
    }

    if (_viewModel.errorCode != null) {
      return ErrorRetryView(
        message: s.loadError,
        retryLabel: s.retry,
        onRetry: _viewModel.load,
      );
    }

    return const EmptySearchView();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);

    return SafeArea(
      child: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          return Column(
            children: [
              const SizedBox(height: 12),
              GenreChips(
                labels: BrowseViewModel.genres.map(s.genreName).toList(),
                selectedIndex: _viewModel.selectedIndex,
                onSelected: _viewModel.selectGenre,
              ),
              const SizedBox(height: 12),
              Expanded(child: _buildBody(s)),
            ],
          );
        },
      ),
    );
  }
}