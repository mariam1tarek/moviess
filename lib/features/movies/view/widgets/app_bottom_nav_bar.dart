import 'package:flutter/material.dart';
import 'package:movies_app/common/app_colors.dart';

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const List<IconData> _icons = [
    Icons.home_rounded,
    Icons.search_rounded,
    Icons.explore_rounded,
    Icons.person_rounded,
  ];

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: AppColors.gray,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(_icons.length, (index) {
            return IconButton(
              onPressed: () => onTap(index),
              icon: Icon(
                _icons[index],
                size: 26,
                color: currentIndex == index
                    ? AppColors.yellow
                    : AppColors.white,
              ),
            );
          }),
        ),
      ),
    );
  }
}