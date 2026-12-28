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
  static const double screen = 20;
}

abstract final class MotoDims {
  static const double cardRadius = 20;
  static const double controlRadius = 12;
  static const double sheetRadius = 24;
  static const double pillRadius = 999;
  static const double buttonHeight = 52;
  static const double minTouch = 48;
  static const double iconSmall = 16;
  static const double iconRegular = 24;
  static const double iconLarge = 32;
}

/// Central motion tokens. Always resolve through [MotoLogContext.motionFast]
/// / `motionStandard` / `motionEmphasized` so Reduce Motion is respected.
abstract final class MotoMotion {
  static const fast = Duration(milliseconds: 120);
  static const standard = Duration(milliseconds: 240);
  static const emphasized = Duration(milliseconds: 420);
  static const standardCurve = Curves.easeOutCubic;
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
    letterSpacing: -0.5,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  // Shared text styles; color comes from MotoLogTokens via the theme.
  static const TextStyle pageTitle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w800,
    height: 1.15,
    letterSpacing: -0.4,
  );
  static const TextStyle sectionHeading = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );
  static const TextStyle cardTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    height: 1.25,
  );
  static const TextStyle bodyStyle = TextStyle(
    fontSize: body,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );
  static const TextStyle captionStyle = TextStyle(
    fontSize: caption,
    fontWeight: FontWeight.w500,
    height: 1.3,
  );
  static const TextStyle statStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    height: 1.1,
    letterSpacing: -0.3,
    fontFeatures: [FontFeature.tabularFigures()],
  );
  static const TextStyle statSmallStyle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    height: 1.15,
    fontFeatures: [FontFeature.tabularFigures()],
  );
  static const TextStyle overline = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: 0.6,
  );
}

@immutable
class MotoLogTokens extends ThemeExtension<MotoLogTokens> {
  const MotoLogTokens({
    required this.background,
    required this.backgroundAlt,
    required this.surface,
    required this.surfaceAlt,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.accent,
    required this.filledButton,
    required this.outline,
    required this.statusHealthy,
    required this.statusWarning,
    required this.statusOverdue,
    required this.statusInfo,
    required this.onAccent,
  });

  final Color background;
  final Color backgroundAlt;
  final Color surface;
  final Color surfaceAlt;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color accent;
  final Color filledButton;
  final Color outline;
  final Color statusHealthy;
  final Color statusWarning;
  final Color statusOverdue;
  final Color statusInfo;
  final Color onAccent;

  static const dark = MotoLogTokens(
    background: Color(0xFF0B0D10),
    backgroundAlt: Color(0xFF11151A),
    surface: Color(0xFF15191F),
    surfaceAlt: Color(0xFF1C222A),
    textPrimary: Color(0xFFF4F5F7),
    textSecondary: Color(0xFF9299A4),
    textMuted: Color(0xFF626B77),
    accent: Color(0xFFFF6B2C),
    filledButton: Color(0xFFFF6B2C),
    outline: Color(0xFF232A33),
    statusHealthy: Color(0xFF39C98A),
    statusWarning: Color(0xFFF5B942),
    statusOverdue: Color(0xFFF06464),
    statusInfo: Color(0xFF55A6F7),
    // Dark ink on orange for readable contrast.
    onAccent: Color(0xFF0B0D10),
  );

