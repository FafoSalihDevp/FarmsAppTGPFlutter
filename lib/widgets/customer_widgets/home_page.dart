// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:tgp_farm_app_flutter_backend/core/config/app_constants.dart';
// import 'package:tgp_farm_app_flutter_backend/providers/customer_provider/customer_navigation_provider.dart';

// import 'package:tgp_farm_app_flutter_backend/widgets/customer_widgets/home_tab.dart';

// class CustomerHomePage extends StatelessWidget {
//   const CustomerHomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final navProvider = Provider.of<CustomerNavigationProvider>(context);

//     final List<Widget> _pages = [
//       const HomeTab(),
//       const Center(child: Text("Favorites")), // Placeholder
//       const Center(child: Text("Cart")), // Placeholder
//       const Center(child: Text("Profile")), // Placeholder
//     ];

//     return Scaffold(
//       backgroundColor: kGroceryBackground,
//       body: _pages[navProvider.selectedIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: navProvider.selectedIndex,
//         onTap: (index) => navProvider.setIndex(index),
//         selectedItemColor: kGroceryPrimary,
//         unselectedItemColor: Colors.grey,
//         type: BottomNavigationBarType.fixed,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.favorite_border),
//             label: 'Favorite',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.shopping_cart_outlined),
//             label: 'Cart',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.person_outline),
//             label: 'Profile',
//           ),
//         ],
//       ),
//     );
//   }
// }
