import 'package:flutter/material.dart';
import 'package:movies_app/common/app_colors.dart';
import 'package:movies_app/common/localization/app_strings.dart';
import 'package:movies_app/features/movies/model/movie_model.dart';
import 'package:movies_app/features/movies/view/widgets/app_network_image.dart';
import 'package:movies_app/features/movies/view/widgets/auth_snackbar.dart';
import 'package:movies_app/features/movies/view/widgets/details_header.dart';
import 'package:movies_app/features/movies/view/widgets/info_chip.dart';
import 'package:movies_app/features/movies/view/widgets/watch_button.dart';
import 'package:movies_app/features/movies/view_model/movie_details_view_model.dart';
import 'package:url_launcher/url_launcher.dart';

class MovieDetailsScreen extends StatefulWidget {
  const MovieDetailsScreen({super.key, required this.movie});

  final MovieModel movie;

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  late final MovieDetailsViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = MovieDetailsViewModel(movie: widget.movie)..load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _onWatch() async {
    final message = AppStrings.of(context).noTrailer;
    final url = _viewModel.movie.trailerUrl;

    if (url == null) {
      showAuthSnackBar(context, message, isError: false);
      return;
    }

    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      opened = false;
    }

    if (!mounted) return;

    if (opened) {
      _viewModel.watch();
    } else {
      showAuthSnackBar(context, message, isError: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);

    return Scaffold(
      backgroundColor: AppColors.black,
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          final movie = _viewModel.movie;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DetailsHeader(
                  movie: movie,
                  isSaved: _viewModel.isSaved,
                  onBack: () => Navigator.pop(context),
                  onToggleSaved: _viewModel.toggleSaved,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      WatchButton(label: s.watch, onPressed: _onWatch),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: InfoChip(
                              icon: Icons.favorite_rounded,
                              value: '${movie.likes}',
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: InfoChip(
                              icon: Icons.access_time_filled_rounded,
                              value: '${movie.runtime}',
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: InfoChip(
                              icon: Icons.star_rounded,
                              value: '${movie.rating}',
                            ),
                          ),
                        ],
                      ),
                      if (movie.screenshots.isNotEmpty) ...[
                        const SizedBox(height: 24),
                        Text(
                          s.screenShots,
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...movie.screenshots.map(
                              (shot) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: AppNetworkImage(
                                url: shot,
                                height: 180,
                                width: double.infinity,
                              ),
                            ),
                          ),
                        ),
                      ],
                      SizedBox(
                        height: MediaQuery.paddingOf(context).bottom + 16,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}