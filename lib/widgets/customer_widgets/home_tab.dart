import 'package:flutter/material.dart';
import 'package:tgp_farm_app_flutter_backend/models/category.dart';
import 'package:tgp_farm_app_flutter_backend/models/product.dart';
import 'package:tgp_farm_app_flutter_backend/widgets/customer_widgets/promo_banner.dart';
import 'package:tgp_farm_app_flutter_backend/widgets/customer_widgets/search_header.dart';



List<Category> categories = [
  Category(id: '1', name: 'Veggies', icon: '🥦', color: Color(0xFFE8F5E9)),
  Category(id: '2', name: 'Fruits', icon: '🍎', color: Color(0xFFFFF3E0)),
  Category(id: '3', name: 'Meat', icon: '🥩', color: Color(0xFFFFEBEE)),
  Category(id: '4', name: 'Dairy', icon: '🥛', color: Color(0xFFE3F2FD)),
  Category(id: '5', name: 'Bakery', icon: '🍞', color: Color(0xFFFFFDE7)),
];

List<Product> products = [
  Product(
    id: 'p1',
    name: 'Fresh Oranges',
    price: 4.99,
    image: 'https://picsum.photos/seed/orange/400/400',
    unit: '1kg',
    isFavorite: true,
  ),
  Product(
    id: 'p2',
    name: 'Ripe Avocado',
    price: 2.50,
    image: 'https://picsum.photos/seed/avocado/400/400',
    unit: 'Each',
  ),
];

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SearchHeader(),
          const PromoBanner(),
     
        ],
      ),
    );
  }
}
