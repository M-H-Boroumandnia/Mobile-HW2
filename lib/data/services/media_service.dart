import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class MediaService {
  final _picker = ImagePicker();

  Future<String?> pickAndStore({required bool fromCamera, required String prefix}) async {
    final picked = await _picker.pickImage(
      source: fromCamera ? ImageSource.camera : ImageSource.gallery,
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 85,
      requestFullMetadata: false,
    );
    if (picked == null) return null;
    final dir = Directory(p.join((await getApplicationDocumentsDirectory()).path, 'media'));
    await dir.create(recursive: true);
    final target = p.join(dir.path, '${prefix}_${DateTime.now().millisecondsSinceEpoch}${p.extension(picked.path)}');
    await File(picked.path).copy(target);
    return target;
  }

  Future<void> delete(String? path) async {
    if (path == null) return;
    final file = File(path);
    if (await file.exists()) await file.delete();
  }

  static bool exists(String? path) => path != null && File(path).existsSync();
}
