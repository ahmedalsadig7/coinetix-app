import 'package:flutter/material.dart';
import 'package:coinly/widgets/app_bar.dart';
import 'package:coinly/widgets/text_field_lable.dart';
import 'package:coinly/widgets/text_field.dart';
import 'package:coinly/widgets/button.dart';
import 'package:provider/provider.dart';
import 'package:coinly/models/investment_data.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});
  @override
  Widget build(BuildContext context) {
    String? buyPrice;
    double? buy;
    String? sellPrice;
    double? sell;
    String? investment;
    double? invest;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildAppBar(context),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        'Calculate Profit',
                        style: TextStyle(
                          color: Color.fromARGB(255, 37, 21, 73),
                          fontFamily: 'satoshi',
                          fontWeight: FontWeight.bold,
                          fontSize: 34,
                        ),
                      ),
                    ),
                  ],
                ),
                TextFieldLable(lable: 'Buy Price'),
                TextFieldWid(
                  action: (value) {
                    buyPrice = value;
                  },
                ),
                TextFieldLable(lable: 'Sell Price'),
                TextFieldWid(
                  action: (value) {
                    sellPrice = value;
                  },
                ),
                TextFieldLable(lable: 'Investment'),
                TextFieldWid(
                  action: (value) {
                    investment = value;
                  },
                ),
                Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsetsGeometry.fromLTRB(22, 5, 22, 9),
                        child: Container(
                          height: 250,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 37, 21, 73),
                            // Color.fromARGB(255, 50, 64, 103),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        'Investment Result',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontFamily: 'satoshi',
                                          fontWeight: FontWeight.bold,
                                          fontSize: 24,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Row(
                                      children: [
                                        ResultText(name: 'Profit/Loss'),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Flexible(
                                          child: Text(
                                            // '$profit($profitPercentage%)',
                                            '${Provider.of<CalculateProfit>(context).profit}(${Provider.of<CalculateProfit>(context).profitPercentage}%)',
                                            style: TextStyle(
                                              color:
                                                  Provider.of<CalculateProfit>(
                                                        context,
                                                      ).profit! >=
                                                      0
                                                  ? Colors.green
                                                  : Colors.red,
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Row(
                                      children: [
                                        ResultText(
                                          name: 'Total Investment Amount',
                                        ),
                                        // ResultText(name: 'Total Exit Amount'),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.monetization_on,
                                          color: Colors.green,
                                        ),
                                        Flexible(
                                          child: Text(
                                            '${Provider.of<CalculateProfit>(context).invest}',
                                            style: TextStyle(
                                              color: Colors.green,
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Row(
                                      children: [
                                        ResultText(name: 'Total Exit Amount'),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.monetization_on,
                                          color: Colors.green,
                                        ),
                                        Flexible(
                                          child: Text(
                                            '${Provider.of<CalculateProfit>(context).totalExit}',
                                            style: TextStyle(
                                              color: Colors.green,
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Hero(
                  tag: 'calculatorbutton',
                  child: Button(
                    name: 'Calculate',
                    action: () {
                      if (buyPrice != null && sellPrice != null && investment != null){
                        buy = double.parse(buyPrice!);
                        sell = double.parse(sellPrice!);
                        invest = double.parse(investment!);
                        Provider.of<CalculateProfit>(context,listen: false).calculateProfit(buy!, sell!, invest!);
                      }
                      // else{
                      //   Provider.of<CalculateProfit>(context,listen: false).calculateProfit(0.0, 0.0, 0.0);
                      // }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ResultText extends StatelessWidget {
  final String? name;
  const ResultText({super.key, this.name});

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Text(
        '$name',
        style: TextStyle(
          color: Colors.white,
          fontFamily: 'satoshi',
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
    );
  }
}
