import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

/// Top Ornate Header for Welcome Screen — deep maroon gradient with gold emblem.
class WelcomeTopHeader extends StatelessWidget {
  const WelcomeTopHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF3D1208), // Dark maroon
            Color(0xFF6B2615), // Rich deep rust
          ],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Row 1: Circular Pot Emblem + Brand Title ("शिल्पkaar") aligned in 1 centered row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Circular clay pot emblem
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.warmSand.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.warmSand,
                      width: 1.8,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.soup_kitchen_outlined,
                      color: AppColors.warmSand,
                      size: 24,
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                // Brand Title Text
                RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: AppColors.warmCream,
                      letterSpacing: 0.3,
                    ),
                    children: [
                      TextSpan(
                        text: 'शिल्प',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          color: AppColors.warmSand,
                        ),
                      ),
                      TextSpan(
                        text: 'kaar',
                        style: TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.w600,
                          color: AppColors.surfaceWhite,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),

            // Subtitle centered underneath logo & brand name row
            Text(
              'Artisan Business Manager',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.warmCream.withValues(alpha: 0.85),
                letterSpacing: 0.6,
              ),
            ),
            const SizedBox(height: 12),

            // Decorative bottom border trim line
            CustomPaint(
              size: const Size(double.infinity, 8),
              painter: _HeaderBorderPainter(),
            ),
          ],
        ),
      ),
    );
  }
}

/// Custom painter to draw traditional geometric arch trim across bottom of header
class _HeaderBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.warmSand.withValues(alpha: 0.35)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final path = Path();
    double step = 16.0;
    for (double x = 0; x < size.width; x += step) {
      path.moveTo(x, size.height);
      path.lineTo(x + step / 2, size.height - 5);
      path.lineTo(x + step, size.height);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

