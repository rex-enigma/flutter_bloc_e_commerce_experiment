import 'package:e_commerce_bloc_test/presentation/blocs/cart/cart_bloc.dart';
import 'package:e_commerce_bloc_test/presentation/blocs/products/products_bloc.dart';
import 'package:e_commerce_bloc_test/presentation/blocs/wish/wish_bloc.dart';
import 'package:e_commerce_bloc_test/router.dart';
import 'package:e_commerce_bloc_test/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  await initServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ProductsBloc()..add(ProductsStarted())),
        BlocProvider(create: (context) => CartBloc()),
        BlocProvider(create: (context) => WishBloc()),
      ],
      child: MaterialApp.router(routerConfig: router),
    );
  }
}
