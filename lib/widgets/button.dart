import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  final String ?name;
  final VoidCallback ?action;
  const Button({super.key,this.name,this.action,});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      width: 325,
      decoration: BoxDecoration(
        // gradient: gradientColor,
        borderRadius: BorderRadius.circular(50),
        color: const Color.fromARGB(255, 37, 21, 73),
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
