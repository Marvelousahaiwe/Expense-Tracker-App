import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/sample_data.dart';
import '../../../../core/theme/app_text_styles.dart';

class CategoryFilterChips extends StatelessWidget {
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const CategoryFilterChips({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: SampleData.categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = SampleData.categories[index];
          final isSelected = selectedCategory == category;

          return FilterChip(
            selected: isSelected,
            showCheckmark: false,
            label: Text(category),
            labelStyle: isSelected
                ? AppTextStyles.chipSelectedLabel
                : AppTextStyles.chipLabel,
            backgroundColor: AppColors.surface,
            selectedColor: AppColors.primary,
            side: BorderSide(
              color: isSelected ? AppColors.primary : AppColors.cardBorder,
              width: 1,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            onSelected: (_) => onCategorySelected(category),
          );
        },
      ),
    );
  }
}
