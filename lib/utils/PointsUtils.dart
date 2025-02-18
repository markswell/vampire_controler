import 'package:flutter/material.dart';

class PointsUtils {
  static List<InkWell> points(
      BuildContext context,
      int max,
      int current,
      String empty,
      String filled,
      double widthScreen,
      double scaleImage,
      void Function(int) function) {
    List<InkWell> points = [];
    for (int i = 1; i - 1 < max; i++) {
      if (i > current) {
        points.add(_createInkWell(empty, widthScreen, scaleImage, i, function));
      } else {
        points
            .add(_createInkWell(filled, widthScreen, scaleImage, i, function));
      }
    }
    return points;
  }

  static InkWell _createInkWell(
    String imageUrl,
    double widthScreen,
    double scaleImage,
    int wildpower,
    void Function(int) function,
  ) {
    return InkWell(
      onTap: () => function(wildpower),
      child: Image(
        image: AssetImage(imageUrl),
        width: widthScreen / scaleImage,
        height: 35,
      ),
    );
  }
}
