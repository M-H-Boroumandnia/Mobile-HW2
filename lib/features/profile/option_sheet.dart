import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../shared/widgets/feedback.dart';

Future<T?> showOptionSheet<T>(
  BuildContext context, {
  required String title,
  required T selected,
  required List<(T, String)> options,
}) {
  return showAppSheet<T>(context, (context) {
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    return SheetScaffold(
      title: title,
      child: Column(
        children: [
          for (final (value, label) in options)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Material(
                color: value == selected ? t.primaryContainer : t.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  side: BorderSide(color: value == selected ? t.primary : t.outlineVariant),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  onTap: () => Navigator.of(context).pop(value),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 14),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            label,
                            style: text.titleSmall?.copyWith(color: value == selected ? t.primary : t.onSurface),
                          ),
                        ),
                        if (value == selected) Icon(Icons.check_rounded, color: t.primary, size: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  });
}
