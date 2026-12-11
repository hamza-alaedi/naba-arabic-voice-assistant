import 'package:flutter/material.dart';

Widget titleButton(void button(), String text, IconData icon) {
  return GestureDetector(
    onTap: button,
    child: Container(
      child: ListTile(
        title: Text(text),
        leading: Icon(icon),
      ),
    ),
  );
}
