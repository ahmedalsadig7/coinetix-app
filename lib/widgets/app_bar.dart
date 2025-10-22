import 'package:flutter/material.dart';

PreferredSizeWidget buildAppBar(context) {
  return AppBar(
        centerTitle: true,
        title: Hero(
          tag: 'logo',
          child: Image.asset(
            'assets/final logo.png',
            scale: 5,
            color: Color.fromARGB(255, 37, 21, 73),
          ),
        ),
        backgroundColor: Colors.white,
        shadowColor: Colors.white,
        foregroundColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.all(5.0),
          child: InkWell(
            focusColor: Color.fromRGBO(192, 172, 172, 0.498),
            borderRadius: BorderRadius.circular(23),
            onTap: () {
              Navigator.pop(context);
            },
            child: CircleAvatar(
              radius: 23,
              backgroundColor: Color.fromARGB(255, 37, 21, 73),
              child: Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),
        ),
      );
}