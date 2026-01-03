import 'package:flutter/material.dart';

class WaterProvider extends ChangeNotifier {

  int glassCount = 0;
  final int totalGlasses = 10;

  void addGlass() {
    if (glassCount < totalGlasses) {
      glassCount++;
      notifyListeners();
    }
  }
}
