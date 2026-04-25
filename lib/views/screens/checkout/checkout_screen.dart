import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../viewmodels/shop_viewmodel.dart';
import '../../widgets/common/app_button.dart';
import '../home/main_shell.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ShopViewModel>();
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12,8,12,22),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
          Text('Step 2 of 3 - Payment', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height:10),
          const _CardSection(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
            Text('ruzaith', style: TextStyle(fontWeight: FontWeight.w700)), SizedBox(height:6),
            Text('191 Pettah Street'), Text('Colombo 05,'), Text('Sri Lanka'), Text('+94 77 855 3456'),
          ])),
          const SizedBox(height:10),
          _CardSection(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
            Text('Order Summary', style: Theme.of(context).textTheme.titleMedium), const SizedBox(height:12),
            _SummaryRow(label:'Items Total', value:'Rs.${vm.subtotal.toStringAsFixed(0)}'),
            _SummaryRow(label:'Shipping Charge', value:'Rs.${vm.shipping.toStringAsFixed(0)}'),
            _SummaryRow(label:'Discount', value:'-Rs.${vm.discount.toStringAsFixed(0)}', valueColor: Colors.red),
            const Divider(),
            _SummaryRow(label:'Grand Total', value:'Rs.${vm.grandTotal.toStringAsFixed(0)}'),
          ])),
          const SizedBox(height:10),
          const _CardSection(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
            Text('Delivery Instructions', style: TextStyle(fontWeight: FontWeight.w700)), SizedBox(height:8),
            TextField(decoration: InputDecoration(hintText:'Add note for courier')),
          ])),
          const SizedBox(height:14),
          Text('Payment Method', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height:10),
          const Row(children:[_PaymentBadge(label:'VISA'), SizedBox(width:8), _PaymentBadge(label:'Mastercard'), SizedBox(width:8), _PaymentBadge(label:'G Pay'), SizedBox(width:8), _PaymentBadge(label:'UPI')]),
          const SizedBox(height:26),
          AppButton(label:'Place Order', onPressed: (){
            vm.clearCart();
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order placed successfully')));
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_)=>const MainShell()), (_)=>false);
          }, backgroundColor: AppColors.orange, foregroundColor: Colors.white),
          const SizedBox(height:14),
          const Center(child: Text('Secure Payment   |   SSL Protected   |   Verified Seller', textAlign: TextAlign.center, style: TextStyle(fontSize:11, color: AppColors.muted))),
        ]),
      ),
    );
  }
}
class _CardSection extends StatelessWidget {
  final Widget child; const _CardSection({required this.child});
  @override Widget build(BuildContext context)=>Container(width:double.infinity,padding: const EdgeInsets.all(14),decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),child: child);
}
class _SummaryRow extends StatelessWidget {
  final String label; final String value; final Color? valueColor; const _SummaryRow({required this.label, required this.value, this.valueColor});
  @override Widget build(BuildContext context)=>Padding(padding: const EdgeInsets.only(bottom:8), child: Row(children:[Expanded(child: Text(label)), Text(value, style: TextStyle(fontWeight: FontWeight.w700, color: valueColor))]));
}
class _PaymentBadge extends StatelessWidget {
  final String label; const _PaymentBadge({required this.label});
  @override Widget build(BuildContext context)=>Expanded(child: Container(height:34,alignment: Alignment.center, decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(8), border: Border.all(color: AppColors.border)), child: Text(label, style: const TextStyle(fontSize:12, fontWeight: FontWeight.w700))));
}
