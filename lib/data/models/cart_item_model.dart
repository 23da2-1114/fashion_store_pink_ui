import 'product_model.dart';

class CartItemModel {
  final ProductModel product;
  int quantity;
  final String? size;

  CartItemModel({required this.product, this.quantity = 1, this.size});

  double get total => product.price * quantity;
}
