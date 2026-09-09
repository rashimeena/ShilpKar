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
        _buildFieldLabel('Product Name', required: true),
        const SizedBox(height: 6),
        _buildInputField(
          controller: _titleController,
          onChanged: (val) => ref.read(catalogProvider.notifier).updateField(title: val),
          hintText: 'Enter product name',
        ),

        const SizedBox(height: 14),

        // ------------------ Field 2: Category ------------------
        _buildFieldLabel('Category'),
        const SizedBox(height: 6),
        _buildInputField(
          controller: _categoryController,
          prefixIcon: Icons.category_outlined,
          onChanged: (val) => ref.read(catalogProvider.notifier).updateField(category: val),
          hintText: 'Enter product category',
        ),

        const SizedBox(height: 14),

        // ------------------ Field 3: Material ------------------
        _buildFieldLabel('Craft Material'),
        const SizedBox(height: 6),
        _buildInputField(
          controller: _materialController,
          prefixIcon: Icons.filter_vintage_outlined,
          onChanged: (val) => ref.read(catalogProvider.notifier).updateField(material: val),
          hintText: 'Enter raw material used',
        ),

        const SizedBox(height: 14),

        // ------------------ Field 4: Color & Finish ------------------
        _buildFieldLabel('Color & Finish'),
        const SizedBox(height: 6),
        _buildInputField(
          controller: _colorController,
          prefixIcon: Icons.palette_outlined,
          onChanged: (val) => ref.read(catalogProvider.notifier).updateField(colorFinish: val),
          hintText: 'Enter color or polish details',
        ),

        const SizedBox(height: 16),

        // ------------------ Field 5: Product Tags ------------------
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Product Tags',
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: AppColors.deepRust,
              ),
            ),
            GestureDetector(
              onTap: _showAddTagDialog,
              child: const Row(
                children: [
                  Icon(Icons.add_circle_outline, size: 15, color: AppColors.deepRust),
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
            color: AppColors.warmCream,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.deepRust.withValues(alpha: 0.25)),
          ),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ...state.tags.map(
                (tag) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.warmCream,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.deepRust.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        tag,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.deepRust,
                        ),
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () => ref.read(catalogProvider.notifier).removeTag(tag),
                        child: const Icon(Icons.close, size: 14, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // ------------------ Field 6: Full Description ------------------
        _buildFieldLabel('Artisan Story & Product Description'),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: AppColors.warmCream,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.deepRust.withValues(alpha: 0.3)),
            boxShadow: [
              BoxShadow(
                color: AppColors.deepRust.withValues(alpha: 0.03),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              TextField(
                controller: _descController,
                maxLines: 4,
                onChanged: (val) => ref.read(catalogProvider.notifier).updateField(description: val),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.deepRust,
                  height: 1.4,
                ),
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.all(14),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 10, bottom: 10),
                child: GestureDetector(
                  onTap: () {
                    ref.read(catalogProvider.notifier).updateField(
                      description:
                          '${_descController.text} Refined with heritage keywords for festival buyers.',
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.warmTerracotta.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.auto_fix_normal, size: 13, color: AppColors.warmTerracotta),
                        SizedBox(width: 4),
                        Text(
                          'AI Refine',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.warmTerracotta,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFieldLabel(String label, {bool required = false}) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: AppColors.deepRust,
          ),
        ),
        if (required)
          const Text(
            ' *',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.bold,
              color: AppColors.error,
            ),
          ),
      ],
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    IconData? prefixIcon,
    required Function(String) onChanged,
    required String hintText,
  }) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.warmCream,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.deepRust.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepRust.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (prefixIcon != null) ...[
            const SizedBox(width: 12),
            Icon(prefixIcon, size: 18, color: AppColors.deepRust),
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
                fontWeight: FontWeight.w700,
                color: AppColors.deepRust,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                isDense: true,
                hintText: hintText,
                hintStyle: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.deepBronze.withValues(alpha: 0.45),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

