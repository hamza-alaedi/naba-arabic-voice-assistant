import 'package:flutter/material.dart';

Widget SignUpText(TextEditingController controler, String hint) {
  return TextFormField(
    controller: controler,
    decoration: InputDecoration(
      hintText: hint,
    ),
    keyboardType: TextInputType.text,
  );
}
