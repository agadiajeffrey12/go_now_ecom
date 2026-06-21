import 'package:get/get.dart';
import '../providers/cart_provider.dart';
import '../services/product_service.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CartProvider>(() => CartProvider()..loadCart());
    Get.lazyPut<ProductService>(() => ProductService());
  }
}
