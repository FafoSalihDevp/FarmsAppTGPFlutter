import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tgp_farm_app_flutter_backend/core/config/app_constants.dart';
import 'package:tgp_farm_app_flutter_backend/providers/customer_provider/customer_navigation_provider.dart';
import 'package:tgp_farm_app_flutter_backend/widgets/customer_widgets/home_tab.dart';

class CustomerHomePage extends StatelessWidget {
  const CustomerHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerNavigationProvider>(
      builder: (context, navProvider, child) {
        return Scaffold(
          backgroundColor: kGroceryBackground, //
          // SafeArea تضمن أن المحتوى لا يختفي تحت شريط الساعة أو النتوء (Notch)
          body: SafeArea(
            child: IndexedStack(
              index: navProvider.selectedIndex,
              children: [
                const HomeTab(), // الصفحة الرئيسية
                const Center(child: Text("Favorites")),
                const Center(child: Text("Cart")),
                const Center(child: Text("Profile")),
              ],
            ),
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: navProvider.selectedIndex,
            onTap: (index) {
              // هذا السطر هو المسئول عن تغيير الصفحة فوريًا
              navProvider.setIndex(index);
            },
            selectedItemColor:kGroceryPrimary,
            unselectedItemColor: Colors.grey,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(
                icon: Icon(Icons.favorite_border),
                label: 'Favorite',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart_outlined),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}
