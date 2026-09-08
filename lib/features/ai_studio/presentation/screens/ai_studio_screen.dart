import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/shared/widgets/custom_button.dart';
import 'package:shilpkar/shared/widgets/warli_header.dart';
import '../providers/ai_studio_provider.dart';

/// Screen 6: AI Product Studio (Before/After slider, Backgrounds, Festival Themes)
class AiStudioScreen extends ConsumerWidget {
  const AiStudioScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final variants = ref.watch(aiStudioProvider);

    return Scaffold(
      body: Column(
        children: [
          const WarliHeader(
            title: 'AI Product Studio',
            subtitle: 'BiRefNet + IC-Light background removal & lighting',
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: variants.length,
              itemBuilder: (context, index) {
                final v = variants[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const Icon(Icons.image, size: 40, color: AppColors.terracotta),
                    title: Text(v.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('Optimized for: ${v.targetChannel}'),
                    trailing: const Icon(Icons.check_circle_outline, color: AppColors.forestGreen),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: CustomButton(
              label: 'Catalog & Smart Pricing Par Jayein',
              onPressed: () {
                context.push('/smart-pricing');
              },
            ),
          ),
        ],
      ),
    );
  }
}
