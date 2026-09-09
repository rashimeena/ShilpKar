import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

/// Footer note for Welcome Screen — Login link and Language Selector pills matching reference.
class WelcomeFooterNote extends StatelessWidget {
  const WelcomeFooterNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // "Already have account? Login" link
        GestureDetector(
          onTap: () {
            context.push('/aadhaar-auth');
          },
          child: RichText(
            textAlign: TextAlign.center,
            text: const TextSpan(
              style: TextStyle(fontSize: 13, color: AppColors.deepBronze),
              children: [
                TextSpan(text: 'Already have account? '),
                TextSpan(
                  text: 'Login',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: AppColors.deepRust,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Language Selector Pills
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Selected Hindi Pill
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.deepRust,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.deepRust.withValues(alpha: 0.25),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Row(
                children: [
                  Icon(Icons.check, size: 14, color: AppColors.surfaceWhite),
                  SizedBox(width: 4),
                  Text(
                    'हिंदी • Hindi',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.surfaceWhite,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),

            // English Pill (Unselected)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.warmSand.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.warmSand,
                  width: 1,
                ),
              ),
              child: const Text(
                'English',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.deepBronze,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

