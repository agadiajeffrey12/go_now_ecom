import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../../core/providers/cart_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/widgets/custom_input.dart';
import '../../../core/widgets/custom_button.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _zipCodeController = TextEditingController();
  String _selectedPaymentMethod = 'Credit Card';
  bool _isProcessing = false;

  final List<String> _paymentMethods = [
    'Credit Card',
    'PayPal',
    'Apple Pay',
    'Cash on Delivery',
  ];

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _zipCodeController.dispose();
    super.dispose();
  }

  void _placeOrder() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isProcessing = true);

    // Simulate order processing
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      final cart = context.read<CartProvider>();
      cart.clearCart();

      setState(() => _isProcessing = false);

      // Show success dialog
      Get.dialog(
        PopScope(
          canPop: false,
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.check_circle,
                  size: 64,
                  color: AppColors.success,
                ),
                const SizedBox(height: 16),
                CustomText.headingMedium(
                  'Order Placed!',
                  color: AppColors.textPrimary,
                ),
                const SizedBox(height: 8),
                CustomText.body(
                  'Your order has been placed successfully. You will receive a confirmation email shortly.',
                  color: AppColors.textSecondary,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                CustomButton(
                  label: 'Continue Shopping',
                  onPressed: () {
                    Get.offAllNamed('/products');
                  },
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const CustomText.title(
          'Checkout',
          color: AppColors.textOnPrimary,
        ),
      ),
      body: cart.itemCount == 0
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.shopping_cart_outlined,
                    size: 64,
                    color: AppColors.textHint,
                  ),
                  const SizedBox(height: 16),
                  CustomText.title(
                    'Your cart is empty',
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(height: 24),
                  CustomButton(
                    label: 'Shop Now',
                    onPressed: () => Get.offAllNamed('/products'),
                    width: 180,
                  ),
                ],
              ),
            )
          : Form(
              key: _formKey,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // --- Order Summary ---
                          CustomText.title('Order Summary'),
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.divider),
                            ),
                            child: Column(
                              children: [
                                // Cart items summary
                                ...cart.items.map(
                                  (item) => Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                          child: SizedBox(
                                            width: 40,
                                            height: 40,
                                            child: Image.network(
                                              item.product.imageUrl,
                                              fit: BoxFit.cover,
                                              errorBuilder:
                                                  (
                                                    context,
                                                    error,
                                                    stackTrace,
                                                  ) => const Icon(
                                                    Icons.image,
                                                    size: 24,
                                                  ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              CustomText.subtitle(
                                                item.product.name,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              CustomText.caption(
                                                'Qty: ${item.quantity} × ₦${item.product.price.toStringAsFixed(2)}',
                                                color: AppColors.textSecondary,
                                              ),
                                            ],
                                          ),
                                        ),
                                        CustomText.subtitle(
                                          '₦${item.totalPrice.toStringAsFixed(2)}',
                                          color: AppColors.primary,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const Divider(),
                                // Totals
                                _buildSummaryRow(
                                  'Subtotal',
                                  '₦${cart.totalAmount.toStringAsFixed(2)}',
                                ),
                                const SizedBox(height: 4),
                                _buildSummaryRow(
                                  'Shipping',
                                  'FREE',
                                  valueColor: AppColors.success,
                                ),
                                const SizedBox(height: 4),
                                _buildSummaryRow(
                                  'Total',
                                  '₦${cart.totalAmount.toStringAsFixed(2)}',
                                  valueColor: AppColors.primary,
                                  bold: true,
                                  large: true,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),

                          // --- Shipping Information ---
                          CustomText.title('Shipping Information'),
                          const SizedBox(height: 12),
                          CustomInput(
                            controller: _fullNameController,
                            labelText: 'Full Name',
                            hintText: 'John Doe',
                            prefixIcon: Icons.person_outline,
                            validator: (v) =>
                                v == null || v.isEmpty ? 'Required' : null,
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: CustomInput(
                                  controller: _emailController,
                                  labelText: 'Email',
                                  hintText: 'john@example.com',
                                  prefixIcon: Icons.email_outlined,
                                  keyboardType: TextInputType.emailAddress,
                                  validator: (v) {
                                    if (v == null || v.isEmpty) {
                                      return 'Required';
                                    }
                                    if (!v.contains('@')) {
                                      return 'Invalid email';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: CustomInput(
                                  controller: _phoneController,
                                  labelText: 'Phone',
                                  hintText: '+1 234 567 8900',
                                  prefixIcon: Icons.phone_outlined,
                                  keyboardType: TextInputType.phone,
                                  validator: (v) {
                                    return v == null || v.isEmpty
                                        ? 'Required'
                                        : null;
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          CustomInput(
                            controller: _addressController,
                            labelText: 'Address',
                            hintText: '123 Main Street, Apt 4B',
                            prefixIcon: Icons.location_on_outlined,
                            validator: (v) {
                              return v == null || v.isEmpty ? 'Required' : null;
                            },
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: CustomInput(
                                  controller: _cityController,
                                  labelText: 'City',
                                  hintText: 'New York',
                                  prefixIcon: Icons.location_city_outlined,
                                  validator: (v) => v == null || v.isEmpty
                                      ? 'Required'
                                      : null,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: CustomInput(
                                  controller: _zipCodeController,
                                  labelText: 'Zip Code',
                                  hintText: '10001',
                                  prefixIcon: Icons.dialpad_outlined,
                                  keyboardType: TextInputType.number,
                                  validator: (v) {
                                    if (v == null || v.isEmpty) {
                                      return 'Required';
                                    }
                                    if (v.length < 5) {
                                      return 'Invalid';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          // --- Payment Method ---
                          CustomText.title('Payment Method'),
                          const SizedBox(height: 12),
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.divider),
                            ),
                            child: Column(
                              children: _paymentMethods.map((method) {
                                final isSelected =
                                    _selectedPaymentMethod == method;
                                return ListTile(
                                  leading: Icon(
                                    isSelected
                                        ? Icons.radio_button_checked
                                        : Icons.radio_button_off,
                                    color: isSelected
                                        ? AppColors.primary
                                        : AppColors.textHint,
                                  ),
                                  title: CustomText.subtitle(method),
                                  trailing: _getPaymentIcon(method),
                                  selected: isSelected,
                                  onTap: () {
                                    setState(
                                      () => _selectedPaymentMethod = method,
                                    );
                                  },
                                );
                              }).toList(),
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Place order button inside scroll for mobile
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: CustomButton(
                              label: _isProcessing
                                  ? 'Processing...'
                                  : 'Place Order',
                              icon: _isProcessing ? null : Icons.lock_outline,
                              isLoading: _isProcessing,
                              onPressed: _isProcessing ? null : _placeOrder,
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildSummaryRow(
    String label,
    String value, {
    Color? valueColor,
    bool bold = false,
    bool large = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText.body(label),
        CustomText(
          value,
          fontWeight: bold ? FontWeight.bold : FontWeight.w500,
          fontSize: large ? 18 : 14,
          color: valueColor ?? AppColors.textPrimary,
        ),
      ],
    );
  }

  Widget? _getPaymentIcon(String method) {
    switch (method) {
      case 'Credit Card':
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.credit_card, size: 20, color: Colors.grey[600]),
          ],
        );
      case 'PayPal':
        return const Icon(Icons.account_balance, size: 20, color: Colors.blue);
      case 'Apple Pay':
        return const Icon(Icons.apple, size: 20, color: Colors.black);
      case 'Cash on Delivery':
        return const Icon(Icons.money, size: 20, color: Colors.green);
      default:
        return null;
    }
  }
}
