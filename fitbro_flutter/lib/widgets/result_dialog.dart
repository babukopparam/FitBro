import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum ResultType { success, failure }

class ResultDialog extends StatelessWidget {
  final ResultType type;
  final String title;
  final String message;

  const ResultDialog({
    super.key,
    required this.type,
    required this.title,
    required this.message,
  });

  static Future<void> show(
    BuildContext context, {
    required ResultType type,
    required String title,
    required String message,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => ResultDialog(
        type: type,
        title: title,
        message: message,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSuccess = type == ResultType.success;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: const Icon(Icons.close, color: AppColors.grey600),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSuccess
                    ? AppColors.activeBadge.withValues(alpha: 0.1)
                    : AppColors.red.withValues(alpha: 0.1),
              ),
              child: Icon(
                isSuccess ? Icons.check_circle : Icons.cancel,
                size: 48,
                color: isSuccess ? AppColors.activeBadge : AppColors.red,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: isSuccess ? AppColors.activeBadge : AppColors.red,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
