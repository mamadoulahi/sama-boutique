import 'package:flutter/material.dart';

import 'controllers/cart_controller.dart';
import 'main_navigation.dart';

Future<void> main() async {
  // Nécessaire avant d'utiliser shared_preferences
  WidgetsFlutterBinding.ensureInitialized();

  // Chargement du panier enregistré
  await CartController.instance.loadCart();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
       
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MainNavigation(),
    );
  }
}
