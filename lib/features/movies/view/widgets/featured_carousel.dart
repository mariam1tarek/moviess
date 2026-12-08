import 'package:flutter/material.dart';
import 'package:movies_app/features/movies/model/movie_model.dart';
import 'package:movies_app/features/movies/view/widgets/movie_card.dart';

class FeaturedCarousel extends StatelessWidget {
  const FeaturedCarousel({
    super.key,
    required this.controller,
    required this.movies,
    required this.onChanged,
  });

  static const double _sideScale = 0.68;
  static const double _sideShift = 14;

  final PageController controller;
  final List<MovieModel> movies;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).width * (2 / 3) + 10;

    return SizedBox(
      height: height,
      child: PageView.builder(
        controller: controller,
        itemCount: movies.length,
        onPageChanged: onChanged,
        itemBuilder: (_, index) {
          return AnimatedBuilder(
            animation: controller,
            builder: (_, child) {
              double page = controller.initialPage.toDouble();
              if (controller.hasClients && controller.position.haveDimensions) {
                page = controller.page ?? page;
              }
              final delta = (index - page).clamp(-1.0, 1.0).toDouble();
              final scale = 1 - delta.abs() * (1 - _sideScale);
              return Center(
                child: Transform.translate(
                  offset: Offset(-delta * _sideShift, 0),
                  child: Transform.scale(
                    scale: scale,
                    alignment: const Alignment(0, -0.45),
                    child: child,
                  ),
                ),
              );
            },
            child: AspectRatio(
              aspectRatio: 3 / 4,
              child: MovieCard(movie: movies[index]),
            ),
          );
        },
      ),
    );
  }
}