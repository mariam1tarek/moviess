import 'package:flutter/material.dart';
import 'package:movies_app/common/app_colors.dart';

/// Bottom sheet بيعرض الأفاتار في Grid 3×3، والمختار بيتلون بالأصفر.
/// بيرجّع مسار الأفاتار اللي اتختار (أو null لو اتقفل من غير اختيار).
Future<String?> showPickAvatarSheet(
  BuildContext context, {
  required List<String> avatars,
  required String selected,
}) {
  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: Colors.transparent,
    barrierColor: AppColors.black.withValues(alpha: 0.75),
    isScrollControlled: true,
    builder: (_) => _PickAvatarSheet(avatars: avatars, selected: selected),
  );
}

class _PickAvatarSheet extends StatelessWidget {
  const _PickAvatarSheet({required this.avatars, required this.selected});

  final List<String> avatars;
  final String selected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.gray,
          borderRadius: BorderRadius.circular(24),
        ),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: avatars.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1.03,
          ),
          itemBuilder: (context, index) {
            final avatar = avatars[index];
            return _AvatarCell(
              avatar: avatar,
              isSelected: avatar == selected,
              onTap: () => Navigator.pop(context, avatar),
            );
          },
        ),
      ),
    );
  }
}

class _AvatarCell extends StatelessWidget {
  const _AvatarCell({
    required this.avatar,
    required this.isSelected,
    required this.onTap,
  });

  final String avatar;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.yellow.withValues(alpha: 0.6)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.yellow, width: 1),
        ),
        child: ClipOval(
          child: Image.asset(avatar, fit: BoxFit.cover),
        ),
      ),
    );
  }
}
