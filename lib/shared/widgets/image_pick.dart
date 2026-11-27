import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../l10n/app_localizations.dart';
import 'feedback.dart';

Future<String?> pickImageFile(BuildContext context, WidgetRef ref, {required String prefix}) async {
  final l = AppLocalizations.of(context);
  final fromCamera = await showAppSheet<bool>(
    context,
    (context) => SheetScaffold(
      title: l.imageSourceTitle,
      child: Row(
        children: [
          for (final (camera, icon, label) in [
            (false, Icons.photo_library_outlined, l.fromGallery),
            (true, Icons.photo_camera_outlined, l.fromCamera),
          ]) ...[
            if (camera) const SizedBox(width: AppSpacing.md12),
            Expanded(
              child: Material(
                color: context.tokens.surfaceContainerLow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  side: BorderSide(color: context.tokens.outlineVariant),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  onTap: () => Navigator.of(context).pop(camera),
                  child: SizedBox(
                    height: 96,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(icon, color: context.tokens.primary, size: 28),
                        const SizedBox(height: AppSpacing.sm),
                        Text(label, style: Theme.of(context).textTheme.titleSmall),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    ),
  );
  if (fromCamera == null) return null;
  try {
    return await ref.read(mediaServiceProvider).pickAndStore(fromCamera: fromCamera, prefix: prefix);
  } on PlatformException {
    if (context.mounted) showAppSnack(context, l.imagePickFailed, success: false);
    return null;
  }
}
