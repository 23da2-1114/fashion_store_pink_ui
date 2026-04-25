import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final items=['My Orders','Wishlist','Address Book','Payment Methods','Settings','Help & Support','Messages','Feedback'];
    return SafeArea(child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(14,12,14,20),
      child: Column(children:[
        Text('My Profile', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height:14),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.75), borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
          child: Row(children:[
            const CircleAvatar(radius:26, backgroundColor: AppColors.softPink, child: Icon(Icons.person, size:32, color: AppColors.primaryDark)),
            const SizedBox(width:12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children:[Text('M.R.M.Rishni Ruzaid', style: Theme.of(context).textTheme.titleMedium), const Text('23da2-1114@sltc.ac.lk')]),
          ]),
        ),
        const SizedBox(height:12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: AppColors.success, borderRadius: BorderRadius.circular(10)),
          child: Row(children:[
            Expanded(child: Text('You have 120 points', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white))),
            OutlinedButton.icon(style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white70)), onPressed:(){}, icon: const Icon(Icons.camera_alt_outlined), label: const Text('Track My Order')),
          ]),
        ),
        const SizedBox(height:14),
        Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
          child: Column(children: items.map((item)=>ListTile(leading: const Icon(Icons.chevron_right), title: Text(item), trailing: const Icon(Icons.chevron_right))).toList()),
        ),
        const SizedBox(height:18),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.primaryDark, minimumSize: const Size(double.infinity,50)),
          onPressed: ()=>Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_)=>const LoginScreen()), (_)=>false),
          child: const Text('Log Out'),
        ),
        const SizedBox(height:12),
        TextButton(onPressed:(){}, child: const Text('Return & Refund Policy')),
      ]),
    ));
  }
}
