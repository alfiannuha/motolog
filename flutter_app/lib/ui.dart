import 'package:flutter/material.dart';

import 'api.dart';

abstract final class MotoSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 48;
}

abstract final class MotoDims {
  static const double cardRadius = 20;
  static const double controlRadius = 12;
  static const double pillRadius = 999;
  static const double buttonHeight = 52;
  static const double minTouch = 48;
  static const double iconSmall = 16;
  static const double iconRegular = 24;
  static const double iconLarge = 32;
}

abstract final class MotoType {
  static const double caption = 12;
  static const double label = 13;
  static const double body = 14;
  static const double title = 16;
  static const double heading = 20;
  static const double stat = 28;
  static const double odometer = 40;

  static const TextStyle odometerStyle = TextStyle(
    fontSize: odometer,
    fontWeight: FontWeight.w800,
    height: 1.05,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}

@immutable
class MotoLogTokens extends ThemeExtension<MotoLogTokens> {
  const MotoLogTokens({
    required this.background,
    required this.surface,
    required this.surfaceAlt,
    required this.textPrimary,
    required this.textSecondary,
    required this.accent,
    required this.filledButton,
    required this.outline,
    required this.statusHealthy,
    required this.statusWarning,
    required this.statusOverdue,
    required this.onAccent,
  });

  final Color background;
  final Color surface;
  final Color surfaceAlt;
  final Color textPrimary;
  final Color textSecondary;
  final Color accent;
  final Color filledButton;
  final Color outline;
  final Color statusHealthy;
  final Color statusWarning;
  final Color statusOverdue;
  final Color onAccent;

  static const dark = MotoLogTokens(
    background: Color(0xFF08090B),
    surface: Color(0xFF1C1C1E),
    surfaceAlt: Color(0xFF2C2C2E),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xFF98989F),
    accent: Color(0xFF0A84FF),
    filledButton: Color(0xFF0071E3),
    outline: Color(0xFF2C2C2E),
    statusHealthy: Color(0xFF30D158),
    statusWarning: Color(0xFFFFB340),
    statusOverdue: Color(0xFFFF6961),
    onAccent: Color(0xFFFFFFFF),
  );

  static const light = MotoLogTokens(
    background: Color(0xFFF2F2F7),
    surface: Color(0xFFFFFFFF),
    surfaceAlt: Color(0xFFE5E5EA),
    textPrimary: Color(0xFF111114),
    textSecondary: Color(0xFF5C5C62),
    accent: Color(0xFF0066D6),
    filledButton: Color(0xFF0066D6),
    outline: Color(0xFFE5E5EA),
    statusHealthy: Color(0xFF047857),
    statusWarning: Color(0xFF92610A),
    statusOverdue: Color(0xFFB91C1C),
    onAccent: Color(0xFFFFFFFF),
  );

  static MotoLogTokens forBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;

  static MotoLogTokens of(BuildContext context) =>
      Theme.of(context).extension<MotoLogTokens>() ??
      forBrightness(Theme.of(context).brightness);

  @override
  MotoLogTokens copyWith({
    Color? background,
    Color? surface,
    Color? surfaceAlt,
    Color? textPrimary,
    Color? textSecondary,
    Color? accent,
    Color? filledButton,
    Color? outline,
    Color? statusHealthy,
    Color? statusWarning,
    Color? statusOverdue,
    Color? onAccent,
  }) {
    return MotoLogTokens(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      accent: accent ?? this.accent,
      filledButton: filledButton ?? this.filledButton,
      outline: outline ?? this.outline,
      statusHealthy: statusHealthy ?? this.statusHealthy,
      statusWarning: statusWarning ?? this.statusWarning,
      statusOverdue: statusOverdue ?? this.statusOverdue,
      onAccent: onAccent ?? this.onAccent,
    );
  }

