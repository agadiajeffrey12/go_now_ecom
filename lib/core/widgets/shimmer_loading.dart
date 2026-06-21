import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerLoading extends StatelessWidget {
  const ShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image placeholder
          Container(width: double.infinity, height: 300, color: Colors.white),
          const SizedBox(height: 16),
          // Category chip
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              width: 100,
              height: 24,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(width: 250, height: 28, color: Colors.white),
          ),
          const SizedBox(height: 8),
          // Price
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(width: 120, height: 24, color: Colors.white),
          ),
          const SizedBox(height: 12),
          // Rating
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(width: 180, height: 20, color: Colors.white),
          ),
          const SizedBox(height: 12),
          // Description lines
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: List.generate(
                4,
                (index) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Container(
                    width: double.infinity,
                    height: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
