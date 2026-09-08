import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class WelcomeHeroSection extends StatelessWidget {
  const WelcomeHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Hero Photography Card
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(
              aspectRatio: 4 / 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuBkd0H06IjmS6qQwMJLNEbAx7ZGZd-Zhgz0j9xMXCyjVRHhrip4QLb4hvR1tDJ-LTNtwGSo_F3_OzsBvoXpvdto-7mEpNC8-rhTcQP0WFCuElAtB7gmax209HmIwSca-JgiPH85M05l6fk3pf0kyNEO6QMebidDKqA0nXICIlaGTn6pVYQQR4NwHl-_k-yulbGBaDmSIqQEJd-KhKrNqGGewv8lkemNCCD8FivroIdoMpWGlIAeF0lu',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: AppColors.warmSand,
                      child: const Center(
                        child: Icon(Icons.brush_outlined, size: 64, color: AppColors.deepRust),
                      ),
                    ),
                  ),
                  // Earthen Glow Scrim Gradient
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          AppColors.deepRust.withValues(alpha: 0.75),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  // Floating badges
                  Positioned(
                    bottom: 12,
                    left: 12,
                    right: 12,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.deepBronze.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.local_florist, size: 14, color: AppColors.warmSand),
                              SizedBox(width: 4),
                              Text(
                                'Heritage Honor',
                                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.warmSand),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.warmTerracotta.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            '100% Artisan Benefit',
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.surfaceWhite),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Cultural Value Proposition
        const Text(
          'Digitize Your Art\nअपनी कला को डिजिटल बनाएं',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.deepRust,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 6),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'Take your craft from your hands to the digital marketplace.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: AppColors.deepBronze),
          ),
        ),
      ],
    );
  }
}
