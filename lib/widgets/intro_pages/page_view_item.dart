
import 'package:flutter/material.dart';
import 'package:tgp_farm_app_flutter_backend/core/layout/size_config.dart';
import 'package:tgp_farm_app_flutter_backend/core/layout/spacing.dart';

class PageViewItem extends StatelessWidget {
  const PageViewItem({super.key, this.title, this.supTitle, this.image});
  final String? title;
  final String? supTitle;
  final String? image;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // VerticalSpace(22),
          VerticalSpace(
            MediaQuery.of(context).orientation == Orientation.landscape
                ? 5
                : 22,
          ),
          SizedBox(
            height: SizeConfig.defaultSize! * 25,
            child: Image.asset(image!),
          ),
          const VerticalSpace(3),
          Text(
            title!,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const VerticalSpace(2),
          Text(
            supTitle!,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15,
              color: Color(0xff78787c),
            ),
            textAlign: TextAlign.left,
          ),
        ],
      ),
    );
  }
}
