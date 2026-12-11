import 'package:flutter/material.dart';

Widget SignUpTextArabic(TextEditingController controler, String hint) {
  return TextFormField(
    controller: controler,
    decoration: InputDecoration(
      hintText: hint,
    ),
    keyboardType: TextInputType.text,
  );
}
