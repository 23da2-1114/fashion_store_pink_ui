import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../viewmodels/shop_viewmodel.dart';
import '../../widgets/product/product_card.dart';

class ProductListingScreen extends StatelessWidget {
  static const routeName = '/listing';
  final bool fromShell;
  const ProductListingScreen({super.key, this.fromShell=false});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ShopViewModel>();
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: !fromShell, title: const Text('Product Listing'), actions:[TextButton(onPressed:(){}, child: const Text('See All'))]),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(12,0,12,14),
        child: Column(children:[
          Row(children:[
            Expanded(child: TextField(onChanged: vm.setSearchQuery, decoration: const InputDecoration(hintText:'Search products...', prefixIcon: Icon(Icons.search)))),
            const SizedBox(width:8), const Icon(Icons.mic_none_rounded), const SizedBox(width:8), const Icon(Icons.photo_camera_outlined),
          ]),
          const SizedBox(height:10),
          SizedBox(
            height:38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal, itemCount: vm.categories.length, separatorBuilder: (_,__)=>const SizedBox(width:8),
              itemBuilder: (_,i){
                final c = vm.categories[i]; final selected = vm.selectedCategory == c.id;
                return ChoiceChip(
                  label: Text(c.title), selected: selected, onSelected: (_)=>vm.selectCategory(c.id),
                  selectedColor: AppColors.primary,
                  labelStyle: TextStyle(color: selected ? Colors.white : Colors.black87, fontWeight: FontWeight.w600),
                  side: BorderSide(color: selected ? AppColors.primary : AppColors.border), backgroundColor: Colors.white,
                );
              }),
          ),
          const SizedBox(height:12),
          Expanded(child: GridView.builder(
            itemCount: vm.filteredProducts.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,crossAxisSpacing:10,mainAxisSpacing:10,childAspectRatio:0.72),
            itemBuilder: (_,i)=>ProductCard(product: vm.filteredProducts[i]),
          ))
        ]),
      ),
    );
  }
}
