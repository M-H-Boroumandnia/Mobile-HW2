import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../core/providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../data/services/backup_service.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/controls.dart';
import '../../shared/widgets/feedback.dart';
import '../../shared/widgets/top_bar.dart';

final _databaseSizeProvider = FutureProvider.autoDispose<int>((ref) async {
  ref.watch(snapshotProvider);
  final dir = await getApplicationDocumentsDirectory();
  final file = File(p.join(dir.path, 'campuslife.sqlite'));
  return await file.exists() ? file.length() : 0;
});

class DataManagementScreen extends ConsumerStatefulWidget {
  const DataManagementScreen({super.key});

  @override
  ConsumerState<DataManagementScreen> createState() => _DataManagementScreenState();
}

class _DataManagementScreenState extends ConsumerState<DataManagementScreen> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _export() => _run(() async {
    final l = AppLocalizations.of(context);
    final json = await ref.read(backupServiceProvider).exportJson();
    final stamp = DateTime.now().toIso8601String().substring(0, 10).replaceAll('-', '');
    final uri = await FilePicker.saveFile(
      fileName: 'campuslife-backup-$stamp.json',
      bytes: Uint8List.fromList(utf8.encode(json)),
      mimeType: 'application/json',
    );
    if (uri == null) return;
    await ref.read(settingsProvider.notifier).markBackup();
    if (mounted) showAppSnack(context, l.exportSuccess);
  });

  Future<void> _import() => _run(() async {
    final l = AppLocalizations.of(context);
    final files = await FilePicker.pickFiles();
    if (files.isEmpty || !mounted) return;
    final ok = await showConfirmDialog(
      context,
      title: l.importConfirmTitle,
      message: l.importConfirmBody,
      confirmLabel: l.importAction2,
      icon: Icons.settings_backup_restore_rounded,
    );
    if (!ok) return;
    try {
      final content = utf8.decode(await files.first.readAsBytes());
      final stats = await ref.read(backupServiceProvider).importJson(content);
      if (mounted) showAppSnack(context, l.importSuccess(stats.records));
    } on BackupFormatException {
      if (mounted) showAppSnack(context, l.importInvalid, success: false);
    } on FormatException {
      if (mounted) showAppSnack(context, l.importInvalid, success: false);
    }
  });

  Future<void> _loadSample() => _run(() async {
    final l = AppLocalizations.of(context);
    final ok = await showConfirmDialog(
      context,
      title: l.loadSample,
      message: l.loadSampleBody,
      confirmLabel: l.confirmAction,
    );
    if (!ok) return;
    await ref.read(settingsProvider.notifier).loadSampleData();
    if (mounted) showAppSnack(context, l.sampleLoaded);
  });

  Future<void> _clear() => _run(() async {
    final l = AppLocalizations.of(context);
    final ok = await showConfirmDialog(context, title: l.clearData, message: l.clearDataBody, confirmLabel: l.delete);
    if (!ok) return;
    await ref.read(databaseProvider).clearAll();
    if (mounted) showAppSnack(context, l.dataCleared);
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final snapshot = ref.watch(snapshotProvider).value;
    final size = ref.watch(_databaseSizeProvider).value ?? 0;
    final lastBackup = ref.watch(settingsProvider.select((s) => s.lastBackupAt));
    final c = context.colors;
    final t = c.tokens;
    final text = Theme.of(context).textTheme;
    final sizeLabel = size < 1024 * 1024
        ? l.sizeKilobytes(fmt.number(size / 1024, decimals: 1))
        : l.sizeMegabytes(fmt.number(size / (1024 * 1024), decimals: 1));

    Widget section(String title, List<Widget> children) => AppCard(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.md12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: text.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          ...children,
        ],
      ),
    );

    return Scaffold(
      appBar: TopBar(title: l.dataTitle, subtitle: l.dataSubtitle, showBack: true),
      body: AbsorbPointer(
        absorbing: _busy,
        child: ContentWidth(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              AppCard(
                color: c.privacyCard,
                borderColor: t.secondary,
                elevated: false,
                child: Row(
                  children: [
                    Icon(Icons.shield_outlined, color: c.privacyText, size: 24),
                    const SizedBox(width: AppSpacing.md12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.privacyTitle, style: text.titleSmall?.copyWith(color: c.privacyText)),
                          const SizedBox(height: 2),
                          Text(l.privacyBody, style: text.bodySmall?.copyWith(color: c.privacyText)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              section(l.storageTitle, [
                Text(
                  l.storageStats(sizeLabel, snapshot?.courses.length ?? 0, snapshot?.assignments.length ?? 0),
                  style: text.bodySmall,
                ),
                if (lastBackup != null)
                  Text(l.lastBackup('${fmt.shortDate(lastBackup)} • ${fmt.time(lastBackup)}'), style: text.bodySmall),
              ]),
              const SizedBox(height: 14),
              section(l.exportTitle, [
                FilledButton.icon(
                  onPressed: _export,
                  icon: const Icon(Icons.download_rounded),
                  label: Text(l.exportAction),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(40),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ]),
              const SizedBox(height: 14),
              section(l.importTitle, [
                OutlinedButton.icon(
                  onPressed: _import,
                  icon: const Icon(Icons.upload_file_rounded),
                  label: Text(l.importAction),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(40),
                    foregroundColor: t.onSurface,
                    backgroundColor: t.surfaceContainerLow,
                    side: BorderSide(color: t.outline),
                  ),
                ),
              ]),
              const SizedBox(height: 14),
              section(l.resetTitle, [
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _loadSample,
                        icon: const Icon(Icons.auto_awesome_outlined, size: 18),
                        label: Text(l.loadSample, maxLines: 1, overflow: TextOverflow.ellipsis),
                        style: OutlinedButton.styleFrom(foregroundColor: t.primary),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _clear,
                        icon: const Icon(Icons.delete_forever_outlined, size: 18),
                        label: Text(l.clearData, maxLines: 1, overflow: TextOverflow.ellipsis),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: t.error,
                          side: BorderSide(color: c.overdue.border),
                        ),
                      ),
                    ),
                  ],
                ),
              ]),
              if (_busy) ...[const SizedBox(height: AppSpacing.lg), const Center(child: CircularProgressIndicator())],
            ],
          ),
        ),
      ),
    );
  }
}
