import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_colors.dart';
import '../utils/app_feedback.dart';

class AppButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final IconData? icon;
  final bool isOutlined;
  final bool isDisabled;

  const AppButton({
    super.key,
    required this.title,
    required this.onTap,
    this.icon,
    this.isOutlined = false,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool disabled = isDisabled;

    return GestureDetector(
      onTap: disabled
          ? null
          : () async {
              await AppFeedback.click();
              onTap();
            },
      child: AnimatedContainer(
        duration: 200.ms,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),

          // BORDER
          border: Border.all(
            color: disabled
                ? AppColors.border.withOpacity(0.3)
                : AppColors.primary.withOpacity(isOutlined ? 1 : 0),
            width: 1.3,
          ),

          // BACKGROUND
          gradient: disabled
              ? null
              : isOutlined
                  ? null
                  : LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.95),
                        Colors.white.withOpacity(0.85),
                      ],
                    ),

          color: disabled
              ? AppColors.card.withOpacity(0.3)
              : isOutlined
                  ? AppColors.card
                  : null,

          // SHADOW
          boxShadow: [
            if (!isOutlined && !disabled)
              BoxShadow(
                color: AppColors.primary.withOpacity(0.35),
                blurRadius: 20,
                spreadRadius: 1,
                offset: const Offset(0, 10),
              ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 18,
                color: disabled
                    ? Colors.white.withOpacity(0.35)
                    : isOutlined
                        ? AppColors.primary
                        : Colors.black,
              ),
              const SizedBox(width: 10),
            ],
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 13,
                color: disabled
                    ? Colors.white.withOpacity(0.35)
                    : isOutlined
                        ? AppColors.primary
                        : Colors.black,
              ),
            ),
          ],
        ),
      )
          .animate()
          .fadeIn(duration: 400.ms)
          .scale(begin: const Offset(0.95, 0.95)),
    );
  }
}
