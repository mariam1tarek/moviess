import 'package:flutter/material.dart';
import 'package:movies_app/common/app_colors.dart';
import 'package:movies_app/common/localization/app_strings.dart';

/// بيرجّع null لو المستخدم لغى، أو الباسورد اللي كتبه (فاضي لو مش مطلوب).
Future<String?> showDeleteAccountDialog(
  BuildContext context, {
  required bool askPassword,
}) {
  return showDialog<String>(
    context: context,
    builder: (_) => _DeleteAccountDialog(askPassword: askPassword),
  );
}

class _DeleteAccountDialog extends StatefulWidget {
  const _DeleteAccountDialog({required this.askPassword});

  final bool askPassword;

  @override
  State<_DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<_DeleteAccountDialog> {
  final _passwordController = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);

    return AlertDialog(
      backgroundColor: AppColors.gray,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(
        s.deleteAccountTitle,
        style: const TextStyle(color: AppColors.white),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s.deleteAccountMessage,
            style: const TextStyle(color: AppColors.white, fontSize: 14),
          ),
          if (widget.askPassword) ...[
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: _obscure,
              style: const TextStyle(color: AppColors.white),
              cursorColor: AppColors.yellow,
              decoration: InputDecoration(
                hintText: s.deleteAccountPasswordHint,
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: AppColors.black,
                suffixIcon: IconButton(
                  onPressed: () => setState(() => _obscure = !_obscure),
                  icon: Icon(
                    _obscure
                        ? Icons.visibility_off_rounded
                        : Icons.visibility_rounded,
                    color: AppColors.white,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            s.cancel,
            style: const TextStyle(color: AppColors.yellow),
          ),
        ),
        TextButton(
          onPressed: () {
            if (widget.askPassword && _passwordController.text.isEmpty) return;
            Navigator.pop(context, _passwordController.text);
          },
          child: Text(
            s.delete,
            style: const TextStyle(color: AppColors.red),
          ),
        ),
      ],
    );
  }
}
