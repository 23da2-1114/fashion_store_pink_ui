import 'package:flutter/foundation.dart';
import '../data/datasources/local/shop_data.dart';
import '../data/models/cart_item_model.dart';
import '../data/models/category_model.dart';
import '../data/models/product_model.dart';

class ShopViewModel extends ChangeNotifier {
  final List<ProductModel> _products = List<ProductModel>.from(ShopData.products);
  final List<CartItemModel> _cart = [];
  final Set<String> _wishlistIds = {};
  String _selectedCategory = 'all';
  String _searchQuery = '';

  List<CategoryModel> get categories => List<CategoryModel>.from(ShopData.categories);
  List<ProductModel> get allProducts => List.unmodifiable(_products);
  List<CartItemModel> get cartItems => List.unmodifiable(_cart);
  String get selectedCategory => _selectedCategory;

  List<ProductModel> get filteredProducts => _products.where((p) {
    final categoryOk = _selectedCategory == 'all' || p.category == _selectedCategory;
    final q = _searchQuery.trim().toLowerCase();
    final searchOk = q.isEmpty || p.name.toLowerCase().contains(q) || p.category.toLowerCase().contains(q);
    return categoryOk && searchOk;
  }).toList();

  List<ProductModel> get wishlistProducts =>
      _products.where((p) => _wishlistIds.contains(p.id)).toList();

  void selectCategory(String id) { _selectedCategory = id; notifyListeners(); }
  void setSearchQuery(String value) { _searchQuery = value; notifyListeners(); }
  bool isWishlisted(String id) => _wishlistIds.contains(id);
  void toggleWishlist(String id) { _wishlistIds.contains(id) ? _wishlistIds.remove(id) : _wishlistIds.add(id); notifyListeners(); }
  bool isInCart(String id) => _cart.any((e) => e.product.id == id);
  void addToCart(ProductModel product, {String? size}) {
    final i = _cart.indexWhere((e) => e.product.id == product.id && e.size == size);
    if (i >= 0) { _cart[i].quantity += 1; } else { _cart.add(CartItemModel(product: product, size: size)); }
    notifyListeners();
  }
  void incrementCartItem(CartItemModel item) { item.quantity += 1; notifyListeners(); }
  void decrementCartItem(CartItemModel item) { item.quantity > 1 ? item.quantity -= 1 : _cart.remove(item); notifyListeners(); }
  void removeCartItem(CartItemModel item) { _cart.remove(item); notifyListeners(); }
  double get subtotal => _cart.fold(0, (s, e) => s + e.total);
  double get shipping => _cart.isEmpty ? 0 : 150;
  double get discount => subtotal > 5000 ? 250 : 0;
  double get grandTotal => subtotal + shipping - discount;
  void clearCart() { _cart.clear(); notifyListeners(); }
}
