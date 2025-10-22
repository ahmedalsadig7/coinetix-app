import 'package:flutter/material.dart';

const gradientColor = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  tileMode: TileMode.clamp,
  colors: [
    Color.fromARGB(255, 37, 21, 73), // original start
    Color.fromARGB(255, 43, 25, 84),
    Color.fromARGB(255, 49, 29, 94),
    Color.fromARGB(255, 55, 33, 105), // original mid
    Color.fromARGB(255, 72, 47, 130),
    Color.fromARGB(255, 89, 60, 155),
    Color.fromARGB(255, 106, 74, 181),
    //_____________________________
    // Color.fromARGB(255, 37, 21, 73),
    // Color.fromARGB(255, 55, 33, 105),
    // Color.fromARGB(255, 106, 74, 181),
    //___________________________________
    // Color.fromARGB(255, 145, 124, 195),
    // Color.fromARGB(255, 53, 34, 96),
    // Color.fromARGB(255, 87, 64, 141),
    // Color.fromARGB(255, 140, 115, 196),
    // Color.fromARGB(255, 157, 127, 227),
    // Color.fromARGB(255, 138, 97, 207),
    // Color.fromARGB(255, 171, 145, 220),
    // Color.fromARGB(255, 181, 166, 210),
  ],
  stops: [0.0, 0.17, 0.34, 0.5, 0.67, 0.84, 1.0],
);
const appColor = Color.fromARGB(255, 37, 21, 73);

final searchDecoration = InputDecoration(
  prefixIcon: Icon(Icons.search, color: appColor, size: 35),
  hintText: 'Search',
  hintStyle: TextStyle(
    fontFamily: 'satoshi',
    fontWeight: FontWeight.w600,
    color: appColor,
  ),
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(30),
    borderSide: BorderSide(color: appColor, width: 2.3),
  ),
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(30),
    borderSide: BorderSide(color: appColor, width: 2.3),
  ),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(23),
    borderSide: BorderSide(color: appColor, width: 2.3),
  ),
);
