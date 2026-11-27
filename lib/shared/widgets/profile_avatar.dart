import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../data/services/media_service.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.name, required this.photoPath, this.size = 54});

  final String name;
  final String? photoPath;
  final double size;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final hasPhoto = MediaService.exists(photoPath);
    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: t.primaryContainer,
        shape: BoxShape.circle,
        border: Border.all(color: t.outlineVariant),
      ),
      alignment: Alignment.center,
      child: hasPhoto
          ? Image.file(File(photoPath!), width: size, height: size, fit: BoxFit.cover, cacheWidth: (size * 3).round())
          : name.trim().isEmpty
          ? Icon(Icons.person_outline_rounded, color: t.primary, size: size * 0.48)
          : Text(
              name.trim().characters.first,
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(color: t.primary, height: 1, fontSize: size * 0.4),
            ),
    );
  }
}
