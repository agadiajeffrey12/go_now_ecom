import 'package:flutter/material.dart';
import '../../../core/models/review.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_text.dart';

class ReviewCard extends StatelessWidget {
  final Review review;

  const ReviewCard({super.key, required this.review});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.primaryLight.withValues(alpha: 0.3),
                child: CustomText.subtitle(
                  review.userName.isNotEmpty
                      ? review.userName[0].toUpperCase()
                      : '?',
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      review.userName,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    CustomText.caption(review.date, color: AppColors.textHint),
                  ],
                ),
              ),
              // Star rating
              Row(
                children: List.generate(5, (index) {
                  return Icon(
                    index < review.rating ? Icons.star : Icons.star_border,
                    size: 16,
                    color: AppColors.accent,
                  );
                }),
              ),
            ],
          ),
          const SizedBox(height: 8),
          CustomText.body(review.comment, color: AppColors.textSecondary),
        ],
      ),
    );
  }
}
