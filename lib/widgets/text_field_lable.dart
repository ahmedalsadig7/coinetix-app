import 'package:flutter/material.dart';
import 'package:coinly/constants.dart';
class TextFieldLable extends StatelessWidget {
  final String? lable;
  const TextFieldLable({super.key, this.lable});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.fromLTRB(22, 25, 0, 0),
      child: Row(
        children: [
          Text(
            '$lable',
            style: TextStyle(color: appColor,fontFamily: 'satoshi',fontWeight: FontWeight.bold,),
          ),
        ],
      ),
    );
  }
}