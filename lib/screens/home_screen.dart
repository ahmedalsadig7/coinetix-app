import 'package:flutter/material.dart';
import 'package:coinly/widgets/button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(238, 238, 238, 1),
      body: Container(
        decoration: BoxDecoration(
          // gradient: gradientColor,
          color: Color.fromARGB(255, 37, 21, 73),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 100),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Hero(
                      tag: 'logo',
                      child: Image.asset('assets/final logo.png',scale: 1.8,color: Colors.white,),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 100),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50),
                    topRight: Radius.circular(50),
                  ),
                  color: Color.fromRGBO(238, 238, 238, 1),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          SizedBox(height: 75),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Hero(
                              tag: 'calculatorbutton',
                              child: Button(
                                name: 'Crypto Profit Calculator',
                                action: () {
                                  Navigator.pushNamed(context, '/calculator');
                                },
                              ),
                            ),
                          ),
                          SizedBox(height: 30),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Hero(
                              tag: 'pricebutton',
                              child: Button(
                                name: 'Check Coin Price',
                                action: () {
                                  Navigator.pushNamed(context, '/price');
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
