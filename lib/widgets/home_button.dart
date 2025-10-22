import 'package:flutter/material.dart';
import 'package:coinly/constants.dart';
class HomeButton extends StatelessWidget {
  final String ?name;
  final VoidCallback ?action;
  const HomeButton({super.key,this.name,this.action});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      width: 350,
      decoration: BoxDecoration(
        gradient: gradientColor,
        borderRadius: BorderRadius.circular(50),
        // color: const Color.fromARGB(255, 171, 145, 220),
      ),
      child: TextButton(
        onPressed: action,
        child: Text(
          '$name',
          style: TextStyle(
            fontSize: 21.5,
            fontFamily: 'satoshi',
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}