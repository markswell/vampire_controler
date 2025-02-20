import 'package:flutter/material.dart';
import 'package:vampire_controller/model/attribute.dart';
import 'package:vampire_controller/utils/PointsUtils.dart';
import 'package:vampire_controller/utils/image_path_utils.dart';

class CreationFixedPoints extends StatefulWidget {
  int max;
  String title;
  bool uneditable;
  Attribute attribute;
  CreationFixedPoints({
    super.key,
    this.uneditable = false,
    required this.max,
    required this.title,
    required this.attribute,
  });

  @override
  State<CreationFixedPoints> createState() => _CreationFixedPointsState();
}

class _CreationFixedPointsState extends State<CreationFixedPoints> {
  int current = 0;

  void _setPoints(int current) {
    setState(() {
      if (current == 1 && this.current == 1) {
        this.current = 0;
      } else {
        this.current = current;
      }
      widget.attribute.value = this.current;
    });
  }

  @override
  void initState() {
    super.initState();
    _setPoints(widget.attribute.value);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width / 3,
              child: FittedBox(
                alignment: Alignment.centerLeft,
                fit: BoxFit.scaleDown,
                child: Text(
                  widget.title,
                  textAlign: TextAlign.start,
                  style: TextStyle(fontSize: 15),
                ),
              ),
            ),
            Row(
              children: [
                ...PointsUtils.points(
                    context,
                    widget.max,
                    current,
                    widget.uneditable,
                    PONTO_PERMANENTE_BRANCO,
                    PONTO_PERMANENTE_PREENCHIDO,
                    MediaQuery.of(context).size.width / 2,
                    10,
                    _setPoints),
              ],
            )
          ],
        ),
      ),
    );
  }
}
