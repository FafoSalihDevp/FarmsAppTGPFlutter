
import 'package:flutter/material.dart';
import 'package:tgp_farm_app_flutter_backend/widgets/on_boarder_bady/on_boarder_bady.dart';

class OnBoarderView extends StatelessWidget {
  const OnBoarderView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: OnBoarderBady(),
    );
  }
}