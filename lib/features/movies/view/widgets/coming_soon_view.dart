import 'package:flutter/material.dart';
import 'package:movies_app/common/app_colors.dart';
import 'package:movies_app/common/localization/app_strings.dart';

class ComingSoonView extends StatelessWidget {
  const ComingSoonView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        AppStrings.of(context).comingSoon,
        style: const TextStyle(color: AppColors.white, fontSize: 18),
      ),
    );
  }
}