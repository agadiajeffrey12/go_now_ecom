import 'package:get/get.dart';
import '../../features/splash/screens/splash_screen.dart';
import '../../features/products/screens/product_list_screen.dart';
import '../../features/products/screens/product_detail_screen.dart';
import '../../features/cart/screens/cart_screen.dart';
import '../../features/checkout/screens/checkout_screen.dart';
import '../bindings/app_bindings.dart';

class AppPages {
  AppPages._();

  static const String initial = '/splash';

  static const String splash = '/splash';
  static const String productList = '/products';
  static const String productDetail = '/product-detail';
  static const String cart = '/cart';
  static const String checkout = '/checkout';

  static final routes = <GetPage>[
    GetPage(name: splash, page: () => const SplashScreen()),
    GetPage(
      name: productList,
      page: () => const ProductListScreen(),
      binding: AppBindings(),
    ),
    GetPage(
      name: productDetail,
      page: () => const ProductDetailScreen(),
      binding: AppBindings(),
    ),
    GetPage(name: cart, page: () => const CartScreen(), binding: AppBindings()),
    GetPage(
      name: checkout,
      page: () => const CheckoutScreen(),
      binding: AppBindings(),
    ),
  ];
}
