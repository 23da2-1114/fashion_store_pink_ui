import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'viewmodels/shop_viewmodel.dart';
import 'views/screens/auth/login_screen.dart';
import 'views/screens/auth/register_screen.dart';
import 'views/screens/home/main_shell.dart';
import 'views/screens/product/product_detail_screen.dart';
import 'views/screens/product/product_listing_screen.dart';

void main() => runApp(const FashionStoreApp());

class FashionStoreApp extends StatelessWidget {
  const FashionStoreApp({super.key});
  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => ShopViewModel(),
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fashion Store Pink UI',
      theme: AppTheme.lightTheme(),
      initialRoute: LoginScreen.routeName,
      routes: {
        LoginScreen.routeName: (_) => const LoginScreen(),
        RegisterScreen.routeName: (_) => const RegisterScreen(),
        MainShell.routeName: (_) => const MainShell(),
        ProductListingScreen.routeName: (_) => const ProductListingScreen(),
        ProductDetailScreen.routeName: (_) => const ProductDetailScreen(),
      },
    ),
  );
}