  static const light = MotoLogTokens(
    background: Color(0xFFF4F5F7),
    backgroundAlt: Color(0xFFEBEEF2),
    surface: Color(0xFFFFFFFF),
    surfaceAlt: Color(0xFFEEF1F5),
    textPrimary: Color(0xFF11151A),
    textSecondary: Color(0xFF5A6472),
    textMuted: Color(0xFF8A93A0),
    accent: Color(0xFFC2410C),
    filledButton: Color(0xFFC2410C),
    outline: Color(0xFFDFE4EA),
    statusHealthy: Color(0xFF167A53),
    statusWarning: Color(0xFF8A5A00),
    statusOverdue: Color(0xFFC03636),
    statusInfo: Color(0xFF1D6FC4),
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
    Color? backgroundAlt,
    Color? surface,
    Color? surfaceAlt,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? accent,
    Color? filledButton,
    Color? outline,
    Color? statusHealthy,
    Color? statusWarning,
    Color? statusOverdue,
    Color? statusInfo,
    Color? onAccent,
  }) {
    return MotoLogTokens(
      background: background ?? this.background,
      backgroundAlt: backgroundAlt ?? this.backgroundAlt,
      surface: surface ?? this.surface,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      accent: accent ?? this.accent,
      filledButton: filledButton ?? this.filledButton,
      outline: outline ?? this.outline,
      statusHealthy: statusHealthy ?? this.statusHealthy,
      statusWarning: statusWarning ?? this.statusWarning,
      statusOverdue: statusOverdue ?? this.statusOverdue,
      statusInfo: statusInfo ?? this.statusInfo,
      onAccent: onAccent ?? this.onAccent,
    );
  }

  @override
  MotoLogTokens lerp(MotoLogTokens? other, double t) {
    if (other == null) return this;
    return MotoLogTokens(
      background: Color.lerp(background, other.background, t)!,
      backgroundAlt: Color.lerp(backgroundAlt, other.backgroundAlt, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      filledButton: Color.lerp(filledButton, other.filledButton, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      statusHealthy: Color.lerp(statusHealthy, other.statusHealthy, t)!,
      statusWarning: Color.lerp(statusWarning, other.statusWarning, t)!,
      statusOverdue: Color.lerp(statusOverdue, other.statusOverdue, t)!,
      statusInfo: Color.lerp(statusInfo, other.statusInfo, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
    );
  }
}

extension MotoLogContext on BuildContext {
  MotoLogTokens get tokens => MotoLogTokens.of(this);

  bool get motionDisabled => MediaQuery.disableAnimationsOf(this);

  Duration motionDuration(Duration duration) =>
      motionDisabled ? Duration.zero : duration;

  Duration get motionFast => motionDuration(MotoMotion.fast);
  Duration get motionStandard => motionDuration(MotoMotion.standard);
  Duration get motionEmphasized => motionDuration(MotoMotion.emphasized);
}

TextStyle odometerTextStyle(BuildContext context) =>
    MotoType.odometerStyle.copyWith(color: context.tokens.textPrimary);

ThemeData buildMotoLogTheme(Brightness brightness) {
  final tokens = MotoLogTokens.forBrightness(brightness);
  final scheme =
      ColorScheme.fromSeed(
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
    dividerTheme: DividerThemeData(
      color: tokens.outline,
      thickness: 1,
      space: 1,
    ),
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
      iconTheme: IconThemeData(color: tokens.textPrimary),
      titleTextStyle: MotoType.sectionHeading.copyWith(
        color: tokens.textPrimary,
        fontSize: MotoType.heading,
        fontWeight: FontWeight.w800,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: tokens.surface,
      indicatorColor: tokens.accent.withValues(alpha: 0.16),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      height: 64,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          size: 22,
          color: states.contains(WidgetState.selected)
              ? tokens.accent
              : tokens.textSecondary,
        ),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => TextStyle(
          fontSize: 11,
          fontWeight: states.contains(WidgetState.selected)
              ? FontWeight.w700
              : FontWeight.w500,
          color: states.contains(WidgetState.selected)
              ? tokens.accent
              : tokens.textSecondary,
        ),
      ),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: tokens.accent,
      unselectedLabelColor: tokens.textSecondary,
      indicatorColor: tokens.accent,
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: tokens.outline,
      labelStyle: const TextStyle(
        fontSize: MotoType.body,
        fontWeight: FontWeight.w700,
      ),
      unselectedLabelStyle: const TextStyle(
        fontSize: MotoType.body,
        fontWeight: FontWeight.w500,
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: tokens.surface,
      selectedColor: tokens.accent.withValues(alpha: 0.18),
      side: BorderSide(color: tokens.outline),
      shape: const StadiumBorder(),
      labelStyle: TextStyle(
        color: tokens.textPrimary,
        fontSize: MotoType.label,
        fontWeight: FontWeight.w500,
      ),
      secondaryLabelStyle: TextStyle(
        color: tokens.accent,
        fontSize: MotoType.label,
        fontWeight: FontWeight.w700,
      ),
      checkmarkColor: tokens.accent,
      padding: const EdgeInsets.symmetric(horizontal: MotoSpacing.sm),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: tokens.surface,
      surfaceTintColor: Colors.transparent,
      modalBackgroundColor: tokens.surface,
      showDragHandle: true,
      dragHandleColor: tokens.textMuted,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(MotoDims.sheetRadius),
        ),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: tokens.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(MotoDims.cardRadius),
        side: BorderSide(color: tokens.outline),
      ),
      titleTextStyle: MotoType.sectionHeading.copyWith(
        color: tokens.textPrimary,
      ),
      contentTextStyle: MotoType.bodyStyle.copyWith(
        color: tokens.textSecondary,
      ),
    ),
    listTileTheme: ListTileThemeData(
      iconColor: tokens.textSecondary,
      textColor: tokens.textPrimary,
      titleTextStyle: MotoType.bodyStyle.copyWith(
        color: tokens.textPrimary,
        fontWeight: FontWeight.w600,
      ),
      subtitleTextStyle: MotoType.captionStyle.copyWith(
        color: tokens.textSecondary,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: MotoSpacing.lg),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: tokens.filledButton,
      foregroundColor: tokens.onAccent,
      elevation: 0,
      highlightElevation: 0,
      shape: const StadiumBorder(),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: tokens.accent,
      linearTrackColor: tokens.surfaceAlt,
      circularTrackColor: tokens.surfaceAlt,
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
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(MotoDims.controlRadius),
        borderSide: BorderSide(color: tokens.accent, width: 1.5),
      ),
      labelStyle: TextStyle(
        color: tokens.textSecondary,
        fontSize: MotoType.body,
      ),
      floatingLabelStyle: TextStyle(
        color: tokens.accent,
        fontSize: MotoType.caption,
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
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
  return base.copyWith(
    textTheme: base.textTheme
        .apply(bodyColor: tokens.textPrimary, displayColor: tokens.textPrimary)
        .copyWith(
          headlineMedium: MotoType.pageTitle.copyWith(
            color: tokens.textPrimary,
          ),
          titleLarge: MotoType.sectionHeading.copyWith(
            color: tokens.textPrimary,
            fontSize: MotoType.heading,
            fontWeight: FontWeight.w800,
          ),
          titleMedium: MotoType.sectionHeading.copyWith(
            color: tokens.textPrimary,
          ),
          titleSmall: MotoType.cardTitle.copyWith(color: tokens.textPrimary),
          bodyLarge: MotoType.bodyStyle.copyWith(
            color: tokens.textPrimary,
            fontSize: MotoType.title,
          ),
          bodyMedium: MotoType.bodyStyle.copyWith(color: tokens.textPrimary),
          bodySmall: MotoType.captionStyle.copyWith(
            color: tokens.textSecondary,
          ),
          labelMedium: MotoType.captionStyle.copyWith(
            color: tokens.textSecondary,
            fontWeight: FontWeight.w600,
          ),
          labelSmall: MotoType.overline.copyWith(color: tokens.textSecondary),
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
    useSafeArea: true,
    builder: (context) => Padding(
      padding: EdgeInsets.only(
        left: MotoSpacing.screen,
        right: MotoSpacing.screen,
        bottom: MediaQuery.of(context).viewInsets.bottom + MotoSpacing.xxl,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: MotoSpacing.lg),
            builder(context),
          ],
        ),
      ),
    ),
  );
}
