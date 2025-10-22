import 'package:flutter/material.dart';
import 'package:coinly/constants.dart';
import 'package:flutter/services.dart';

class TextFieldWid extends StatelessWidget {
  final ValueChanged? action;
  TextFieldWid({super.key, this.action});

  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.fromLTRB(22, 5, 22, 9),
      child: TextField(
        cursorColor: appColor,
        onChanged: action,
        controller: _controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
        ],
        style: TextStyle(fontFamily: 'satoshi', fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          suffixIcon: IconButton(
            onPressed: () {
              _controller.clear();
            },
            icon: Icon(Icons.clear, color: Colors.black),
          ),
          // fillColor: const Color.fromARGB(255, 184, 42, 42),
          focusColor: Colors.red,
          label: const Icon(Icons.monetization_on),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.black),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.black),
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}
