import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/product_model.dart';
import '../../../viewmodels/shop_viewmodel.dart';
import '../../widgets/common/app_button.dart';
import '../cart/cart_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  static const routeName = '/product-detail';
  const ProductDetailScreen({super.key});
  @override State<ProductDetailScreen> createState()=>_ProductDetailScreenState();
}
class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _currentImage = 0;
  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as ProductModel;
    final vm = context.watch<ShopViewModel>();
    return Scaffold(
      appBar: AppBar(title: const Text('Product Details'), actions:[
        IconButton(onPressed: ()=>vm.toggleWishlist(product.id), icon: Icon(vm.isWishlisted(product.id)?Icons.favorite:Icons.favorite_border, color: AppColors.primaryDark)),
        IconButton(onPressed: (){}, icon: const Icon(Icons.share_outlined)),
      ]),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12,4,12,18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
          Container(
            height:245, width:double.infinity,
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppColors.border)),
            child: ClipRRect(borderRadius: BorderRadius.circular(18), child: Image.asset(product.gallery[_currentImage], fit: BoxFit.contain)),
          ),
          const SizedBox(height:12),
          if (product.gallery.length > 1)
          SizedBox(
            height:62,
            child: ListView.separated(
              scrollDirection: Axis.horizontal, itemCount: product.gallery.length, separatorBuilder: (_,__)=>const SizedBox(width:8),
              itemBuilder: (_,i)=>GestureDetector(
                onTap: ()=>setState(()=>_currentImage=i),
                child: Container(
                  width:62,
                  decoration: BoxDecoration(border: Border.all(color: i==_currentImage ? AppColors.primary : AppColors.border), borderRadius: BorderRadius.circular(10)),
                  child: ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.asset(product.gallery[i], fit: BoxFit.cover)),
                ),
              ),
            ),
          ),
          const SizedBox(height:12),
          Text('Rs. ${product.price.toStringAsFixed(0)}', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.primaryDark, fontWeight: FontWeight.w800)),
          const SizedBox(height:4),
          Text(product.stockNote, style: const TextStyle(color: AppColors.success, fontSize: 12)),
          const SizedBox(height:8),
          Text(product.name, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: const Color(0xFF21205A))),
          const SizedBox(height:6),
          Wrap(spacing: 8, children: product.tags.map((e)=>Text(e, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: const Color(0xFF9A7C40)))).toList()),
          const SizedBox(height:10),
          Row(children:[
            const Icon(Icons.star, size:16, color: Color(0xFFF5B400)),
            const SizedBox(width:4),
            Text('${product.rating} (${product.soldCount})', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(width:12),
            Text('${product.soldCount}.3K sold', style: Theme.of(context).textTheme.bodySmall),
          ]),
          const SizedBox(height:14), const Divider(),
          const ListTile(dense:true, contentPadding: EdgeInsets.zero, leading: Icon(Icons.verified_outlined), title: Text('12 days easy return'), trailing: Icon(Icons.chevron_right)),
          ListTile(dense:true, contentPadding: EdgeInsets.zero, leading: const Icon(Icons.local_shipping_outlined), title: Text(product.shippingNote), subtitle: const Text('Standard'), trailing: const Column(mainAxisAlignment: MainAxisAlignment.center, children:[Text('Rs.150'), Text('10 Locations', style: TextStyle(fontSize:10))])),
          const SizedBox(height:8),
          Wrap(spacing:8, runSpacing:8, children: List.generate(product.colors.length, (i){
            final palette=[Colors.black, Colors.brown, Colors.green, Colors.blueGrey];
            return CircleAvatar(radius:10, backgroundColor: palette[i % palette.length]);
          })),
          const SizedBox(height:6),
          Text('“${product.colors.first}”', style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height:12),
          Text('Reviews (537)', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.primaryDark)),
          const Divider(),
          const _ReviewTile(title:'Great quality! Fits perfectly.', author:'by Sitara K.'),
          const _ReviewTile(title:'Love these shades! Fast delivery.', author:'by Siham A.'),
          const SizedBox(height:14),
          Row(children:[
            Expanded(child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(foregroundColor: AppColors.primaryDark, side: const BorderSide(color: AppColors.primaryDark), padding: const EdgeInsets.symmetric(vertical: 14)),
              onPressed: (){ vm.addToCart(product); Navigator.push(context, MaterialPageRoute(builder: (_)=>const CartScreen())); },
              icon: const Icon(Icons.shopping_bag_outlined), label: const Text('Add to Cart'),
            )),
            const SizedBox(width:12),
            Expanded(child: AppButton(label:'Buy Now', onPressed: (){ vm.addToCart(product); Navigator.push(context, MaterialPageRoute(builder: (_)=>const CartScreen())); }, backgroundColor: AppColors.orange, foregroundColor: Colors.white))
          ])
        ]),
      ),
    );
  }
}
class _ReviewTile extends StatelessWidget {
  final String title; final String author; const _ReviewTile({required this.title, required this.author});
  @override Widget build(BuildContext context)=>ListTile(
    contentPadding: EdgeInsets.zero, leading: const CircleAvatar(child: Icon(Icons.person)),
    title: Text(title, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
    subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
      const Row(mainAxisSize: MainAxisSize.min, children:[Icon(Icons.star,size:12,color:Color(0xFFF5B400)),Icon(Icons.star,size:12,color:Color(0xFFF5B400)),Icon(Icons.star,size:12,color:Color(0xFFF5B400)),Icon(Icons.star,size:12,color:Color(0xFFF5B400)),Icon(Icons.star,size:12,color:Color(0xFFF5B400))]),
      const SizedBox(height:2), Text(author),
    ]),
  );
}
