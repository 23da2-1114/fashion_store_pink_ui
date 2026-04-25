import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../viewmodels/shop_viewmodel.dart';
import '../checkout/checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ShopViewModel>();
    return Scaffold(
      appBar: AppBar(title: const Text('Cart'), actions: const [Padding(padding: EdgeInsets.only(right:12), child: Icon(Icons.shopping_cart_checkout_outlined, color: AppColors.primary))]),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(12,4,12,18),
        child: vm.cartItems.isEmpty ? const Center(child: Text('Your cart is empty')) : Column(children:[
          Expanded(child: ListView.separated(
            itemCount: vm.cartItems.length, separatorBuilder: (_,__)=>const SizedBox(height:10),
            itemBuilder: (_,i){
              final item = vm.cartItems[i];
              return Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
                child: Column(children:[
                  Row(children:[
                    ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.asset(item.product.image, width:92, height:92, fit: BoxFit.cover)),
                    const SizedBox(width:12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
                      Text(item.product.name, style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height:6),
                      Text('Rs. ${item.product.price.toStringAsFixed(0)}', style: const TextStyle(color: AppColors.primaryDark, fontWeight: FontWeight.w700)),
                      const SizedBox(height:8),
                      Row(mainAxisAlignment: MainAxisAlignment.end, children:[
                        _QtyButton(icon: Icons.remove, onTap: ()=>vm.decrementCartItem(item)),
                        Padding(padding: const EdgeInsets.symmetric(horizontal:10), child: Text('${item.quantity}')),
                        _QtyButton(icon: Icons.add, onTap: ()=>vm.incrementCartItem(item)),
                      ])
                    ]))
                  ]),
                  const SizedBox(height:10),
                  Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical:8), decoration: BoxDecoration(color: AppColors.success, borderRadius: BorderRadius.circular(10)), child: Center(child: Text(item.product.stockNote, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)))),
                ]),
              );
            },
          )),
          const SizedBox(height:10),
          const _PromoTile(label:'Apply Promo Code'),
          const SizedBox(height:10),
          Container(width:double.infinity,padding: const EdgeInsets.all(14),decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),child: Text('Subtotal : Rs. ${vm.subtotal.toStringAsFixed(0)}', style: Theme.of(context).textTheme.titleMedium)),
          const SizedBox(height:10),
          Container(width:double.infinity,padding: const EdgeInsets.all(14),decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),child: const Row(children:[Icon(Icons.check_circle, color: AppColors.success), SizedBox(width:8), Text('Free Shipping')])),
          const SizedBox(height:10),
          const _PromoTile(label:'Apply Promo Code', withCodeBox:true),
          const SizedBox(height:10),
          Row(children:[
            Expanded(child: OutlinedButton(onPressed: ()=>Navigator.pop(context), child: const Text('Continue Shopping'))),
            const SizedBox(width:10),
            Expanded(child: FilledButton(style: FilledButton.styleFrom(backgroundColor: AppColors.orange), onPressed: ()=>Navigator.push(context, MaterialPageRoute(builder: (_)=>const CheckoutScreen())), child: const Text('Proceed to Checkout'))),
          ])
        ]),
      ),
    );
  }
}
class _PromoTile extends StatelessWidget {
  final String label; final bool withCodeBox; const _PromoTile({required this.label, this.withCodeBox=false});
  @override Widget build(BuildContext context)=>Container(
    width:double.infinity,padding: const EdgeInsets.symmetric(horizontal:12, vertical:10),
    decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
    child: Row(children:[Expanded(child: Text(label, style: const TextStyle(color: AppColors.muted))), if(withCodeBox) Container(padding: const EdgeInsets.symmetric(horizontal:10, vertical:5), decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(6)), child: const Text('Code', style: TextStyle(fontSize:12))), const SizedBox(width:8), const Icon(Icons.chevron_right)]),
  );
}
class _QtyButton extends StatelessWidget {
  final IconData icon; final VoidCallback onTap; const _QtyButton({required this.icon, required this.onTap});
  @override Widget build(BuildContext context)=>InkWell(onTap:onTap, child: Container(width:26,height:26,alignment: Alignment.center, decoration: BoxDecoration(color: Colors.white, border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(4)), child: Icon(icon, size:16)));
}
