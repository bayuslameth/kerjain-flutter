import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

enum ButtonVariant { solid, outlined, ghost }
enum ButtonColor { red, white, black }

class KerjainButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;
  final ButtonVariant variant;
  final ButtonColor color;
  final bool fullWidth;
  final double height;

  const KerjainButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.variant = ButtonVariant.solid,
    this.color = ButtonColor.red,
    this.fullWidth = true,
    this.height = 52.0,
  });

  @override
  Widget build(BuildContext context) {
    Widget content = isLoading
        ? const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              color: AppColors.white,
              strokeWidth: 2.0,
            ),
          )
        : Text(
            label,
            style: AppTextStyles.buttonText.copyWith(
              color: _getTextColor(),
            ),
          );

    final buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: _getBackgroundColor(),
      foregroundColor: _getTextColor(),
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
        side: _getBorderSide(),
      ),
      minimumSize: Size(fullWidth ? double.infinity : 0, height),
    );

    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: buttonStyle,
      child: content,
    );
  }

  Color _getBackgroundColor() {
    if (variant == ButtonVariant.outlined || variant == ButtonVariant.ghost) {
      return Colors.transparent;
    }
    switch (color) {
      case ButtonColor.red:
        return AppColors.red;
      case ButtonColor.white:
        return AppColors.white;
      case ButtonColor.black:
        return AppColors.black;
    }
  }

  Color _getTextColor() {
    if (variant == ButtonVariant.solid) {
      return color == ButtonColor.white ? AppColors.black : AppColors.white;
    }
    switch (color) {
      case ButtonColor.red:
        return AppColors.red;
      case ButtonColor.white:
        return AppColors.white;
      case ButtonColor.black:
        return AppColors.black;
    }
  }

  BorderSide _getBorderSide() {
    if (variant != ButtonVariant.outlined) return BorderSide.none;
    switch (color) {
      case ButtonColor.red:
        return const BorderSide(color: AppColors.red, width: 1);
      case ButtonColor.white:
        return const BorderSide(color: AppColors.white, width: 1);
      case ButtonColor.black:
        return const BorderSide(color: AppColors.black, width: 1);
    }
  }
}
