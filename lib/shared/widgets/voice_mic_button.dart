import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

/// Touch-friendly Voice Mic Button designed for low-literacy artisans
class VoiceMicButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isListening;
  final String label;

  const VoiceMicButton({
    super.key,
    required this.onPressed,
    this.isListening = false,
    this.label = 'Bolke Batao',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onPressed,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              color: isListening ? AppColors.saffron : AppColors.terracotta,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: (isListening ? AppColors.saffron : AppColors.terracotta)
                      .withValues(alpha: 0.4),
                  blurRadius: isListening ? 20 : 10,
                  spreadRadius: isListening ? 6 : 2,
                ),
              ],
            ),
            child: Icon(
              isListening ? Icons.mic : Icons.mic_none,
              color: AppColors.surfaceWhite,
              size: 38,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: isListening ? AppColors.saffron : AppColors.terracotta,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}
