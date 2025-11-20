import 'package:flutter/material.dart';

Widget backButton(BuildContext context) {
  return InkWell(
    onTap: () {
      Navigator.pop(context);
    },
    borderRadius: BorderRadius.circular(8), // bo góc khi nhấn
    child: Container(
      padding: const EdgeInsets.all(0),
      child: Image.asset(
        "assets/images/back-button.png",
        width: 32,
        height: 32,
      ),
    ),
  );
}