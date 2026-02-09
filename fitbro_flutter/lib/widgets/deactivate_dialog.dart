import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class DeactivateDialog extends StatelessWidget {
  final String planName;
  final VoidCallback onConfirm;

  const DeactivateDialog({
    super.key,
    required this.planName,
    required this.onConfirm,
  });

  static Future<bool?> show(
    BuildContext context, {
    required String planName,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (_) => DeactivateDialog(
        planName: planName,
        onConfirm: () => Navigator.of(context).pop(true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Deactivate Membership',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.red.withValues(alpha: 0.1),
              ),
              child: const Icon(
                Icons.cancel_outlined,
                size: 40,
                color: AppColors.red,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Deactivate Plan',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Once deactivated, this plan can't be assigned to new members. Existing members will remain unaffected.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.grey300),
                    ),
                    child: const Text(
                      'No I Thanks',
                      style: TextStyle(color: AppColors.textPrimary),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onConfirm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.red,
                    ),
                    child: const Text('Yes! Deactivate'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
