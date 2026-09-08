import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/shared/widgets/custom_button.dart';
import 'package:shilpkar/shared/widgets/voice_mic_button.dart';
import 'package:shilpkar/shared/widgets/warli_header.dart';
import '../providers/add_product_provider.dart';

/// Screen 5: Add Product (Mic card + Camera + Auto-form fill - Zero typing)
class AddProductScreen extends ConsumerWidget {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final input = ref.watch(addProductProvider);

    return Scaffold(
      body: Column(
        children: [
          const WarliHeader(
            title: 'Bolke Product Jodein',
            subtitle: 'Photo kheenchein aur bolke vivaran dein',
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      ref.read(addProductProvider.notifier).setCapturedPhoto('sample_diya.jpg');
                    },
                    child: Container(
                      height: 180,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceWhite,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.terracotta, width: 2),
                      ),
                      child: input.imagePath.isEmpty
                          ? const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.camera_alt, size: 48, color: AppColors.terracotta),
                                SizedBox(height: 8),
                                Text('Photo Kheenchein (Tap to Take Photo)', style: TextStyle(fontWeight: FontWeight.bold)),
                              ],
                            )
                          : const Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.check_circle, color: AppColors.forestGreen, size: 32),
                                  SizedBox(width: 8),
                                  Text('Photo Captured cleanly', style: TextStyle(fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  VoiceMicButton(
                    label: 'Product ke Baare Mein Bolein',
                    onPressed: () {
                      ref.read(addProductProvider.notifier).setVoiceNote('Yeh terracotta meenakari diya set hai 6 pieces ka');
                    },
                  ),
                  const SizedBox(height: 16),
                  if (input.detectedVoiceDescription.isNotEmpty)
                    Text(
                      'Voice Note: "${input.detectedVoiceDescription}"',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                    ),
                  const Spacer(),
                  CustomButton(
                    label: 'AI Studio Mein Process Karein',
                    onPressed: () {
                      context.push('/ai-studio');
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
