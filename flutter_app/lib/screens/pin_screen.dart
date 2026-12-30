import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api.dart';
import '../app/app_providers.dart';
import '../app/router.dart';
import '../components.dart';
import '../ui.dart';

class PinScreen extends ConsumerStatefulWidget {
  const PinScreen({super.key});

  @override
  ConsumerState<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends ConsumerState<PinScreen> {
  String _pin = '';
  bool _busy = false;
  String? _error;

  Future<void> _submit() async {
    if (_pin.length != 6 || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final auth = ref.read(apiProvider);
      final data = await auth.call('auth.login', {'pin': _pin});
      final token = (data as Map<String, dynamic>)['token'] as String;
      await auth.saveToken(token);
      if (!mounted) return;
      appRouter.go('/home');
    } on ApiException catch (error) {
      if (!mounted) return;
      HapticFeedback.heavyImpact();
      setState(() {
        _busy = false;
        _pin = '';
        _error = error.message;
      });
    }
  }

  void _tapDigit(String digit) {
    if (_busy || _pin.length >= 6) return;
    HapticFeedback.lightImpact();
    setState(() {
      _pin += digit;
      _error = null;
    });
    if (_pin.length == 6) _submit();
  }

  void _backspace() {
    if (_busy || _pin.isEmpty) return;
    HapticFeedback.lightImpact();
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  Widget _key(MotoLogTokens tokens, String label) {
    if (label.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.all(MotoSpacing.xs),
      child: SizedBox(
        height: 60,
        child: Semantics(
          button: true,
          label: 'Angka $label',
          child: Pressable(
            onTap: _busy ? null : () => _tapDigit(label),
            borderRadius: BorderRadius.circular(MotoDims.controlRadius),
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: tokens.surfaceAlt,
                borderRadius: BorderRadius.circular(MotoDims.controlRadius),
                border: Border.all(color: tokens.outline),
              ),
              child: Text(
                label,
                style: MotoType.sectionHeading.copyWith(
                  color: tokens.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _backspaceKey(MotoLogTokens tokens) {
    return Padding(
      padding: const EdgeInsets.all(MotoSpacing.xs),
      child: SizedBox(
        height: 60,
        child: Semantics(
          button: true,
          label: 'Hapus angka',
          child: Pressable(
            onTap: _busy ? null : _backspace,
            borderRadius: BorderRadius.circular(MotoDims.controlRadius),
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(MotoDims.controlRadius),
                border: Border.all(color: tokens.outline),
              ),
              child: Icon(
                Icons.backspace_outlined,
                color: tokens.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final rows = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', 'hapus'],
    ];
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: MotoSpacing.screen,
              vertical: MotoSpacing.lg,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - MotoSpacing.lg * 2,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 340),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: tokens.accent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Icon(
                          Icons.two_wheeler_rounded,
                          size: 34,
                          color: tokens.onAccent,
                        ),
                      ),
                      const SizedBox(height: MotoSpacing.md),
                      Text(
                        'MotoLog',
                        style: MotoType.pageTitle.copyWith(
                          color: tokens.textPrimary,
                        ),
                      ),
                      const SizedBox(height: MotoSpacing.xs),
                      Text(
                        'Masukkan PIN 6 angka',
                        style: MotoType.bodyStyle.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                      const SizedBox(height: MotoSpacing.xl),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(6, (index) {
                          final filled = index < _pin.length;
                          return AnimatedContainer(
                            duration: context.motionFast,
                            curve: MotoMotion.standardCurve,
                            width: filled ? 18 : 14,
                            height: filled ? 18 : 14,
                            margin: const EdgeInsets.symmetric(
                              horizontal: MotoSpacing.sm,
                            ),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: filled
                                  ? tokens.accent
                                  : Colors.transparent,
                              border: Border.all(
                                color: filled ? tokens.accent : tokens.outline,
                                width: 1.5,
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: MotoSpacing.md),
                      SizedBox(
                        height: 24,
                        child: AnimatedSwitcher(
                          duration: context.motionFast,
                          child: _busy
                              ? SizedBox(
                                  key: const ValueKey('busy'),
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: tokens.accent,
                                  ),
                                )
                              : Text(
                                  _error ?? '',
                                  key: ValueKey(_error ?? ''),
                                  style: MotoType.captionStyle.copyWith(
                                    color: tokens.statusOverdue,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: MotoSpacing.sm),
                      for (final row in rows)
                        Row(
                          children: [
                            for (final label in row)
                              Expanded(
                                child: label == 'hapus'
                                    ? _backspaceKey(tokens)
                                    : _key(tokens, label),
                              ),
                          ],
                        ),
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
