import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../viewmodels/shop_viewmodel.dart';
import '../../widgets/product/product_card.dart';
import '../product/product_listing_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ShopViewModel>();
    final featured = vm.allProducts.take(6).toList();
    return SafeArea(child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(14,12,14,20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children:[
          const Icon(Icons.menu_rounded), const Spacer(),
          Text('Rishni Fashion', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.primaryDark, fontStyle: FontStyle.italic)),
          const Spacer(), const Icon(Icons.shopping_cart_outlined), const SizedBox(width:8),
          const CircleAvatar(radius:10, backgroundColor: Colors.white, child: Icon(Icons.person, size:14)),
        ]),
        const SizedBox(height:14),
        TextField(onChanged: vm.setSearchQuery, decoration: InputDecoration(hintText:'Search products...', prefixIcon: const Icon(Icons.search), filled:true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide.none))),
        const SizedBox(height:12),
        const Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children:[_HeaderTab(label:'Women',selected:true),_HeaderTab(label:'Men'),_HeaderTab(label:'Kids')]),
        const SizedBox(height:12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(gradient: const LinearGradient(colors:[Color(0xFFFDE4F1),Color(0xFFF9B5D1)]), borderRadius: BorderRadius.circular(18)),
          child: Row(children:[
            ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.asset('assets/images/home_banner_model.png', width:120, height:120, fit: BoxFit.cover)),
            const SizedBox(width:12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
              Text('Spring Collection', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.primaryDark, fontStyle: FontStyle.italic)),
              const SizedBox(height:8),
              Text('New Arrivals', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.primary)),
              const SizedBox(height:12),
              FilledButton(style: FilledButton.styleFrom(backgroundColor: Colors.red, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), onPressed:()=>Navigator.pushNamed(context, ProductListingScreen.routeName), child: const Text('Shop Now')),
            ]))
          ]),
        ),
        const SizedBox(height:16),
        Text('Featured Products', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height:10),
        GridView.builder(
          itemCount: featured.length, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,crossAxisSpacing:10,mainAxisSpacing:10,childAspectRatio:0.72),
          itemBuilder: (_,i)=>ProductCard(product: featured[i]),
        ),
      ]),
    ));
  }
}
class _HeaderTab extends StatelessWidget {
  final String label; final bool selected; const _HeaderTab({required this.label, this.selected=false});
  @override Widget build(BuildContext context)=>Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700, color: selected ? Colors.black : AppColors.muted));
}
