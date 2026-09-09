import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/catalog_provider.dart';

class CatalogFormFields extends ConsumerStatefulWidget {
  final Function(String fieldName)? onTriggerVoice;

  const CatalogFormFields({super.key, this.onTriggerVoice});

  @override
  ConsumerState<CatalogFormFields> createState() => _CatalogFormFieldsState();
}

class _CatalogFormFieldsState extends ConsumerState<CatalogFormFields> {
  late TextEditingController _titleController;
  late TextEditingController _categoryController;
  late TextEditingController _materialController;
  late TextEditingController _colorController;
  late TextEditingController _descController;
  final TextEditingController _newTagController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final state = ref.read(catalogProvider);
    _titleController = TextEditingController(text: state.title);
    _categoryController = TextEditingController(text: state.category);
    _materialController = TextEditingController(text: state.material);
    _colorController = TextEditingController(text: state.colorFinish);
    _descController = TextEditingController(text: state.description);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _categoryController.dispose();
    _materialController.dispose();
    _colorController.dispose();
    _descController.dispose();
    _newTagController.dispose();
    super.dispose();
  }

  void _showAddTagDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.warmCream,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Add New Tag',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.deepBronze),
        ),
        content: TextField(
          controller: _newTagController,
          decoration: InputDecoration(
            hintText: 'e.g. #FestivalDecor',
            fillColor: AppColors.surfaceWhite,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.warmSand),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              _newTagController.clear();
              Navigator.pop(context);
            },
            child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.deepRust,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              final tagText = _newTagController.text.trim();
              if (tagText.isNotEmpty) {
                final formattedTag = tagText.startsWith('#') ? tagText : '#$tagText';
                ref.read(catalogProvider.notifier).addTag(formattedTag);
                _newTagController.clear();
              }
              Navigator.pop(context);
            },
            child: const Text('Add', style: TextStyle(color: AppColors.surfaceWhite, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(catalogProvider);

    // Keep controllers synced if language toggle updates description externally
    if (_descController.text != state.description) {
      _descController.text = state.description;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ------------------ Field 1: Product Name ------------------
        _buildFieldHeader(
          label: '1. Product Name',
          requiredStar: true,
          subBadge: 'Title',
          subBadgeColor: AppColors.deepRust,
        ),
        const SizedBox(height: 6),
        _buildInputField(
          controller: _titleController,
          onChanged: (val) => ref.read(catalogProvider.notifier).updateField(title: val),
          fieldName: 'Product Name',
        ),

        const SizedBox(height: 16),

        // ------------------ Field 2: Category ------------------
        _buildFieldHeader(
          label: '2. Category',
          subBadge: 'Auto-Detected',
          subBadgeColor: AppColors.textSecondary,
        ),
        const SizedBox(height: 6),
        _buildInputField(
          controller: _categoryController,
          prefixIcon: Icons.category,
          onChanged: (val) => ref.read(catalogProvider.notifier).updateField(category: val),
          fieldName: 'Category',
        ),

        const SizedBox(height: 16),

        // ------------------ Field 3: Material ------------------
        _buildFieldHeader(
          label: '3. Material',
          subBadge: 'Raw Material',
          subBadgeColor: AppColors.deepRust,
        ),
        const SizedBox(height: 6),
        _buildInputField(
          controller: _materialController,
          prefixIcon: Icons.filter_vintage,
          onChanged: (val) => ref.read(catalogProvider.notifier).updateField(material: val),
          fieldName: 'Material',
        ),

        const SizedBox(height: 16),

        // ------------------ Field 4: Color & Finish ------------------
        _buildFieldHeader(
          label: '4. Color & Finish',
          subBadge: 'Craft Polish',
          subBadgeColor: AppColors.textSecondary,
        ),
        const SizedBox(height: 6),
        _buildInputField(
          controller: _colorController,
          prefixIcon: Icons.palette,
          onChanged: (val) => ref.read(catalogProvider.notifier).updateField(colorFinish: val),
          fieldName: 'Color & Finish',
        ),

        const SizedBox(height: 20),

        // ------------------ Field 5: Product Tags ------------------
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Row(
              children: [
                Icon(Icons.tag, size: 18, color: AppColors.deepRust),
                SizedBox(width: 4),
                Text(
                  '5. Product Tags (Marketplace Search)',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepBronze,
                  ),
                ),
              ],
            ),
            GestureDetector(
              onTap: _showAddTagDialog,
              child: const Row(
                children: [
                  Icon(Icons.add_circle_outline, size: 16, color: AppColors.deepRust),
                  SizedBox(width: 4),
                  Text(
                    '+ Add Tag',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.deepRust,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.warmSand.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ...state.tags.map(
                (tag) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceWhite,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.deepBronze.withValues(alpha: 0.05),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        tag,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.deepBronze,
                        ),
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () => ref.read(catalogProvider.notifier).removeTag(tag),
                        child: const Icon(Icons.close, size: 14, color: AppColors.textMuted),
                      ),
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => widget.onTriggerVoice?.call('Product Tags'),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.warmTerracotta,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.warmTerracotta.withValues(alpha: 0.25),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.mic, size: 14, color: AppColors.surfaceWhite),
                      SizedBox(width: 4),
                      Text(
                        'Speak Tags',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppColors.surfaceWhite,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // ------------------ Field 6: Full Description ------------------
        _buildFieldHeader(
          label: 'Artisan Story & Product Description',
          subBadge: 'Product Story',
          subBadgeColor: AppColors.textSecondary,
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: AppColors.warmCream,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.6)),
            boxShadow: [
              BoxShadow(
                color: AppColors.deepBronze.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              TextField(
                controller: _descController,
                maxLines: 4,
                onChanged: (val) => ref.read(catalogProvider.notifier).updateField(description: val),
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.deepBronze,
                  height: 1.4,
                ),
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.all(16),
                  border: InputBorder.none,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        // AI Refine action simulation
                        ref.read(catalogProvider.notifier).updateField(
                          description:
                              '${_descController.text} Refined with rich heritage keywords for festival buyers.',
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.warmSand.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.auto_fix_normal, size: 14, color: AppColors.deepRust),
                            SizedBox(width: 4),
                            Text(
                              'AI Refine',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: AppColors.deepBronze,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => widget.onTriggerVoice?.call('Product Description'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.warmTerracotta,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.warmTerracotta.withValues(alpha: 0.25),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.mic, size: 16, color: AppColors.surfaceWhite),
                            SizedBox(width: 4),
                            Text(
                              'Voice Edit',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: AppColors.surfaceWhite,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFieldHeader({
    required String label,
    bool requiredStar = false,
    required String subBadge,
    required Color subBadgeColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.deepBronze,
              ),
            ),
            if (requiredStar)
              const Text(
                ' *',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.error,
                ),
              ),
          ],
        ),
        Text(
          subBadge,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: subBadgeColor,
          ),
        ),
      ],
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    IconData? prefixIcon,
    required Function(String) onChanged,
    required String fieldName,
  }) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: AppColors.warmCream,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.6)),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepBronze.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (prefixIcon != null) ...[
            const SizedBox(width: 12),
            Icon(prefixIcon, size: 20, color: AppColors.deepRust),
            const SizedBox(width: 8),
          ] else ...[
            const SizedBox(width: 14),
          ],
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.deepBronze,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: GestureDetector(
              onTap: () => widget.onTriggerVoice?.call(fieldName),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.warmTerracotta,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.mic, size: 14, color: AppColors.surfaceWhite),
                    SizedBox(width: 4),
                    Text(
                      'Speak',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppColors.surfaceWhite,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
