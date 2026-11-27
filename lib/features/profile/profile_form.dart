import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/theme/app_tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/feedback.dart';
import '../../shared/widgets/form_fields.dart';
import '../../shared/widgets/image_pick.dart';
import '../../shared/widgets/profile_avatar.dart';

Future<void> showProfileForm(BuildContext context) => showAppSheet<void>(context, (_) => const _ProfileForm());

class _ProfileForm extends ConsumerStatefulWidget {
  const _ProfileForm();

  @override
  ConsumerState<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends ConsumerState<_ProfileForm> {
  late final _profile = ref.read(settingsProvider).profile;
  late final _name = TextEditingController(text: _profile.name);
  late final _major = TextEditingController(text: _profile.major);
  late final _faculty = TextEditingController(text: _profile.faculty);
  late final _number = TextEditingController(text: _profile.studentNumber);
  late final _year = TextEditingController(text: _profile.entryYear);
  late String? _photo = _profile.photoPath;

  @override
  void dispose() {
    for (final c in [_name, _major, _faculty, _number, _year]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final path = await pickImageFile(context, ref, prefix: 'profile');
    if (path == null) return;
    if (_photo != _profile.photoPath) await ref.read(mediaServiceProvider).delete(_photo);
    setState(() => _photo = path);
  }

  Future<void> _removePhoto() async {
    if (_photo != _profile.photoPath) await ref.read(mediaServiceProvider).delete(_photo);
    setState(() => _photo = null);
  }

  Future<void> _save() async {
    if (_photo != _profile.photoPath) await ref.read(mediaServiceProvider).delete(_profile.photoPath);
    await ref
        .read(settingsProvider.notifier)
        .updateProfile(
          _profile.copyWith(
            name: _name.text.trim(),
            major: _major.text.trim(),
            faculty: _faculty.text.trim(),
            studentNumber: _number.text.trim(),
            entryYear: _year.text.trim(),
            photoPath: () => _photo,
          ),
        );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return SheetScaffold(
      title: l.editProfile,
      primaryLabel: l.save,
      onPrimary: _save,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: _pickPhoto,
              child: ProfileAvatar(name: _name.text, photoPath: _photo, size: 96),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton.icon(
                onPressed: _pickPhoto,
                icon: const Icon(Icons.photo_camera_outlined, size: 18),
                label: Text(l.choosePhoto),
              ),
              if (_photo != null)
                TextButton.icon(
                  onPressed: _removePhoto,
                  style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
                  icon: const Icon(Icons.delete_outline_rounded, size: 18),
                  label: Text(l.removePhoto),
                ),
            ],
          ),
          const FormGap(),
          AppTextField(label: l.fieldName, controller: _name),
          const FormGap(),
          AppTextField(label: l.fieldMajor, controller: _major),
          const FormGap(),
          AppTextField(label: l.fieldFaculty, controller: _faculty),
          const FormGap(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: AppTextField(
                  label: l.fieldStudentNumber,
                  controller: _number,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: AppSpacing.md12),
              Expanded(
                flex: 2,
                child: AppTextField(label: l.fieldEntryYear, controller: _year, keyboardType: TextInputType.number),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
