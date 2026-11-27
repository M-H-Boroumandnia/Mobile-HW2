import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/utils/calendar_system.dart';
import '../../data/database/app_database.dart';
import '../../data/services/media_service.dart';
import '../../domain/enums.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/labels.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/feedback.dart';
import '../../shared/widgets/form_fields.dart';
import '../../shared/widgets/image_pick.dart';
import '../../shared/widgets/pickers.dart';

Future<bool> showEventForm(BuildContext context, {Event? event, DateTime? initialDate}) async {
  final result = await showAppSheet<bool>(context, (_) => _EventForm(event: event, initialDate: initialDate));
  return result ?? false;
}

Future<void> showEventDetails(BuildContext context, Event event) {
  return showAppSheet<void>(context, (_) => _EventDetails(eventId: event.id));
}

class _EventForm extends ConsumerStatefulWidget {
  const _EventForm({this.event, this.initialDate});

  final Event? event;
  final DateTime? initialDate;

  @override
  ConsumerState<_EventForm> createState() => _EventFormState();
}

class _EventFormState extends ConsumerState<_EventForm> {
  final _formKey = GlobalKey<FormState>();
  late final Event? _e = widget.event;
  late final _title = TextEditingController(text: _e?.title);
  late final _description = TextEditingController(text: _e?.description);
  late final _location = TextEditingController(text: _e?.location);
  late final _organizer = TextEditingController(text: _e?.organizer);
  late EventCategory _category = _e == null ? EventCategory.seminar : EventCategory.parse(_e.category);
  late DateTime _date =
      _e?.eventDate ??
      dateOnly(widget.initialDate ?? DateTime.now().add(const Duration(days: 1))).add(const Duration(hours: 16));
  late bool _reminder = _e?.hasReminder ?? true;
  late String? _poster = _e?.posterPath;
  bool _saved = false;
  late final MediaService _media;

  @override
  void initState() {
    super.initState();
    _media = ref.read(mediaServiceProvider);
  }

  @override
  void dispose() {
    for (final c in [_title, _description, _location, _organizer]) {
      c.dispose();
    }
    if (!_saved && _poster != _e?.posterPath) _media.delete(_poster);
    super.dispose();
  }

  Future<void> _pickPoster() async {
    final path = await pickImageFile(context, ref, prefix: 'poster');
    if (path == null) return;
    if (_poster != _e?.posterPath) await ref.read(mediaServiceProvider).delete(_poster);
    setState(() => _poster = path);
  }

  Future<void> _removePoster() async {
    if (_poster != _e?.posterPath) await ref.read(mediaServiceProvider).delete(_poster);
    setState(() => _poster = null);
  }

  String? _orNull(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    await ref
        .read(repositoryProvider)
        .saveEvent(
          EventsCompanion(
            id: _e == null ? const Value.absent() : Value(_e.id),
            title: Value(_title.text.trim()),
            description: Value(_orNull(_description)),
            category: Value(_category.name),
            eventDate: Value(_date),
            location: Value(_location.text.trim()),
            hasReminder: Value(_reminder),
            organizer: Value(_orNull(_organizer)),
            posterPath: Value(_poster),
          ),
        );
    _saved = true;
    if (_e?.posterPath != _poster) await ref.read(mediaServiceProvider).delete(_e?.posterPath);
    if (mounted) Navigator.of(context).pop(true);
  }

