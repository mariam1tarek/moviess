import 'package:flutter/material.dart';
import 'package:movies_app/common/base_view_model.dart';
import 'package:movies_app/features/movies/repository/auth_repository.dart';
import 'package:movies_app/features/movies/repository/profile_repository.dart';
import 'package:movies_app/features/movies/view_model/register_view_model.dart';

enum UpdateProfileAction { none, saving, resetting, deleting }

class UpdateProfileViewModel extends BaseViewModel {
  UpdateProfileViewModel({
    ProfileRepository? profileRepository,
    AuthRepository? authRepository,
  })  : _profileRepository = profileRepository ?? ProfileRepository(),
        _authRepository = authRepository ?? AuthRepository();


  static List<String> get avatars {
    final all = RegisterViewModel.avatars;
    return [all[1], all[0], ...all.sublist(2)];
  }

  final ProfileRepository _profileRepository;
  final AuthRepository _authRepository;

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  String _avatar = ProfileRepository.defaultAvatar;
  String get avatar => _avatar;

  bool _loaded = false;
  bool get loaded => _loaded;

  UpdateProfileAction _action = UpdateProfileAction.none;
  UpdateProfileAction get action => _action;

  bool _closed = false;

  bool get needsPassword => _authRepository.usesPassword;

  Future<void> load() async {
    await runGuarded(() async {
      final user = await _profileRepository.getCurrentUser();
      if (user == null) return;
      nameController.text = user.name;
      phoneController.text = user.phone;
      _avatar = user.avatar;
    });
    _loaded = true;
    if (!_closed) notifyListeners();
  }

  void selectAvatar(String avatar) {
    if (_avatar == avatar) return;
    _avatar = avatar;
    notifyListeners();
  }

  Future<bool> save() async {
    if (!(formKey.currentState?.validate() ?? false)) return false;

    _action = UpdateProfileAction.saving;
    final success = await runGuarded(
      () => _profileRepository.updateProfile(
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
        avatar: _avatar,
      ),
    );
    return _finish(success);
  }

  Future<bool> resetPassword() async {
    final email = _authRepository.currentEmail;
    if (email == null || email.isEmpty) {
      errorCode = 'invalid-email';
      notifyListeners();
      return false;
    }

    _action = UpdateProfileAction.resetting;
    final success = await runGuarded(
      () => _authRepository.sendPasswordResetEmail(email),
    );
    return _finish(success);
  }

  Future<bool> deleteAccount({String? password}) async {
    _action = UpdateProfileAction.deleting;
    final success = await runGuarded(
      () => _authRepository.deleteAccount(password: password),
    );
    return _finish(success);
  }

  bool _finish(bool success) {
    _action = UpdateProfileAction.none;
    if (!_closed) notifyListeners();
    return success;
  }

  @override
  void dispose() {
    _closed = true;
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }
}
