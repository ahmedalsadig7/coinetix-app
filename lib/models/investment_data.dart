import 'package:flutter/material.dart';

class CalculateProfit extends ChangeNotifier {
  double? profit = 0.0;
  double ?profitPercentage=0.0;
  double? invest = 0.0;
  double? totalExit = 0.0;

  void calculateProfit(double buyPrice,double sellPrice,double investment) {

    if (buyPrice == 0 && sellPrice == 0 && investment == 0) {
      profit = 0;
      invest = 0;
      totalExit = 0;
      profitPercentage = 0;
      notifyListeners();
    }
    if (buyPrice == 0 && sellPrice == 0) {
      profit = 0;
      totalExit = invest;
      notifyListeners();
    } else {
      profit = ((sellPrice - buyPrice) / buyPrice) * investment;
      profit = (profit! * 100).roundToDouble() / 100;
      invest=investment;
      totalExit = investment + profit!;
      totalExit = (totalExit! * 100).roundToDouble() / 100;
      profitPercentage = ((sellPrice - buyPrice) / buyPrice) * 100;
      profitPercentage = (profitPercentage! * 100).roundToDouble() / 100;
      notifyListeners();
    }
  }
}
