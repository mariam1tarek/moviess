import 'package:flutter/material.dart';
import 'package:movies_app/common/app_colors.dart';
import 'package:movies_app/features/movies/view/browse_screen.dart';
import 'package:movies_app/features/movies/view/home_screen.dart';
import 'package:movies_app/features/movies/view/profile_screen.dart';
import 'package:movies_app/features/movies/view/search_screen.dart';
import 'package:movies_app/features/movies/view/widgets/app_bottom_nav_bar.dart';
import 'package:movies_app/features/movies/view_model/main_view_model.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  static const List<Widget> _tabs = [
    HomeScreen(),
    SearchScreen(),
    BrowseScreen(),
    ProfileScreen(),
  ];

  late final MainViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = MainViewModel();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        return Scaffold(
          extendBody: true,
          backgroundColor: AppColors.black,
          body: IndexedStack(index: _viewModel.currentIndex, children: _tabs),
          bottomNavigationBar: AppBottomNavBar(
            currentIndex: _viewModel.currentIndex,
            onTap: _viewModel.changeTab,
          ),
        );
      },
    );
  }
}