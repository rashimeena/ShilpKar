import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

/// Batch selection and action strip matching reference mockup.
class CatalogBatchActionBar extends StatefulWidget {
  const CatalogBatchActionBar({super.key});

  @override
  State<CatalogBatchActionBar> createState() => _CatalogBatchActionBarState();
}

class _CatalogBatchActionBarState extends State<CatalogBatchActionBar> {
  bool _allSelected = true;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          // Selection Box
          GestureDetector(
            onTap: () {
              setState(() {
                _allSelected = !_allSelected;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.warmCream,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.deepRust.withValues(alpha: 0.3),
                  width: 1.2,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    _allSelected ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded,
                    size: 18,
                    color: AppColors.deepRust,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _allSelected ? '7 Selected' : '0 Selected',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.deepRust,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),

          // Action 1: Publish All
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.deepRust,
              side: BorderSide(color: AppColors.deepRust.withValues(alpha: 0.4), width: 1.2),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Publishing selected products to Amazon, Flipkart & Meesho...'),
                  duration: Duration(seconds: 2),
                  backgroundColor: AppColors.deepRust,
                ),
              );
            },
            icon: const Icon(Icons.cloud_upload_outlined, size: 16, color: AppColors.deepRust),
            label: const Text(
              'Publish All',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(width: 8),

          // Action 2: Update Price
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.deepRust,
              side: BorderSide(color: AppColors.deepRust.withValues(alpha: 0.4), width: 1.2),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Bulk Price Editor opened.'),
                  duration: Duration(seconds: 2),
                  backgroundColor: AppColors.deepRust,
                ),
              );
            },
            icon: const Text('₹', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.deepRust)),
            label: const Text(
              'Update Price',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
