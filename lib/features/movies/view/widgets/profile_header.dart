import 'package:flutter/material.dart';
import 'package:movies_app/common/app_colors.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.name,
    required this.avatar,
    required this.wishCount,
    required this.historyCount,
    required this.wishLabel,
    required this.historyLabel,
    required this.editLabel,
    required this.exitLabel,
    required this.onEdit,
    required this.onExit,
    this.isExiting = false,
  });

  final String name;
  final String avatar;
  final int wishCount;
  final int historyCount;
  final String wishLabel;
  final String historyLabel;
  final String editLabel;
  final String exitLabel;
  final VoidCallback onEdit;
  final VoidCallback onExit;
  final bool isExiting;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 110,
              child: Column(
                children: [
                  ClipOval(
                    child: Image.asset(
                      avatar,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const SizedBox(
                        width: 100,
                        height: 100,
                        child: Icon(
                          Icons.person_rounded,
                          color: AppColors.white,
                          size: 56,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _Stat(value: wishCount, label: wishLabel),
                    _Stat(value: historyCount, label: historyLabel),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: _HeaderButton(
                label: editLabel,
                color: AppColors.yellow,
                foreground: AppColors.black,
                onPressed: onEdit,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: _HeaderButton(
                label: exitLabel,
                color: AppColors.red,
                foreground: AppColors.white,
                icon: Icons.logout_rounded,
                isLoading: isExiting,
                onPressed: onExit,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$value',
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 30,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _HeaderButton extends StatelessWidget {
  const _HeaderButton({
    required this.label,
    required this.color,
    required this.foreground,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
  });

  final String label;
  final Color color;
  final Color foreground;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: foreground,
          disabledBackgroundColor: color.withValues(alpha: 0.6),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        child: isLoading
            ? SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: foreground,
          ),
        )
            : Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label),
            if (icon != null) ...[
              const SizedBox(width: 8),
              Icon(icon, size: 20),
            ],
          ],
        ),
      ),
    );
  }
}