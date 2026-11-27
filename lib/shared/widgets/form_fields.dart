import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../l10n/app_localizations.dart';

class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(bottom: 6, start: 2),
    child: Text(
      text,
      style: Theme.of(context).textTheme.labelMedium?.copyWith(color: Theme.of(context).colorScheme.onSurface),
    ),
  );
}

class FormGap extends StatelessWidget {
  const FormGap({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox(height: 14);
}

TextDirection? directionOfText(String text) {
  for (final rune in text.runes) {
    final rtl = (rune >= 0x0590 && rune <= 0x08FF) || (rune >= 0xFB1D && rune <= 0xFEFC);
    if (rtl) return TextDirection.rtl;
    final latin = (rune >= 0x41 && rune <= 0x5A) || (rune >= 0x61 && rune <= 0x7A) || (rune >= 0xC0 && rune <= 0x24F);
    if (latin) return TextDirection.ltr;
  }
  return null;
}

class AutoDirectionBuilder extends StatelessWidget {
  const AutoDirectionBuilder({super.key, required this.controller, required this.builder});

  final TextEditingController controller;
  final Widget Function(BuildContext context, TextDirection direction) builder;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) => builder(context, directionOfText(value.text) ?? Directionality.of(context)),
    );
  }
}

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.required = false,
    this.maxLines = 1,
    this.keyboardType,
    this.validator,
    this.textInputAction,
    this.inputFormatters,
    this.autofocus = false,
    this.textDirection,
  });

  final String label;
  final TextEditingController controller;
  final String? hint;
  final bool required;
  final int maxLines;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final bool autofocus;
  final TextDirection? textDirection;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label),
        AutoDirectionBuilder(
          controller: controller,
          builder: (context, direction) => TextFormField(
            controller: controller,
            maxLines: maxLines == 1 && keyboardType == null ? null : maxLines,
            minLines: 1,
            autofocus: autofocus,
            keyboardType: keyboardType ?? (maxLines > 1 ? TextInputType.multiline : TextInputType.text),
            textInputAction: textInputAction ?? (maxLines > 1 ? TextInputAction.newline : TextInputAction.next),
            inputFormatters: inputFormatters,
            textDirection: textDirection ?? direction,
            style: Theme.of(context).textTheme.bodyMedium,
            decoration: InputDecoration(hintText: hint),
            validator: validator ?? (required ? (v) => (v == null || v.trim().isEmpty) ? l.requiredField : null : null),
          ),
        ),
      ],
    );
  }
}

class PickerField extends StatelessWidget {
  const PickerField({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
    this.errorText,
  });

  final String label;
  final String value;
  final IconData icon;
  final VoidCallback onTap;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: InputDecorator(
            decoration: InputDecoration(
              errorText: errorText,
              suffixIcon: Icon(icon, size: 20, color: t.primary),
            ),
            child: Text(value, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ),
      ],
    );
  }
}

class DropdownField<T> extends StatelessWidget {
  const DropdownField({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.labelOf,
    required this.onChanged,
    this.leadingOf,
  });

  final String label;
  final T? value;
  final List<T> items;
  final String Function(T) labelOf;
  final ValueChanged<T?> onChanged;
  final Widget Function(T)? leadingOf;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label),
        DropdownButtonFormField<T>(
          initialValue: value,
          isExpanded: true,
          borderRadius: BorderRadius.circular(AppRadius.md),
          validator: (v) => v == null ? l.requiredField : null,
          items: [
            for (final item in items)
              DropdownMenuItem(
                value: item,
                child: Row(
                  children: [
                    if (leadingOf != null) ...[leadingOf!(item), const SizedBox(width: AppSpacing.sm)],
                    Expanded(
                      child: Text(
                        labelOf(item),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
          ],
          onChanged: onChanged,
        ),
      ],
    );
  }
}

class ColorSwatchPicker extends StatelessWidget {
  const ColorSwatchPicker({super.key, required this.colors, required this.selected, required this.onSelected});

  final List<Color> colors;
  final Color selected;
  final ValueChanged<Color> onSelected;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final color in colors)
          Semantics(
            selected: color == selected,
            button: true,
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => onSelected(color),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(color: color == selected ? t.onSurface : Colors.transparent, width: 2.5),
                ),
                child: color == selected ? const Icon(Icons.check_rounded, color: Colors.white, size: 20) : null,
              ),
            ),
          ),
      ],
    );
  }
}

class NumberStepper extends StatelessWidget {
  const NumberStepper({
    super.key,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    required this.display,
  });

  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;
  final String display;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    Widget button(IconData icon, bool enabled, int delta) => IconButton.filledTonal(
      onPressed: enabled ? () => onChanged(value + delta) : null,
      icon: Icon(icon, size: 18),
      style: IconButton.styleFrom(backgroundColor: t.primaryContainer, foregroundColor: t.primary),
    );
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: t.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: t.outlineVariant),
      ),
      child: Row(
        children: [
          button(Icons.remove_rounded, value > min, -1),
          Expanded(
            child: Text(display, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
          ),
          button(Icons.add_rounded, value < max, 1),
        ],
      ),
    );
  }
}
