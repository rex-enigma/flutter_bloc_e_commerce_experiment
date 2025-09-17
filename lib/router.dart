import 'package:e_commerce_bloc_test/presentation/blocs/products/products_bloc.dart';
import 'package:e_commerce_bloc_test/presentation/reusable_widgets/badged_cart_icon.dart';
import 'package:e_commerce_bloc_test/presentation/screens/cart_screen/cart_screen.dart';
import 'package:e_commerce_bloc_test/presentation/screens/home_screen/home_screen.dart';
import 'package:e_commerce_bloc_test/presentation/screens/product_detail_screen/product_detail_screen.dart';
import 'package:e_commerce_bloc_test/presentation/screens/profile_screen/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/home',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return Scaffold(
          body: child,
          bottomNavigationBar: BottomNavigationBar(
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(icon: BadgedCartIcon(), label: 'Cart'),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
            ],
            currentIndex: _calculateIndex(state.matchedLocation),
            onTap: (index) {
              switch (index) {
                case 0:
                  context.go('/home');
                  break;
                case 1:
                  context.go('/cart');
                  break;
                case 2:
                  context.go('/profile');
                  break;
              }
            },
          ),
        );
      },
      routes: [
        GoRoute(
          path: '/home',
          routes: [
            GoRoute(
              path: "product-detail/:id",
              builder: (context, state) {
                final productId = int.parse(state.pathParameters['id']!);
                final productModel = (context.read<ProductsBloc>().state as ProductsSuccess).visibleProducts.firstWhere(
                  (productModel) => productModel.id == productId,
                );
                debugPrint("$productModel");
                return ProductDetailScreen(
                  productId: productModel.id,
                  imageUrl: productModel.imageUrl,
                  name: productModel.name,
                  price: productModel.price,
                  description: productModel.description,
                );
              },
              //display the result of builder on the root navigator instead of the nearest shell navigator.
              parentNavigatorKey: _rootNavigatorKey,
            ),
          ],
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(path: '/cart', builder: (context, state) => const CartScreen()),
        GoRoute(path: '/profile', builder: (context, state) => const ProfileScreen()),
      ],
    ),
  ],
);

int _calculateIndex(String location) {
  return switch (location) {
    '/home' => 0,
    '/cart' => 1,
    '/profile' => 2,
    _ => 3,
  };
}
