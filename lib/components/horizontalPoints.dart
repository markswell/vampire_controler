import 'package:flutter/material.dart';

import '../utils/PointsUtils.dart';

class Horizontalpoints extends StatefulWidget {
  final String title;
  final String empty;
  final String filled;

  const Horizontalpoints({
    super.key,
    required this.title,
    required this.empty,
    required this.filled,
  });

  @override
  State<Horizontalpoints> createState() => _Horizontalpoints();
}

class _Horizontalpoints extends State<Horizontalpoints> {
  int current = 0;
  int max = 10;

  void _setPoints(int current) {
    setState(() {
      if (current == 1 && this.current == 1) {
        this.current = 0;
      } else {
        this.current = current;
      }
    });
  }

  void _addPoints() {
    setState(() {
      max++;
    });
  }

  void _lassPoints() {
    setState(() {
      max--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 25),
      color: Colors.white,
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: 10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.title,
                  style: TextStyle(fontSize: 30),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: _lassPoints,
                      icon: Icon(
                        Icons.remove,
                        color: Colors.black,
                      ),
                    ),
                    IconButton(
                      onPressed: _addPoints,
                      icon: Icon(
                        Icons.add,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Wrap(
            children: PointsUtils.points(
              context,
              max,
              current,
              false,
              widget.empty,
              widget.filled,
              MediaQuery.of(context).size.width,
              10,
              _setPoints,
            ),
          ),
        ],
      ),
    );
  }
}
