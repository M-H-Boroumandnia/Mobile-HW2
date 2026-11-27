import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../domain/enums.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/controls.dart';
import '../../shared/widgets/top_bar.dart';
import '../course_details/course_details_screen.dart';
import '../forms/event_form.dart';
import 'notification_feed.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final now = currentTime(ref);
    final snapshot = ref.watch(snapshotProvider).value;
    final lastBackup = ref.watch(settingsProvider.select((s) => s.lastBackupAt));
    final items = snapshot == null ? const <FeedItem>[] : buildNotificationFeed(snapshot, l, fmt, now, lastBackup);

    return Scaffold(
      appBar: TopBar(title: l.notificationsTitle, subtitle: l.notificationsSubtitle, showBack: true),
      body: items.isEmpty
          ? Center(
              child: EmptyState(
                icon: Icons.notifications_none_rounded,
                title: l.noNotificationsTitle,
                body: l.noNotificationsBody,
              ),
            )
          : ContentWidth(
              child: ListView.separated(
                padding: const EdgeInsets.all(AppSpacing.md),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md12),
                itemBuilder: (context, i) => _FeedCard(item: items[i]),
              ),
            ),
    );
  }
}

class _FeedCard extends ConsumerWidget {
  const _FeedCard({required this.item});

  final FeedItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final t = c.tokens;
    final text = Theme.of(context).textTheme;
    final color = switch (item.tone) {
      FeedTone.primary => t.primary,
      FeedTone.warning => t.warning,
      FeedTone.tertiary => t.tertiary,
      FeedTone.success => t.success,
      FeedTone.danger => t.error,
    };

    void open() {
      if (item.eventId != null) {
        final event = ref.read(snapshotProvider).value?.events.where((e) => e.id == item.eventId).firstOrNull;
        if (event != null) showEventDetails(context, event);
        return;
      }
      final courseId = item.courseId;
      if (courseId == null) {
        context.push(Routes.data);
        return;
      }
      final tab = switch (item.kind) {
        AgendaKind.assignment => CourseTab.assignments,
        AgendaKind.exam => CourseTab.exams,
        AgendaKind.projectPhase => CourseTab.projects,
        _ => CourseTab.overview,
      };
      context.push(Routes.course(courseId, tab: tab));
    }

    return AppCard(
      onTap: open,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: AppSpacing.md12),
      child: Row(
        children: [
          IconCircle(icon: item.icon, color: color, size: 36, iconSize: 19),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title, style: text.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(item.subtitle, style: text.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 76),
            child: Text(
              item.trailing,
              textAlign: TextAlign.end,
              style: text.labelSmall?.copyWith(color: color, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
