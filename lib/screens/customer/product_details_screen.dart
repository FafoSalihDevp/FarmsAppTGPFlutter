import 'package:flutter/material.dart';
import 'package:tgp_farm_app_flutter_backend/core/config/app_constants.dart';
import 'package:tgp_farm_app_flutter_backend/core/layout/size_config.dart';
import 'package:tgp_farm_app_flutter_backend/models/product.dart';

// تم التحويل إلى StatefulWidget لإدارة حالة الكمية (quantity) بشكل صحيح
class ProductDetailsScreen extends StatefulWidget {
  final Product product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  // متغير محلي لحالة الكمية
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    // تهيئة SizeConfig لضمان الاستجابة مع مختلف الشاشات
    SizeConfig.init(context);

    // بيانات وهمية (Mock Data) للتقييم والوصف لأن الـ Model لا يحتويهم
    // يمكنك تغييرها أو جلبها من مكان آخر لاحقاً
    final double displayRating = 4.5;
    final String displayDescription =
        "Fresh product directly from the farm. Organic and healthy choices for you and your family.";

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // الجزء العلوي (الصورة)
          Container(
            height: SizeConfig.screenHeight! * 0.4,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFFF1F8E9), // لون خلفية الصورة
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // صورة المنتج
                Image.network(
                  widget
                      .product
                      .image, // استخدام widget.product للوصول للبيانات
                  width: SizeConfig.defaultSize! * 25,
                  height: SizeConfig.defaultSize! * 25,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported),
                ),
                // أزرار التنقل والأعلى
                Positioned(
                  top: SizeConfig.defaultSize! * 4,
                  left: SizeConfig.defaultSize! * 2,
                  right: SizeConfig.defaultSize! * 2,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildCircleIcon(
                        icon: Icons.arrow_back_ios,
                        onTap: () => Navigator.pop(context),
                      ),
                      _buildCircleIcon(
                        icon: widget.product.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        iconColor: widget.product.isFavorite
                            ? Colors.red
                            : Colors.grey,
                        onTap: () {
                          // هنا يمكنك إضافة منطق تغيير الحالة (Provider)
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // الجزء السفلي (التفاصيل)
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.defaultSize! * 2,
                vertical: SizeConfig.defaultSize! * 2,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // الاسم والسعر
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.product.name,
                          style: TextStyle(
                            fontSize: SizeConfig.defaultSize! * 2.4,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Text(
                        "\$${widget.product.price}",
                        style: TextStyle(
                          fontSize: SizeConfig.defaultSize! * 2.4,
                          fontWeight: FontWeight.bold,
                          color: kGroceryPrimary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: SizeConfig.defaultSize! * 0.5),
                  Text(
                    widget.product.unit,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: SizeConfig.defaultSize! * 1.6,
                    ),
                  ),
                  SizedBox(height: SizeConfig.defaultSize!),

                  // التقييم (استخدام displayRating بدلاً من product.rating)
                  Row(
                    children: List.generate(5, (index) {
                      return Icon(
                        index < displayRating.round()
                            ? Icons.star
                            : Icons.star_border,
                        color: Colors.orange,
                        size: SizeConfig.defaultSize! * 2,
                      );
                    }),
                  ),
                  SizedBox(height: SizeConfig.defaultSize! * 2),

                  // وصف المنتج (استخدام displayDescription بدلاً من product.description)
                  Text(
                    "Description",
                    style: TextStyle(
                      fontSize: SizeConfig.defaultSize! * 1.8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: SizeConfig.defaultSize!),
                  Text(
                    displayDescription,
                    style: TextStyle(
                      color: Colors.grey,
                      height: 1.5,
                      fontSize: SizeConfig.defaultSize! * 1.4,
                    ),
                  ),
                  SizedBox(height: SizeConfig.defaultSize! * 2),

                  // اختيار الكمية (استخدام setState بدلاً من StatefulBuilder)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Quantity",
                        style: TextStyle(
                          fontSize: SizeConfig.defaultSize! * 1.8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          _buildQtyBtn(
                            icon: Icons.remove,
                            onTap: () {
                              setState(() {
                                if (_quantity > 1) _quantity--;
                              });
                            },
                            bgColor: kGroceryPrimary.withOpacity(0.1),
                            iconColor: kGroceryPrimary,
                          ),
                          SizedBox(width: SizeConfig.defaultSize! * 1.5),
                          Text(
                            "$_quantity",
                            style: TextStyle(
                              fontSize: SizeConfig.defaultSize! * 1.8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: SizeConfig.defaultSize! * 1.5),
                          _buildQtyBtn(
                            icon: Icons.add,
                            onTap: () {
                              setState(() {
                                _quantity++;
                              });
                            },
                            bgColor: kGroceryPrimary,
                            iconColor: Colors.white,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),

                  // زر إضافة للسلة
                  SizedBox(
                    width: double.infinity,
                    height: SizeConfig.defaultSize! * 7,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "${widget.product.name} added to cart!",
                            ),
                            backgroundColor: kGroceryPrimary,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kGroceryPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            SizeConfig.defaultSize! * 3,
                          ),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        "Add to Cart",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: SizeConfig.defaultSize! * 1.8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper Widget للأزرار الدائرية في الأعلى
  Widget _buildCircleIcon({
    required IconData icon,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 10),
        ],
      ),
      child: IconButton(
        onPressed: onTap,
        icon: Icon(icon, color: iconColor ?? Colors.black),
      ),
    );
  }

  // Helper Widget لأزرار الكمية
  Widget _buildQtyBtn({
    required IconData icon,
    required VoidCallback onTap,
    required Color bgColor,
    required Color iconColor,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
    );
  }
}
