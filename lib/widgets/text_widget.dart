
import 'package:flutter/cupertino.dart';

Widget regularText({
  required String title,
  required double textFont,
  required Color textColor,
  final TextAlign? textAlign,
  final String? textFamily,
  final FontWeight? textWeight,


}) {
  return Text(
  title,
   textAlign: textAlign,
  style: TextStyle(
    fontSize: textFont,
    color: textColor,
    fontWeight: textWeight,
    fontFamily: textFamily,
),
  );
}