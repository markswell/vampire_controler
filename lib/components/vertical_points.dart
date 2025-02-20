import 'package:flutter/material.dart';
import 'package:vampire_controller/model/attribute.dart';

class VerticalPoints extends StatefulWidget {
  final Attribute attribute;

  const VerticalPoints({super.key, required this.attribute});

  @override
  State<VerticalPoints> createState() => _VerticalPointsState();
}

class _VerticalPointsState extends State<VerticalPoints> {
  int _position = 0;

  final List<String> icons = [
    'lib/assets/ponto_volatil_branco.png',
    'lib/assets/ponto_volatil_marcado_um.png',
    'lib/assets/ponto_volatil_marcado_dois.png',
    'lib/assets/ponto_volatil_marcado_tres.png',
    'lib/assets/ponto_volatil_cheio.png',
  ];

  @override
  void initState() {
    super.initState();
    _position = widget.attribute.value;
  }

  String _getIcon() {
    return icons[_position];
  }

  void changePosition() {
    int position = 0;
    if (_position == 0) {
      position = 1;
    } else if (_position == 1) {
      position = 2;
    } else if (_position == 2) {
      position = 3;
    } else if (_position == 3) {
      position = 4;
    } else if (_position == 4) {
      position = 0;
    }
    setState(() {
      _position = position;
      widget.attribute.value = position;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            widget.attribute.description,
            style: TextStyle(
              fontSize: 20,
            ),
          ),
          InkWell(
            onTap: changePosition,
            child: Image(image: AssetImage(_getIcon())),
          ),
        ],
      ),
    );
  }
}
