import 'package:flutter/material.dart';

/// Enhanced U-U-PM style components for Al Durra Electronics.
///
/// Kept alongside the Material themes so screens can use lightweight, branded
/// building blocks without re-implementing them.

/// Color palette - exact match with the storefront.
class UUXColors {
  const UUXColors._();

  // Light
  static const Color warmStoneWhite = Color(0xFFFAFAF9);
  static const Color nearBlack = Color(0xFF0C0A09);
  static const Color pristineWhite = Color(0xFFFFFFFF);
  static const Color mutedStone = Color(0xFFF5F5F4);
  static const Color deepGold = Color(0xFFA16207);
  static const Color goldInk = Color(0xFF7C4A03);
  static const Color creamFill = Color(0xFFF6EEE1);
  static const Color softCream = Color(0xFFF1E3C8);
  static const Color sageCream = Color(0xFFE3CEA6);
  static const Color dawnSky = Color(0xFFF9F2E5);
  static const Color eggRed = Color(0xFFE40014);
  static const Color leafGreen = Color(0xFF15803D);

  // Dark
  static const Color nocturnal = Color(0xFF0C0A09);
  static const Color morningLight = Color(0xFFFAFAF9);
  static const Color driverNight = Color(0xFF1C1917);
  static const Color brushedGold = Color(0xFFD9A441);
  static const Color goldText = Color(0xFFE0B25C);
  static const Color midnightOil = Color(0xFF241C0F);
  static const Color ironBand = Color(0xFF4A3A1E);
}

/// Typography helpers - exact match with the storefront.
class UUXTypography {
  const UUXTypography._();

  static const String alexandria = 'Alexandria';
  static const String ibmPensSans = 'IBM Plex Sans';
  static const String ibmPensArabic = 'IBM Plex Sans Arabic';

  static TextStyle displayLargeLight({Color? color}) => TextStyle(
        fontFamily: alexandria,
        fontSize: 32,
        fontWeight: FontWeight.w800,
        color: color ?? UUXColors.nearBlack,
        height: 1.2,
      );

  static TextStyle displayLargeDark({Color? color}) => TextStyle(
        fontFamily: alexandria,
        fontSize: 32,
        fontWeight: FontWeight.w800,
        color: color ?? UUXColors.morningLight,
        height: 1.2,
      );
}

/// Branded notifications.
class UUXNotifications {
  const UUXNotifications._();

