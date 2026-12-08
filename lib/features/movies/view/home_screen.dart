import 'package:flutter/material.dart';
import 'package:movies_app/common/app_colors.dart';
import 'package:movies_app/common/localization/app_strings.dart';
import 'package:movies_app/features/movies/view/widgets/app_network_image.dart';
import 'package:movies_app/features/movies/view/widgets/error_retry_view.dart';
import 'package:movies_app/features/movies/view/widgets/featured_carousel.dart';
import 'package:movies_app/features/movies/view/widgets/movies_section.dart';
import 'package:movies_app/features/movies/view_model/home_view_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = HomeViewModel()..load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);

    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        final featured = _viewModel.featured;

        if (featured.isEmpty) {
          if (_viewModel.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.yellow),
            );
          }
          return ErrorRetryView(
            message: s.loadError,
            retryLabel: s.retry,
            onRetry: _viewModel.load,
          );
        }

        final index = _viewModel.currentIndex
            .clamp(0, featured.length - 1)
            .toInt();

        return Stack(
          children: [
            Positioned.fill(child: _Backdrop(poster: featured[index].poster)),
            SafeArea(
              bottom: false,
              child: ListView(
                padding: const EdgeInsets.only(bottom: 96),
                children: [
                  const SizedBox(height: 8),
                  _Heading(
                    imageAsset: 'assets/images/available_now.png',
                    text: s.availableNow,
                    widthFactor: 0.55,
                    fallbackSize: 30,
                  ),
                  const SizedBox(height: 12),
                  FeaturedCarousel(
                    controller: _viewModel.pageController,
                    movies: featured,
                    onChanged: _viewModel.onPageChanged,
                  ),
                  _Heading(
                    imageAsset: 'assets/images/watch_now.png',
                    text: s.watchNow,
                    widthFactor: 0.8,
                    fallbackSize: 44,
                  ),
                  const SizedBox(height: 12),
                  ..._viewModel.categories.entries.map(
                        (entry) => MoviesSection(
                      title: s.genreName(entry.key),
                      seeMoreLabel: s.seeMore,
                      movies: entry.value,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading({
    required this.imageAsset,
    required this.text,
    required this.widthFactor,
    required this.fallbackSize,
  });

  final String imageAsset;
  final String text;
  final double widthFactor;
  final double fallbackSize;

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    if (isArabic) {
      return Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: AppColors.white,
          fontSize: fallbackSize,
          fontWeight: FontWeight.w800,
        ),
      );
    }

    return Center(
      child: SizedBox(
        width: MediaQuery.sizeOf(context).width * widthFactor,
        child: Image.asset(imageAsset, fit: BoxFit.contain),
      ),
    );
  }
}

class _Backdrop extends StatelessWidget {
  const _Backdrop({required this.poster});

  final String poster;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          child: AppNetworkImage(
            key: ValueKey(poster),
            url: poster,
            width: double.infinity,
            height: double.infinity,
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0, 0.5, 0.85],
              colors: [
                AppColors.black.withValues(alpha: 0.55),
                AppColors.black.withValues(alpha: 0.85),
                AppColors.black,
              ],
            ),
          ),
        ),
      ],
    );
  }
}