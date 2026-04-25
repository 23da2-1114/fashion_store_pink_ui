import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../cart/cart_screen.dart';
import '../product/product_listing_screen.dart';
import '../profile/profile_screen.dart';
import 'home_screen.dart';

class MainShell extends StatefulWidget {
  static const routeName = '/main';
  const MainShell({super.key});
  @override State<MainShell> createState() => _MainShellState();
}
class _MainShellState extends State<MainShell> {
  int _index = 0;
  final _screens = const [HomeScreen(), ProductListingScreen(fromShell:true), CartScreen(), ProfileScreen()];
  @override
  Widget build(BuildContext context) => Scaffold(
    body: _screens[_index],
    bottomNavigationBar: NavigationBar(
      selectedIndex: _index,
      onDestinationSelected: (v)=>setState(()=>_index=v),
      indicatorColor: AppColors.softPink,
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_filled), label:'Home'),
        NavigationDestination(icon: Icon(Icons.grid_view_rounded), label:'Categories'),
        NavigationDestination(icon: Icon(Icons.favorite), label:'Favorites'),
        NavigationDestination(icon: Icon(Icons.person), label:'Profile'),
      ],
    ),
  );
}
