import 'package:flutter/material.dart';
import 'package:tgp_farm_app_flutter_backend/core/config/app_constants.dart';
import 'package:tgp_farm_app_flutter_backend/core/layout/size_config.dart';

class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    double defaultSize = SizeConfig.defaultSize ?? 10.0;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: defaultSize * 2,
        vertical: defaultSize,
      ),
      height: defaultSize * 18, // تقليل الارتفاع قليلاً ليتناسب مع التصميم
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            kGroceryPrimary,
            kGroceryPrimary.withOpacity(0.8), // تدرج لوني أنعم
          ],
        ),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Stack(
        // clipBehavior مهم جداً للسماح للصورة بالبروز خارج الحاوية قليلاً كما في التصميم
        clipBehavior: Clip.none,
        children: [
          // الجزء النصي على اليسار
          Padding(
            padding: EdgeInsets.only(left: defaultSize * 2.5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Get 40% discount\non your first order\nfrom app.",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: defaultSize * 2.0,
                    fontWeight: FontWeight.bold,
                    height: 1.2, // المسافة بين السطور
                  ),
                ),
                SizedBox(height: defaultSize * 1.5),
                SizedBox(
                  height: defaultSize * 3.5,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white.withOpacity(
                        0.3,
                      ), // خلفية شبه شفافة للزر
                      elevation: 0,
                      shape: StadiumBorder(),
                      padding: EdgeInsets.symmetric(
                        horizontal: defaultSize * 2,
                      ),
                    ),
                    child: Text(
                      "Shop Now",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: defaultSize * 1.4,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // الصورة على اليمين
        // استبدل الجزء الخاص بالصورة بهذا الكود:
          Positioned(
            right: -defaultSize * 1,
            bottom: 0,
            top: 0,
            child: Image.asset(
              'assets/images/vegetables.png', // المسار الذي وضعته في pubspec
              width: defaultSize * 18,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.image_not_supported,
                  color: Colors.white,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
