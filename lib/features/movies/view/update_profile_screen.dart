import 'package:flutter/material.dart';
import 'package:movies_app/common/app_colors.dart';
import 'package:movies_app/common/app_routes.dart';
import 'package:movies_app/common/localization/app_strings.dart';
import 'package:movies_app/common/widgets/app_validators.dart';
import 'package:movies_app/common/widgets/custom_text_field.dart';
import 'package:movies_app/common/widgets/primary_button.dart';
import 'package:movies_app/features/movies/view/widgets/auth_snackbar.dart';
import 'package:movies_app/features/movies/view/widgets/delete_account_dialog.dart';
import 'package:movies_app/features/movies/view/widgets/pick_avatar_sheet.dart';
import 'package:movies_app/features/movies/view_model/update_profile_view_model.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  static const double _avatarSize = 150;

  late final UpdateProfileViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = UpdateProfileViewModel()..load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  void _showError() {
    final code = _viewModel.errorCode;
    if (code == null || !mounted) return;
    showAuthSnackBar(context, AppStrings.of(context).authError(code));
  }

  Future<void> _onPickAvatar() async {
    final picked = await showPickAvatarSheet(
      context,
      avatars: UpdateProfileViewModel.avatars,
      selected: _viewModel.avatar,
    );
    if (picked != null) _viewModel.selectAvatar(picked);
  }

  Future<void> _onUpdate() async {
    if (_viewModel.isLoading) return;
    final success = await _viewModel.save();
    if (!mounted) return;
    if (success) {
      showAuthSnackBar(
        context,
        AppStrings.of(context).profileUpdated,
        isError: false,
      );
      Navigator.pop(context, true);
    } else {
      _showError();
    }
  }

  Future<void> _onResetPassword() async {
    if (_viewModel.isLoading) return;
    final success = await _viewModel.resetPassword();
    if (!mounted) return;
    if (success) {
      showAuthSnackBar(
        context,
        AppStrings.of(context).resetEmailSent,
        isError: false,
      );
    } else {
      _showError();
    }
  }

  Future<void> _onDelete() async {
    if (_viewModel.isLoading) return;

    final needsPassword = _viewModel.needsPassword;
    final password = await showDeleteAccountDialog(
      context,
      askPassword: needsPassword,
    );
    if (password == null || !mounted) return;

    final success = await _viewModel.deleteAccount(
      password: needsPassword ? password : null,
    );
    if (!mounted) return;
    if (success) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.login,
        (_) => false,
      );
    } else {
      _showError();
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);

    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.yellow),
        title: Text(
          s.pickAvatar,
          style: const TextStyle(color: AppColors.yellow, fontSize: 16),
        ),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            if (!_viewModel.loaded) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.yellow),
              );
            }

            final action = _viewModel.action;

            return LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Form(
                        key: _viewModel.formKey,
                        child: Column(
                          children: [
                            const SizedBox(height: 16),
                            GestureDetector(
                              onTap: _onPickAvatar,
                              child: ClipOval(
                                child: Image.asset(
                                  _viewModel.avatar,
                                  width: _avatarSize,
                                  height: _avatarSize,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) => const SizedBox(
                                    width: _avatarSize,
                                    height: _avatarSize,
                                    child: Icon(
                                      Icons.person_rounded,
                                      color: AppColors.white,
                                      size: 80,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 32),
                            CustomTextField(
                              controller: _viewModel.nameController,
                              hint: s.name,
                              prefixIcon: Icons.person_rounded,
                              keyboardType: TextInputType.name,
                              validator: AppValidators.validateFullName,
                            ),
                            const SizedBox(height: 18),
                            CustomTextField(
                              controller: _viewModel.phoneController,
                              hint: s.phoneNumber,
                              prefixIcon: Icons.phone_rounded,
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.done,
                              validator: AppValidators.validatePhoneNumber,
                              onSubmitted: (_) => _onUpdate(),
                            ),
                            const SizedBox(height: 12),
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: TextButton(
                                onPressed: _onResetPassword,
                                style: TextButton.styleFrom(
                                  foregroundColor: AppColors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 8,
                                  ),
                                  textStyle: const TextStyle(fontSize: 16),
                                ),
                                child: action == UpdateProfileAction.resetting
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: AppColors.yellow,
                                        ),
                                      )
                                    : Text(s.resetPassword),
                              ),
                            ),
                            const Spacer(),
                            const SizedBox(height: 24),
                            PrimaryButton(
                              label: s.deleteAccount,
                              backgroundColor: AppColors.red,
                              foregroundColor: AppColors.white,
                              isLoading: action == UpdateProfileAction.deleting,
                              onPressed: _onDelete,
                            ),
                            const SizedBox(height: 16),
                            PrimaryButton(
                              label: s.updateData,
                              isLoading: action == UpdateProfileAction.saving,
                              onPressed: _onUpdate,
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
