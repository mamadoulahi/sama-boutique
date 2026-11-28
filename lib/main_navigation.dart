import 'package:flutter/material.dart';
import 'package:sama_boutique/controllers/cart_controller.dart';
import 'package:sama_boutique/views/cart_view.dart';
import 'package:sama_boutique/views/category_view.dart';
import 'package:sama_boutique/views/product_view.dart';
import 'package:sama_boutique/views/profile_view.dart';

class MainNavigation extends StatefulWidget {
  const new ({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  //
  //Onglet séléctionné
  int currentIndex = 0;
  //Liste des pages
  final List<Widget> pages = [
    const ProductView(),
    const CategoryView(),
    const CartView(),
    const ProfileView(),
  ];
  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.amberAccent,
        title: Text(
          "Sama Boutique", 
        style: TextStyle(
          fontSize: 24, 
          fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index){
          setState(() {
            currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: "Accueil",
          ),
        BottomNavigationBarItem(
          icon: Icon(Icons.category_outlined),
          activeIcon: Icon(Icons.category),
          label: "Catégories",
          ),
        BottomNavigationBarItem(
          icon: CartIcon(icon: Icons.shopping_cart_outlined),
          activeIcon: CartIcon(icon: Icons.shopping_cart),
          label: "Panier",
          ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outlined),
          activeIcon: Icon(Icons.person),
          label: "Profil",
          ),
        ],
      ),
    );
  }
}

// Icône du panier avec un badge indiquant le nombre d'articles
class CartIcon extends StatelessWidget {
  final IconData icon;

  const CartIcon({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    final cart = CartController.instance;
    return AnimatedBuilder(
      animation: cart,
      builder: (context, child) {
        return Badge(
          isLabelVisible: cart.itemCount > 0,
          label: Text('${cart.itemCount}'),
          child: Icon(icon),
        );
      },
    );
  }
}