  @override
  MotoLogTokens lerp(MotoLogTokens? other, double t) {
    if (other == null) return this;
    return MotoLogTokens(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      filledButton: Color.lerp(filledButton, other.filledButton, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      statusHealthy: Color.lerp(statusHealthy, other.statusHealthy, t)!,
      statusWarning: Color.lerp(statusWarning, other.statusWarning, t)!,
      statusOverdue: Color.lerp(statusOverdue, other.statusOverdue, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
    );
  }
}

extension MotoLogContext on BuildContext {
  MotoLogTokens get tokens => MotoLogTokens.of(this);

  bool get motionDisabled => MediaQuery.disableAnimationsOf(this);

  Duration motionDuration(Duration duration) =>
      motionDisabled ? Duration.zero : duration;
}

TextStyle odometerTextStyle(BuildContext context) =>
    MotoType.odometerStyle.copyWith(color: context.tokens.textPrimary);

ThemeData buildMotoLogTheme(Brightness brightness) {
  final tokens = MotoLogTokens.forBrightness(brightness);
  final scheme = ColorScheme.fromSeed(
    seedColor: tokens.filledButton,
    brightness: brightness,
  ).copyWith(
    primary: tokens.accent,
    onPrimary: tokens.onAccent,
    onSurface: tokens.textPrimary,
    onSurfaceVariant: tokens.textSecondary,
    surface: tokens.surface,
    surfaceContainerHighest: tokens.surfaceAlt,
    outlineVariant: tokens.outline,
  );
  final base = ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: tokens.background,
    materialTapTargetSize: MaterialTapTargetSize.padded,
    extensions: [tokens],
    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: tokens.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(MotoDims.cardRadius),
        side: BorderSide(color: tokens.outline),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: tokens.background,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: tokens.textPrimary,
        fontSize: MotoType.heading,
        fontWeight: FontWeight.w800,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: tokens.surface,
      indicatorColor: tokens.accent.withValues(alpha: 0.14),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: tokens.surface,
      isDense: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MotoDims.controlRadius),
        borderSide: BorderSide(color: tokens.outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MotoDims.controlRadius),
        borderSide: BorderSide(color: tokens.outline),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: MotoSpacing.md,
        vertical: MotoSpacing.lg,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: tokens.filledButton,
        foregroundColor: tokens.onAccent,
        minimumSize: const Size(MotoDims.minTouch, MotoDims.buttonHeight),
        textStyle: const TextStyle(
          fontSize: MotoType.title,
          fontWeight: FontWeight.w700,
        ),
        shape: const StadiumBorder(),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(MotoDims.minTouch, MotoDims.buttonHeight),
        textStyle: const TextStyle(
          fontSize: MotoType.title,
          fontWeight: FontWeight.w600,
        ),
        shape: const StadiumBorder(),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
    ),
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: tokens.textPrimary,
      displayColor: tokens.textPrimary,
    ),
  );
}

String statusLabel(String status) {
  switch (status) {
    case 'critical':
      return 'Overdue';
    case 'warning':
      return 'Segera';
    case 'healthy':
      return 'Aman';
    default:
      return 'Belum diatur';
  }
}

IconData statusIcon(String status) {
  switch (status) {
    case 'critical':
      return Icons.warning_amber_rounded;
    case 'warning':
      return Icons.schedule_rounded;
    case 'healthy':
      return Icons.check_circle_outline_rounded;
    default:
      return Icons.remove_circle_outline_rounded;
  }
}

Color statusColor(BuildContext context, String status) {
  final tokens = context.tokens;
  switch (status) {
    case 'critical':
      return tokens.statusOverdue;
    case 'warning':
      return tokens.statusWarning;
    case 'healthy':
      return tokens.statusHealthy;
    default:
      return tokens.textSecondary;
  }
}

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});
  final String status;

  @override
  Widget build(BuildContext context) {
    final color = statusColor(context, status);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: MotoSpacing.sm,
        vertical: MotoSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(MotoDims.pillRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(statusIcon(status), size: MotoDims.iconSmall, color: color),
          const SizedBox(width: MotoSpacing.xs),
          Text(
            statusLabel(status),
            style: TextStyle(
              color: color,
              fontSize: MotoType.caption,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class ErrorBox extends StatelessWidget {
  const ErrorBox({super.key, required this.message, this.onRetry});
  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(MotoSpacing.md),
      decoration: BoxDecoration(
        color: scheme.errorContainer.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(MotoDims.controlRadius),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: scheme.onErrorContainer,
                fontSize: MotoType.label,
              ),
            ),
          ),
          if (onRetry != null)
            TextButton(onPressed: onRetry, child: const Text('Coba lagi')),
        ],
      ),
    );
  }
}

void showSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

String errorMessage(Object error) =>
    error is ApiException ? error.message : 'Terjadi kesalahan.';

Future<bool> confirmAction(
  BuildContext context, {
  required String title,
  required String message,
  String confirmLabel = 'Ya',
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return result == true;
}

Future<String?> pickDateString(BuildContext context, {String? initial}) async {
  final parsed = initial == null ? null : DateTime.tryParse(initial);
  final picked = await showDatePicker(
    context: context,
    initialDate: parsed ?? DateTime.now(),
    firstDate: DateTime(1990),
    lastDate: DateTime(2100),
  );
  if (picked == null) return null;
  return '${picked.year.toString().padLeft(4, '0')}-'
      '${picked.month.toString().padLeft(2, '0')}-'
      '${picked.day.toString().padLeft(2, '0')}';
}

Future<void> showFormDialog({
  required BuildContext context,
  required String title,
  required WidgetBuilder builder,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) => Padding(
      padding: EdgeInsets.only(
        left: MotoSpacing.lg,
        right: MotoSpacing.lg,
        bottom: MediaQuery.of(context).viewInsets.bottom + MotoSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: MotoSpacing.md),
            builder(context),
          ],
        ),
      ),
    ),
  );
}
