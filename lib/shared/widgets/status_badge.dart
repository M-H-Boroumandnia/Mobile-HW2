import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../domain/enums.dart';
import '../../l10n/app_localizations.dart';
import '../labels.dart';
import 'app_card.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status, this.label});

  final ActivityStatus status;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final tone = context.colors.tone(status);
    return AppTag(
      label: label ?? AppLocalizations.of(context).status(status),
      foreground: tone.foreground,
      background: tone.background,
      borderColor: tone.border,
      height: 22,
      minWidth: 0,
    );
  }
}
