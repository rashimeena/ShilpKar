import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

/// Header bar for Aadhaar Verification screen matching reference design.
class AadhaarHeaderBar extends StatelessWidget implements PreferredSizeWidget {
  const AadhaarHeaderBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF3D1208), // Dark maroon
            Color(0xFF6B2615), // Deep rust
          ],
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Back Arrow Button
            IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.warmCream, size: 20),
              onPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go('/welcome');
                }
              },
            ),

            // Center Title
            const Text(
              'Aadhar Verification',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w700,
                color: AppColors.warmCream,
                letterSpacing: 0.3,
              ),
            ),

            // Right Security Shield Icon
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: AppColors.warmSand.withValues(alpha: 0.2),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.warmSand.withValues(alpha: 0.5),
                  width: 1,
                ),
              ),
              child: const Icon(
                Icons.shield_outlined,
                size: 18,
                color: AppColors.warmSand,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