  static SnackBar success({
    required BuildContext context,
    required String message,
  }) {
    return SnackBar(
      content: Row(
        children: [
          const Icon(Icons.check_circle, color: UUXColors.deepGold, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: UUXColors.nearBlack,
                fontFamily: UUXTypography.ibmPensSans,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: UUXColors.creamFill,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }

  static SnackBar error({
    required BuildContext context,
    required String message,
  }) {
    return SnackBar(
      content: Row(
        children: [
          const Icon(Icons.error, color: UUXColors.eggRed, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: UUXColors.nearBlack,
                fontFamily: UUXTypography.ibmPensSans,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: UUXColors.eggRed.withValues(alpha: 0.12),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 4),
    );
  }

  static SnackBar info({
    required BuildContext context,
    required String message,
  }) {
    return SnackBar(
      content: Row(
        children: [
          const Icon(Icons.info_outline, color: UUXColors.deepGold, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: UUXColors.nearBlack,
                fontFamily: UUXTypography.ibmPensSans,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: UUXColors.goldInk.withValues(alpha: 0.12),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }

  /// Shows a confirmation dialog and resolves to the user's choice.
  static Future<bool> showConfirm({
    required BuildContext context,
    required String title,
    required String content,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
  }) {
    return showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: UUXColors.pristineWhite,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          title,
          style: const TextStyle(
            color: UUXColors.nearBlack,
            fontFamily: UUXTypography.alexandria,
            fontSize: 16,
          ),
        ),
        content: Text(
          content,
          style: const TextStyle(
            color: UUXColors.nearBlack,
            fontFamily: UUXTypography.ibmPensSans,
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(
              cancelText,
              style: const TextStyle(
                color: UUXColors.deepGold,
                fontFamily: UUXTypography.alexandria,
                fontSize: 12,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: UUXColors.deepGold,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              confirmText,
              style: const TextStyle(
                color: Colors.white,
                fontFamily: UUXTypography.alexandria,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    ).then((value) => value ?? false);
  }
}

/// Enhanced card with the U-U-PM style.
class UUXCard extends StatelessWidget {
  const UUXCard({
    super.key,
    required this.child,
    this.color,
    this.margin,
    this.padding,
    this.onTap,
    this.elevation = true,
  });

  final Widget child;
  final Color? color;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final bool elevation;

  @override
  Widget build(BuildContext context) {
    final resolvedColor = color ?? Theme.of(context).colorScheme.surface;
    final resolvedPadding = padding ?? const EdgeInsets.all(16);
    final resolvedMargin = margin ?? const EdgeInsets.all(8);

    return Padding(
      padding: resolvedMargin,
      child: Material(
        color: resolvedColor,
        elevation: elevation ? 2 : 0,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: resolvedPadding,
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Enhanced button with the U-U-PM style.
class UUXButton extends StatelessWidget {
  const UUXButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.elevated = true,
    this.outlined = false,
    this.disabled = false,
    this.backgroundColor,
    this.foregroundColor,
    this.height,
    this.width,
    this.hasIcon,
    this.icon,
  });

  final String text;
  final VoidCallback onPressed;
  final bool elevated;
  final bool outlined;
  final bool disabled;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? height;
  final double? width;
  final bool? hasIcon;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = backgroundColor ??
        (elevated ? UUXColors.deepGold : UUXColors.softCream);
    final fg = foregroundColor ?? (elevated ? Colors.white : UUXColors.nearBlack);
    final buttonHeight = height ?? 50;
    final buttonWidth = width ?? double.infinity;
    final showIcon = (hasIcon ?? false) && icon != null;

    final label = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showIcon) ...[
          Icon(icon, color: fg, size: 20),
          const SizedBox(width: 8),
        ],
        Text(
          text,
          style: TextStyle(
            color: fg,
            fontFamily: UUXTypography.alexandria,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );

    final style = ElevatedButton.styleFrom(
      backgroundColor: bg,
      foregroundColor: fg,
      minimumSize: Size(buttonWidth, buttonHeight),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    );

    if (outlined) {
      return OutlinedButton(
        onPressed: disabled ? null : onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.primary,
          minimumSize: Size(buttonWidth, buttonHeight),
          side: BorderSide(color: scheme.primary),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: label,
      );
    }

    return ElevatedButton(
      onPressed: disabled ? null : onPressed,
      style: style,
      child: label,
    );
  }
}

/// Branded confirmation dialog helper.
Future<bool> showUUXConfirm({
  required BuildContext context,
  required String title,
  required String content,
  String confirmText = 'Confirm',
  String cancelText = 'Cancel',
}) {
  return showDialog<bool>(
    context: context,
    builder: (_) => AlertDialog(
      backgroundColor: UUXColors.pristineWhite,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        title,
        style: const TextStyle(
          color: UUXColors.nearBlack,
          fontFamily: UUXTypography.alexandria,
          fontSize: 16,
        ),
      ),
      content: Text(
        content,
        style: const TextStyle(
          color: UUXColors.nearBlack,
          fontFamily: UUXTypography.ibmPensSans,
          fontSize: 14,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(
            cancelText,
            style: const TextStyle(
              color: UUXColors.deepGold,
              fontFamily: UUXTypography.alexandria,
              fontSize: 12,
            ),
          ),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: ElevatedButton.styleFrom(
            backgroundColor: UUXColors.deepGold,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            confirmText,
            style: const TextStyle(
              color: Colors.white,
              fontFamily: UUXTypography.alexandria,
              fontSize: 12,
            ),
          ),
        ),
      ],
    ),
  ).then((value) => value ?? false);
}
