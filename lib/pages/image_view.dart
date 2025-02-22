import 'dart:io';

import 'package:flutter/material.dart';
import 'package:vampire_controller/components/custom_app_bar.dart';

class ImageView extends StatelessWidget {
  String imabeUrl;
  String id;
  ImageView({super.key, required this.imabeUrl, required this.id});

  @override
  Widget build(BuildContext context) {
    var appBar = CustomAppBar.create();
    var appBarHeight = appBar.preferredSize.height;
    return Scaffold(
      appBar: appBar,
      body: Container(
        height: MediaQuery.of(context).size.height - appBarHeight,
        width: double.infinity,
        child: Hero(
          tag: id,
          child: Image.file(
            File(imabeUrl),
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
