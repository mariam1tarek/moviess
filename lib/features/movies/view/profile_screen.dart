import 'package:flutter/material.dart';
import 'package:movies_app/common/app_colors.dart';
import 'package:movies_app/common/app_routes.dart';
import 'package:movies_app/common/localization/app_strings.dart';
import 'package:movies_app/features/movies/repository/profile_repository.dart';
import 'package:movies_app/features/movies/view/widgets/auth_snackbar.dart';
import 'package:movies_app/features/movies/view/widgets/empty_search_view.dart';
import 'package:movies_app/features/movies/view/widgets/movies_grid.dart';
import 'package:movies_app/features/movies/view/widgets/profile_header.dart';
import 'package:movies_app/features/movies/view/widgets/profile_tabs.dart';
import 'package:movies_app/features/movies/view_model/profile_view_model.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final ProfileViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = ProfileViewModel()..load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _onExit() async {
    final success = await _viewModel.signOut();
    if (!mounted) return;
    if (success) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.login,
            (_) => false,
      );
    } else {
      showAuthSnackBar(
        context,
        AppStrings.of(context).authError(_viewModel.errorCode ?? 'unknown'),
      );
    }
  }

  Future<void> _onEdit() async {
    await Navigator.pushNamed(context, AppRoutes.updateProfile);
    if (!mounted) return;
    await _viewModel.reloadUser();
  }

  Widget _buildTabBody() {
    final movies =
    _viewModel.tabIndex == 0 ? _viewModel.watchlist : _viewModel.history;

    if (movies.isEmpty) return const EmptySearchView();

    return MoviesGrid(movies: movies, crossAxisCount: 3, aspectRatio: 0.62);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);

    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        final user = _viewModel.user;

        return Column(
          children: [
            Container(
              width: double.infinity,
              color: AppColors.gray,
              child: SafeArea(
                bottom: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                      child: ProfileHeader(
                        name: user?.name ?? '',
                        avatar: user?.avatar ?? ProfileRepository.defaultAvatar,
                        wishCount: _viewModel.watchlist.length,
                        historyCount: _viewModel.history.length,
                        wishLabel: s.wishList,
                        historyLabel: s.history,
                        editLabel: s.editProfile,
                        exitLabel: s.exit,
                        onEdit: _onEdit,
                        onExit: _onExit,
                        isExiting: _viewModel.isLoading && user != null,
                      ),
                    ),
                    ProfileTabs(
                      labels: [s.watchList, s.history],
                      icons: const [
                        Icons.format_list_bulleted_rounded,
                        Icons.folder_rounded,
                      ],
                      selectedIndex: _viewModel.tabIndex,
                      onChanged: _viewModel.changeTab,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(child: _buildTabBody()),
          ],
        );
      },
    );
  }
}