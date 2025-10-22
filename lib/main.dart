import 'package:flutter/material.dart';
import 'package:coinly/screens/splash_screen.dart';
import 'package:coinly/screens/home_screen.dart';
import 'package:coinly/screens/calculator_screen.dart';
import 'package:coinly/screens/price_screen.dart';
import 'package:provider/provider.dart';
import 'package:coinly/models/investment_data.dart';

void main() {
  runApp(Coinly());
}

class Coinly extends StatelessWidget {
  const Coinly({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) {
        return CalculateProfit();
      },
      child: MaterialApp(
        theme: ThemeData(
          pageTransitionsTheme: PageTransitionsTheme(
            builders: {
              TargetPlatform.android: _SlidePageTransitionsBuilder(),
              TargetPlatform.iOS: _SlidePageTransitionsBuilder(),
              // add others if you want
            },
          ),
        ),
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => SplashScreen(),
          '/home': (context) => HomeScreen(),
          '/calculator': (context) => CalculatorScreen(),
          '/price': (context) => PriceScreen(),
        },
      ),
    );
  }
}

class _SlidePageTransitionsBuilder extends PageTransitionsBuilder {
  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final tween = Tween(begin: const Offset(1.0, 0.0), end: Offset.zero).chain(CurveTween(curve: Curves.easeInOut));
    return SlideTransition(position: animation.drive(tween), child: child);
  }
}

