import 'package:flutter/material.dart';

class SplashProvider with ChangeNotifier {
  bool _isFinished = false;

  bool get isFinished => _isFinished;

  void startTimer() {
    Future.delayed(const Duration(seconds: 3), () {
      _isFinished = true;
      notifyListeners();
    });
  }
}
