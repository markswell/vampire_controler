import 'package:flutter/material.dart';
import 'package:vampire_controller/model/attribute.dart';

import '../components/vertical_points.dart';

class VerticalPointsList extends StatefulWidget {
  List<Attribute> attribtes;
  VerticalPointsList({
    super.key,
    required this.attribtes,
  });

  @override
  State<VerticalPointsList> createState() => _VerticalPointsListState();
}

class _VerticalPointsListState extends State<VerticalPointsList> {
  void _lass() {
    if (widget.attribtes.length > 7) {
      setState(() {
        widget.attribtes.remove(widget.attribtes[0]);
      });
    }
  }

  void _add() {
    setState(() {
      // widget.attribtes = [Attribute('Escoriado', 0), ...widget.attribtes];
      widget.attribtes.insert(0, Attribute(' Escoriado', 0));
    });
  }

  List<VerticalPoints> getVerticalPoints() {
    return widget.attribtes
        .map((e) => VerticalPoints(
              attribute: e,
            ))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'Vitalidade',
                style: TextStyle(fontSize: 30),
              ),
            ),
            Row(
              children: [
                IconButton(
                  onPressed: _lass,
                  icon: Icon(
                    Icons.remove,
                    color: Colors.black,
                  ),
                ),
                IconButton(
                  onPressed: _add,
                  icon: Icon(
                    Icons.add,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ],
        ),
        ...getVerticalPoints(),
      ],
    );
  }
}
