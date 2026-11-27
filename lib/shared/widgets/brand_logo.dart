import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

class BrandLogoCard extends StatelessWidget {
  const BrandLogoCard({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(size * 0.25),
        border: Border.all(color: t.outlineVariant),
        boxShadow: context.colors.isDark
            ? null
            : const [BoxShadow(color: Color(0x140F172A), offset: Offset(0, 8), blurRadius: 24)],
      ),
      padding: EdgeInsets.all(size * 0.12),
      child: Image.asset('assets/images/logo.png', filterQuality: FilterQuality.medium),
    );
  }
}
