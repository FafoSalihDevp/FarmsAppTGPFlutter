import 'package:flutter/material.dart';
import 'package:tgp_farm_app_flutter_backend/core/config/app_constants.dart';

class SearchHeader extends StatelessWidget {
  const SearchHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // Padding ثابت لضمان عدم تداخل العناصر مع شريط الحالة
      padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
      decoration: const BoxDecoration(
        color: kGroceryPrimary, //
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // جزء العنوان والأيقونات
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildIcon(Icons.chevron_left),
              const Column(
                children: [
                  Text(
                    "LOCATION",
                    style: TextStyle(color: Colors.white70, fontSize: 10),
                  ),
                  Text(
                    "Baridhara, Dhaka",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              _buildIcon(Icons.notifications_none),
            ],
          ),
          const SizedBox(height: 25),
          // حقل البحث مغلف بـ Material لحل مشكلة اللمس
          Material(
            elevation: 0,
            color: Colors.transparent,
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search Your Groceries",
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                fillColor: Colors.white,
                filled: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 24),
    );
  }
}
