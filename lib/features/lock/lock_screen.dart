import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/brand_logo.dart';
import '../../shared/widgets/controls.dart';

class LockScreen extends ConsumerStatefulWidget {
  const LockScreen({super.key, this.setupMode = false});

  final bool setupMode;

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> with SingleTickerProviderStateMixin {
  static const _length = 4;

  late final AnimationController _shake = AnimationController(vsync: this, duration: const Duration(milliseconds: 420));
  String _pin = '';
  String? _firstEntry;
  String? _error;

  bool get _biometricAvailable {
    final s = ref.read(settingsProvider);
    return !widget.setupMode && s.pinEnabled && s.biometricEnabled;
  }

  @override
  void initState() {
    super.initState();
    if (_biometricAvailable) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _biometric());
    }
  }

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  Future<void> _biometric() async {
    final l = AppLocalizations.of(context);
    final ok = await ref.read(authServiceProvider).authenticate(l.biometricReason);
    if (ok && mounted) context.go(Routes.home);
  }

  void _press(String digit) {
    if (_pin.length >= _length) return;
    unawaited(HapticFeedback.selectionClick());
    setState(() {
      _pin += digit;
      _error = null;
    });
    if (_pin.length == _length) {
      Future<void>.delayed(const Duration(milliseconds: 120), _submit);
    }
  }

  void _backspace() {
    if (_pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  Future<void> _submit() async {
    final l = AppLocalizations.of(context);
    final settings = ref.read(settingsProvider.notifier);
    if (!widget.setupMode) {
      if (settings.verifyPin(_pin)) {
        context.go(Routes.home);
      } else {
        _fail(l.lockWrongPin);
      }
      return;
    }
    if (_firstEntry == null) {
      setState(() {
        _firstEntry = _pin;
        _pin = '';
      });
      return;
    }
    if (_firstEntry == _pin) {
      await settings.setPin(_pin);
      if (mounted) context.pop(true);
    } else {
      setState(() => _firstEntry = null);
      _fail(l.pinMismatch);
    }
  }

  void _fail(String message) {
    unawaited(HapticFeedback.heavyImpact());
    unawaited(_shake.forward(from: 0));
    setState(() {
      _error = message;
      _pin = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final fmt = ref.watch(formatterProvider);
    final text = Theme.of(context).textTheme;
    final confirming = widget.setupMode && _firstEntry != null;
    final title = widget.setupMode ? (confirming ? l.pinConfirmTitle : l.pinSetupTitle) : l.lockTitle;
    final subtitle = widget.setupMode ? (confirming ? l.pinConfirmSubtitle : l.pinSetupSubtitle) : l.lockSubtitle;

    return Scaffold(
      appBar: widget.setupMode ? AppBar(backgroundColor: t.background, leading: const CloseButton()) : null,
      body: SafeArea(
        child: ContentWidth(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(32, 28, 32, 36),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const BrandLogoCard(size: 76),
                      const SizedBox(height: AppSpacing.md),
                      Text(title, style: text.headlineSmall),
                      const SizedBox(height: AppSpacing.xs),
                      Text(subtitle, style: text.bodyLarge?.copyWith(color: t.disabled)),
                      const SizedBox(height: 18),
                      AnimatedBuilder(
                        animation: _shake,
                        builder: (context, child) => Transform.translate(
                          offset: Offset(math.sin(_shake.value * math.pi * 6) * 10 * (1 - _shake.value), 0),
                          child: child,
                        ),
                        child: _PinDots(filled: _pin.length, length: _length, error: _error != null),
                      ),
                      SizedBox(
                        height: 28,
                        child: Center(
                          child: Text(_error ?? '', style: text.labelMedium?.copyWith(color: t.error)),
                        ),
                      ),
                      _NumPad(
                        digitLabel: (d) => fmt.digits('$d'),
                        onDigit: (d) => _press('$d'),
                        onBackspace: _backspace,
                        backspaceTooltip: l.deleteDigit,
                        onBiometric: _biometricAvailable ? _biometric : null,
                      ),
                      if (_biometricAvailable) ...[
                        const SizedBox(height: 28),
                        SizedBox(
                          width: 268,
                          height: 48,
                          child: OutlinedButton.icon(
                            onPressed: _biometric,
                            icon: const Icon(Icons.fingerprint_rounded, size: 20),
                            label: Text(l.lockBiometric),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: t.primaryContainer,
                              foregroundColor: t.primary,
                              side: BorderSide(color: context.colors.inProgress.border),
                              shape: const StadiumBorder(),
                              textStyle: text.labelLarge,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PinDots extends StatelessWidget {
  const _PinDots({required this.filled, required this.length, required this.error});

  final int filled;
  final int length;
  final bool error;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < length; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 14,
              height: 14,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: i < filled ? t.primary : t.surface,
                border: Border.all(color: error ? t.error : (i < filled ? t.primary : t.outline), width: 2),
              ),
            ),
        ],
      ),
    );
  }
}

class _NumPad extends StatelessWidget {
  const _NumPad({
    required this.digitLabel,
    required this.onDigit,
    required this.onBackspace,
    required this.backspaceTooltip,
    this.onBiometric,
  });

  final String Function(int) digitLabel;
  final ValueChanged<int> onDigit;
  final VoidCallback onBackspace;
  final String backspaceTooltip;
  final VoidCallback? onBiometric;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    Widget key(int d) => _PadKey(label: digitLabel(d), onTap: () => onDigit(d));
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        children: [
          for (final row in const [
            [1, 2, 3],
            [4, 5, 6],
            [7, 8, 9],
          ]) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (final (i, d) in row.indexed) ...[if (i > 0) const SizedBox(width: 32), key(d)],
              ],
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              onBiometric == null
                  ? const SizedBox(width: 68, height: 68)
                  : _PadKey(
                      icon: Icons.fingerprint_rounded,
                      onTap: onBiometric!,
                      background: t.primaryContainer,
                      border: context.colors.inProgress.border,
                      foreground: t.primary,
                    ),
              const SizedBox(width: 32),
              key(0),
              const SizedBox(width: 32),
              Tooltip(
                message: backspaceTooltip,
                child: _PadKey(
                  icon: Icons.backspace_outlined,
                  onTap: onBackspace,
                  background: Colors.transparent,
                  border: Colors.transparent,
                  foreground: t.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PadKey extends StatelessWidget {
  const _PadKey({this.label, this.icon, required this.onTap, this.background, this.border, this.foreground});

  final String? label;
  final IconData? icon;
  final VoidCallback onTap;
  final Color? background;
  final Color? border;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Material(
      color: background ?? t.surface,
      shape: CircleBorder(side: BorderSide(color: border ?? t.outlineVariant)),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 68,
          height: 68,
          child: Center(
            child: label != null
                ? Text(label!, style: Theme.of(context).textTheme.headlineMedium?.copyWith(height: 1))
                : Icon(icon, color: foreground, size: 24),
          ),
        ),
      ),
    );
  }
}
