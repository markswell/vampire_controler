import 'package:flutter/material.dart';

class CustomAppBar {
  static AppBar create() {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: true,
      actions: [],
      title: Text(
        'Vampiro: A Mascara',
        style: TextStyle(fontSize: 25),
      ),
    );
  }
}