  Future<void> _delete() async {
    final l = AppLocalizations.of(context);
    final ok = await showConfirmDialog(
      context,
      title: l.deleteEventTitle,
      message: l.deleteEventBody,
      confirmLabel: l.delete,
    );
    if (!ok) return;
    await ref.read(repositoryProvider).deleteEvent(_e!.id);
    await ref.read(mediaServiceProvider).delete(_e.posterPath);
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final editing = _e != null;
    return SheetScaffold(
      title: editing ? l.eventFormEdit : l.eventFormNew,
      primaryLabel: l.save,
      onPrimary: _save,
      secondaryLabel: editing ? l.delete : null,
      onSecondary: editing ? _delete : null,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextField(label: l.fieldTitle, controller: _title, required: true),
            const FormGap(),
            DropdownField<EventCategory>(
              label: l.fieldCategory,
              value: _category,
              items: EventCategory.values,
              labelOf: l.category,
              leadingOf: (c) => Icon(categoryIcon(c), size: 18, color: context.tokens.primary),
              onChanged: (c) => setState(() => _category = c ?? _category),
            ),
            const FormGap(),
            PickerField(
              label: '${l.fieldDate} / ${l.fieldTime}',
              value: '${fmt.fullDate(_date)} • ${fmt.time(_date)}',
              icon: Icons.event_outlined,
              onTap: () async {
                final picked = await pickDateTime(context, _date);
                if (picked != null) setState(() => _date = picked);
              },
            ),
            const FormGap(),
            AppTextField(label: l.fieldLocation, controller: _location, required: true),
            const FormGap(),
            AppTextField(label: '${l.fieldOrganizer} ${l.optionalSuffix}', controller: _organizer),
            const FormGap(),
            AppTextField(label: l.fieldDescription, controller: _description, maxLines: 3),
            const FormGap(),
            FieldLabel(l.eventPoster),
            if (MediaService.exists(_poster)) ...[
              EventPoster(path: _poster!),
              Row(
                children: [
                  TextButton.icon(
                    onPressed: _pickPoster,
                    icon: const Icon(Icons.image_outlined, size: 18),
                    label: Text(l.changePoster),
                  ),
                  TextButton.icon(
                    onPressed: _removePoster,
                    style: TextButton.styleFrom(foregroundColor: context.tokens.error),
                    icon: const Icon(Icons.delete_outline_rounded, size: 18),
                    label: Text(l.removePoster),
                  ),
                ],
              ),
            ] else
              OutlinedButton.icon(
                onPressed: _pickPoster,
                icon: const Icon(Icons.add_photo_alternate_outlined),
                label: Text(l.addPoster),
                style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(64)),
              ),
            const SizedBox(height: AppSpacing.sm),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: _reminder,
              onChanged: (v) => setState(() => _reminder = v),
              title: Text(l.fieldReminder, style: Theme.of(context).textTheme.titleSmall),
              secondary: Icon(Icons.notifications_active_outlined, color: context.tokens.primary),
            ),
          ],
        ),
      ),
    );
  }
}

class _EventDetails extends ConsumerWidget {
  const _EventDetails({required this.eventId});

  final int eventId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final c = context.colors;
    final t = c.tokens;
    final text = Theme.of(context).textTheme;
    final event = ref.watch(snapshotProvider).value?.events.where((e) => e.id == eventId).firstOrNull;
    if (event == null) return const SizedBox(height: 120);
    final category = EventCategory.parse(event.category);
    final color = c.kindColor(AgendaKind.event);

    Widget line(IconData icon, String value) => Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Icon(icon, size: 18, color: t.onSurfaceVariant),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(value, style: text.bodyLarge)),
        ],
      ),
    );

    return SheetScaffold(
      title: event.title,
      primaryLabel: l.edit,
      onPrimary: () async {
        final navigator = Navigator.of(context)..pop();
        await showEventForm(navigator.context, event: event);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (MediaService.exists(event.posterPath)) ...[
            EventPoster(path: event.posterPath!, expandable: true),
            const SizedBox(height: AppSpacing.md),
          ],
          AppTag(
            label: l.category(category),
            icon: categoryIcon(category),
            foreground: color,
            background: c.accentContainer(AppHues.event),
            minWidth: 0,
          ),
          const SizedBox(height: AppSpacing.md),
          line(Icons.event_outlined, '${fmt.fullDate(event.eventDate)} • ${fmt.time(event.eventDate)}'),
          line(Icons.place_outlined, event.location),
          if (event.organizer != null) line(Icons.groups_outlined, event.organizer!),
          if (event.description != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(event.description!, style: text.bodyMedium?.copyWith(color: t.onSurfaceVariant, height: 1.7)),
          ],
          const SizedBox(height: AppSpacing.sm),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: event.hasReminder,
            onChanged: (v) => ref.read(repositoryProvider).setEventReminder(event.id, v),
            title: Text(l.fieldReminder, style: text.titleSmall),
            secondary: Icon(Icons.notifications_active_outlined, color: t.primary),
          ),
        ],
      ),
    );
  }
}

class EventPoster extends StatelessWidget {
  const EventPoster({super.key, required this.path, this.expandable = false});

  final String path;
  final bool expandable;

  @override
  Widget build(BuildContext context) {
    final image = ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 240),
        child: Image.file(File(path), width: double.infinity, fit: BoxFit.cover, cacheWidth: 1200),
      ),
    );
    if (!expandable) return image;
    return GestureDetector(
      onTap: () => showDialog<void>(
        context: context,
        barrierColor: Colors.black.withValues(alpha: 0.9),
        builder: (context) => GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: InteractiveViewer(child: Center(child: Image.file(File(path)))),
        ),
      ),
      child: image,
    );
  }
}
