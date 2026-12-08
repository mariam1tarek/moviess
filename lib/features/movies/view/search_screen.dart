import 'package:flutter/material.dart';
import 'package:movies_app/common/app_colors.dart';
import 'package:movies_app/common/localization/app_strings.dart';
import 'package:movies_app/features/movies/view/widgets/app_search_field.dart';
import 'package:movies_app/features/movies/view/widgets/empty_search_view.dart';
import 'package:movies_app/features/movies/view/widgets/error_retry_view.dart';
import 'package:movies_app/features/movies/view/widgets/movie_card.dart';
import 'package:movies_app/features/movies/view_model/search_view_model.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final SearchViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = SearchViewModel();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  Widget _buildBody(AppStrings s) {
    final results = _viewModel.results;

    if (results.isNotEmpty) {
      return GridView.builder(
        padding: const EdgeInsets.only(bottom: 96),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.7,
        ),
        itemCount: results.length,
        itemBuilder: (_, index) => MovieCard(movie: results[index]),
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
        onRetry: _viewModel.retry,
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
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 12),
                AppSearchField(
                  controller: _viewModel.searchController,
                  hint: s.search,
                  onChanged: _viewModel.onQueryChanged,
                ),
                const SizedBox(height: 16),
                Expanded(child: _buildBody(s)),
              ],
            ),
          );
        },
      ),
    );
  }
}