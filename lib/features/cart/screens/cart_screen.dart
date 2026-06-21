import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../core/providers/cart_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/widgets/custom_button.dart';
import '../widgets/cart_item_card.dart';
import '../../checkout/screens/checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomText.title(
          'Shopping Cart',
          color: AppColors.textOnPrimary,
        ),
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              if (cart.itemCount > 0) {
                return IconButton(
                  icon: const Icon(Icons.delete_sweep),
                  tooltip: 'Clear cart',
                  onPressed: () {
                    Get.defaultDialog(
                      title: 'Clear Cart',
                      middleText: 'Remove all items from your cart?',
                      textCancel: 'Cancel',
                      textConfirm: 'Clear',
                      confirmTextColor: Colors.white,
                      onConfirm: () {
                        cart.clearCart();
                        Get.back();
                      },
                    );
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          if (cart.itemCount == 0) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  CustomText.title(
                    'Your cart is empty',
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(height: 8),
                  CustomText.body(
                    'Browse products and add items to your cart',
                    color: AppColors.textHint,
                  ),
                  const SizedBox(height: 24),
                  CustomButton(
                    label: 'Continue Shopping',
                    icon: Icons.shopping_bag,
                    onPressed: () => Get.back(),
                    width: 220,
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              // Cart items list
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: cart.items.length,
                  itemBuilder: (context, index) {
                    final cartItem = cart.items[index];
                    return CartItemCard(
                      cartItem: cartItem,
                      onIncrement: () =>
                          cart.incrementQuantity(cartItem.product.id),
                      onDecrement: () =>
                          cart.decrementQuantity(cartItem.product.id),
                      onRemove: () => cart.removeProduct(cartItem.product.id),
                    );
                  },
                ),
              ),
              // Bottom summary
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      // Summary rows
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText.subtitle('Items (${cart.totalQuantity})'),
                          CustomText.title(
                            '₦${cart.totalAmount.toStringAsFixed(2)}',
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText.body('Shipping'),
                          CustomText.subtitle('FREE', color: AppColors.success),
                        ],
                      ),
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText.title('Total'),
                          CustomText.headingMedium(
                            '₦${cart.totalAmount.toStringAsFixed(2)}',
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      CustomButton(
                        label: 'Checkout',
                        onPressed: () {
                          Get.to(() => const CheckoutScreen());
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
