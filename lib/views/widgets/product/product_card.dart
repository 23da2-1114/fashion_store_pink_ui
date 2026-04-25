import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/product_model.dart';
import '../../../viewmodels/shop_viewmodel.dart';
import '../../screens/product/product_detail_screen.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ShopViewModel>();
    final liked = vm.isWishlisted(product.id);
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, ProductDetailScreen.routeName, arguments: product),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Stack(children: [
            ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.asset(product.image, width: double.infinity, fit: BoxFit.cover)),
            Positioned(
              right: 6, top: 6,
              child: GestureDetector(
                onTap: () => vm.toggleWishlist(product.id),
                child: CircleAvatar(radius: 11, backgroundColor: Colors.white, child: Icon(liked ? Icons.favorite : Icons.favorite_border, size: 15, color: AppColors.primary)),
              ),
            )
          ])),
          const SizedBox(height: 6),
          Text(product.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.text, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text('Rs. ${product.price.toStringAsFixed(0)}', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.primaryDark, fontWeight: FontWeight.w700)),
        ]),
      ),
    );
  }
}
