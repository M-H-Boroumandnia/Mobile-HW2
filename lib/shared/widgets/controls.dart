import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.actionLabel, this.onAction});

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SizedBox(
      height: 32,
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: text.titleMedium?.copyWith(fontSize: 14),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (actionLabel != null)
            InkWell(
              borderRadius: BorderRadius.circular(AppRadius.sm),
              onTap: onAction,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(actionLabel!, style: text.labelMedium?.copyWith(color: context.tokens.primary)),
                    Icon(Icons.chevron_right_rounded, size: 16, color: context.tokens.primary),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class SegmentedTabs<T> extends StatelessWidget {
  const SegmentedTabs({
    super.key,
    required this.values,
    required this.selected,
    required this.labelOf,
    required this.onChanged,
    this.height = 38,
    this.dense = false,
  });

  final List<T> values;
  final T selected;
  final String Function(T) labelOf;
  final ValueChanged<T> onChanged;
  final double height;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    return Container(
      height: height,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: dense ? t.surfaceContainerHigh : t.surfaceContainerLow,
        borderRadius: BorderRadius.circular(dense ? AppRadius.sm : 10),
        border: Border.all(color: t.outlineVariant),
      ),
      child: Row(
        children: [
          for (final value in values)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 1),
                child: _Segment(
                  label: labelOf(value),
                  selected: value == selected,
                  dense: dense,
                  onTap: () => onChanged(value),
                  textStyle: dense ? text.labelSmall : text.bodySmall,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.dense,
    required this.textStyle,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool dense;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final bg = selected ? (dense ? t.surface : t.primaryContainer) : Colors.transparent;
    return Semantics(
      selected: selected,
      button: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(dense ? 6 : AppRadius.sm),
          border: selected && dense ? Border.all(color: t.outlineVariant) : null,
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(dense ? 6 : AppRadius.sm),
          onTap: onTap,
          child: Center(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textStyle?.copyWith(
                color: selected ? t.primary : t.onSurfaceVariant,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AppChip extends StatelessWidget {
  const AppChip({super.key, required this.label, required this.selected, required this.onTap, this.filled = false});

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final Color bg;
    final Color fg;
    final Color border;
    if (!selected) {
      bg = t.surfaceContainerLow;
      fg = t.onSurfaceVariant;
      border = t.outlineVariant;
    } else if (filled) {
      bg = t.primary;
      fg = t.onPrimary;
      border = t.primary;
    } else {
      bg = t.primaryContainer;
      fg = t.primary;
      border = t.primary;
    }
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: bg,
        shape: StadiumBorder(side: BorderSide(color: border)),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minWidth: 82, minHeight: 32),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            alignment: Alignment.center,
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: fg, fontWeight: selected ? FontWeight.w700 : FontWeight.w400),
            ),
          ),
        ),
      ),
    );
  }
}

class ChipBar extends StatelessWidget {
  const ChipBar({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          for (final (i, chip) in children.indexed) ...[if (i > 0) const SizedBox(width: AppSpacing.sm), chip],
        ],
      ),
    );
  }
}

class SettingsRow extends StatelessWidget {
  const SettingsRow({
    super.key,
    required this.icon,
    required this.title,
    this.iconColor,
    this.value,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final Color? iconColor;
  final String? value;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    return Material(
      color: t.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        side: BorderSide(color: t.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 52),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(
              children: [
                Icon(icon, size: 20, color: iconColor ?? t.primary),
                const SizedBox(width: 10),
                Expanded(child: Text(title, style: text.titleSmall)),
                if (value != null)
                  Flexible(
                    child: Text(
                      value!,
                      style: text.bodySmall,
                      textAlign: TextAlign.end,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                if (trailing != null) ...[const SizedBox(width: AppSpacing.sm), trailing!],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LabeledSwitch extends StatelessWidget {
  const LabeledSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    required this.onLabel,
    required this.offLabel,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String onLabel;
  final String offLabel;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value ? onLabel : offLabel,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(color: value ? t.primary : t.onSurfaceVariant),
        ),
        const SizedBox(width: AppSpacing.sm),
        SizedBox(
          height: 28,
          child: FittedBox(
            child: Switch(value: value, onChanged: onChanged),
          ),
        ),
      ],
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.color,
    this.actionLabel,
    this.onAction,
    this.compact = false,
  });

  final IconData icon;
  final String title;
  final String body;
  final Color? color;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final accent = c.accent(color ?? c.tokens.primary);
    final text = Theme.of(context).textTheme;
    final circle = compact ? 72.0 : 120.0;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: compact ? AppSpacing.md : AppSpacing.xxl, horizontal: AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: circle,
            height: circle,
            decoration: BoxDecoration(color: c.accentContainer(color ?? c.tokens.primary), shape: BoxShape.circle),
            child: Icon(icon, color: accent, size: compact ? 28 : 40),
          ),
          SizedBox(height: compact ? AppSpacing.md12 : AppSpacing.lg),
          Text(title, style: text.titleLarge, textAlign: TextAlign.center),
          const SizedBox(height: AppSpacing.xs),
          Text(body, style: text.bodySmall, textAlign: TextAlign.center),
          if (actionLabel != null) ...[
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              width: 180,
              height: 40,
              child: FilledButton(
                onPressed: onAction,
                style: FilledButton.styleFrom(
                  backgroundColor: color ?? c.tokens.primary,
                  foregroundColor: c.isDark ? c.tokens.background : Colors.white,
                  minimumSize: const Size(180, 40),
                ),
                child: Text(actionLabel!),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class ContentWidth extends StatelessWidget {
  const ContentWidth({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSizes.maxContentWidth),
        child: child,
      ),
    );
  }
}
