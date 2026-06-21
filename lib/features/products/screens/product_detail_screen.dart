import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/models/product.dart';
import '../../../core/models/review.dart';
import '../../../core/providers/cart_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_input.dart';
import '../widgets/review_card.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product? product;

  const ProductDetailScreen({super.key, this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _selectedImageIndex = 0;
  int _cartQuantity = 1;
  final PageController _pageController = PageController();
  final TextEditingController _reviewController = TextEditingController();
  double _reviewRating = 5;
  List<Review> _reviews = [];
  late final Product product;

  @override
  void initState() {
    super.initState();
    // Product is already available — no fake loading needed
    product = widget.product ?? (Get.arguments as Product);
    _reviews = List.from(product.reviews);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _reviewController.dispose();
    super.dispose();
  }

  void _submitReview() {
    final text = _reviewController.text.trim();
    if (text.isEmpty) return;

    final newReview = Review(
      id: DateTime.now().millisecondsSinceEpoch,
      userName: 'You',
      rating: _reviewRating.round(),
      comment: text,
      date: DateTime.now().toIso8601String().split('T')[0],
    );

    setState(() {
      _reviews.insert(0, newReview);
    });
    _reviewController.clear();
    setState(() => _reviewRating = 5);

    Get.snackbar(
      'Review',
      'Your review has been submitted!',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Image Carousel ---
            SizedBox(
              width: double.infinity,
              height: 300,
              child: Stack(
                children: [
                  PageView.builder(
                    controller: _pageController,
                    itemCount: product.images.length,
                    onPageChanged: (index) {
                      setState(() => _selectedImageIndex = index);
                    },
                    itemBuilder: (context, index) {
                      return CachedNetworkImage(
                        imageUrl: product.images[index],
                        fit: BoxFit.cover,
                        placeholder: (context, url) =>
                            const Center(child: CircularProgressIndicator()),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.image_not_supported, size: 64),
                      );
                    },
                  ),
                  // Featured badge
                  if (product.isFeatured)
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.star, size: 14, color: Colors.white),
                            SizedBox(width: 4),
                            Text(
                              'Featured',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  // Carousel dots indicator
                  Positioned(
                    bottom: 12,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(product.images.length, (i) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: _selectedImageIndex == i ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: _selectedImageIndex == i
                                ? AppColors.primary
                                : Colors.white.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),

            // --- Product Details ---
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category chip
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: CustomText.subtitle(
                      product.category,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Name
                  CustomText.headingMedium(product.name),
                  const SizedBox(height: 8),
                  // Price (₦)
                  CustomText.price(
                    '₦${_formatPrice(product.price)}',
                    color: AppColors.primary,
                  ),
                  const SizedBox(height: 12),
                  // Rating row
                  Row(
                    children: [
                      const Icon(Icons.star, size: 20, color: AppColors.accent),
                      const SizedBox(width: 4),
                      CustomText.title(product.rating.toStringAsFixed(1)),
                      CustomText.body(
                        ' (${_formatCount(product.ratingCount)} reviews)',
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Availability
                  Row(
                    children: [
                      Icon(
                        product.inStock ? Icons.check_circle : Icons.cancel,
                        color: product.inStock
                            ? AppColors.inStock
                            : AppColors.outOfStock,
                        size: 20,
                      ),
                      const SizedBox(width: 6),
                      CustomText.subtitle(
                        product.inStock ? 'In Stock' : 'Out of Stock',
                        color: product.inStock
                            ? AppColors.inStock
                            : AppColors.outOfStock,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Description
                  CustomText.title('Description'),
                  const SizedBox(height: 8),
                  CustomText.body(
                    product.description,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(height: 20),

                  // --- Quantity Selector ---
                  if (product.inStock) ...[
                    CustomText.title('Quantity'),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _buildQuantityButton(
                          icon: Icons.remove_circle_outline,
                          onTap: () {
                            if (_cartQuantity > 1) {
                              setState(() => _cartQuantity--);
                            }
                          },
                        ),
                        const SizedBox(width: 16),
                        Container(
                          width: 56,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.divider),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: CustomText.title(
                              '$_cartQuantity',
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        _buildQuantityButton(
                          icon: Icons.add_circle_outline,
                          onTap: () => setState(() => _cartQuantity++),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],

                  // --- Add to Cart Button ---
                  Consumer<CartProvider>(
                    builder: (context, cart, child) {
                      final inCart = cart.isProductInCart(product.id);
                      return CustomButton(
                        label: inCart
                            ? 'Update Cart ($_cartQuantity)'
                            : 'Add to Cart - ₦${_formatPrice(product.price * _cartQuantity)}',
                        icon: inCart ? Icons.check : Icons.add_shopping_cart,
                        onPressed: product.inStock
                            ? () {
                                for (int i = 0; i < _cartQuantity; i++) {
                                  cart.addProduct(product);
                                }
                                Get.snackbar(
                                  'Cart',
                                  inCart
                                      ? 'Cart updated (+$_cartQuantity)'
                                      : 'Added $_cartQuantity to cart',
                                  snackPosition: SnackPosition.BOTTOM,
                                  duration: const Duration(seconds: 2),
                                );
                                setState(() => _cartQuantity = 1);
                              }
                            : null,
                      );
                    },
                  ),
                  const SizedBox(height: 28),

                  // --- Reviews Section ---
                  CustomText.title('Reviews (${_reviews.length})'),
                  const SizedBox(height: 12),

                  // Add review form
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText.subtitle('Write a Review'),
                        const SizedBox(height: 8),
                        // Star rating selector
                        Row(
                          children: List.generate(5, (index) {
                            final starNum = index + 1;
                            return IconButton(
                              onPressed: () {
                                setState(
                                  () => _reviewRating = starNum.toDouble(),
                                );
                              },
                              icon: Icon(
                                starNum <= _reviewRating.round()
                                    ? Icons.star
                                    : Icons.star_border,
                                color: AppColors.accent,
                                size: 28,
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 36,
                                minHeight: 36,
                              ),
                              padding: EdgeInsets.zero,
                            );
                          }),
                        ),
                        const SizedBox(height: 8),
                        CustomInput(
                          controller: _reviewController,
                          hintText: 'Share your thoughts...',
                          prefixIcon: null,
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: CustomButton(
                            label: 'Submit',
                            onPressed: _submitReview,
                            width: 120,
                            height: 40,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Reviews list
                  ..._reviews.map(
                    (review) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ReviewCard(review: review),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuantityButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.divider),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.primary, size: 24),
      ),
    );
  }

  String _formatPrice(double price) {
    // Format with commas for thousands: 1200.50 -> "1,200.50"
    final parts = price.toStringAsFixed(2).split('.');
    final intPart = parts[0];
    final decimalPart = parts[1];
    final buffer = StringBuffer();
    int count = 0;
    for (int i = intPart.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(intPart[i]);
      count++;
    }
    return '${buffer.toString().split('').reversed.join()}.$decimalPart';
  }

  String _formatCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k';
    }
    return count.toString();
  }
}
