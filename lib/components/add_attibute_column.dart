import 'package:flutter/material.dart';
import 'package:vampire_controller/components/creation_fixed_points.dart';
import 'package:vampire_controller/model/attribute.dart';

class AddAttibuteColumn extends StatefulWidget {
  final bool variable;
  final int max;
  final String title;
  final List<Attribute> attributes;

  const AddAttibuteColumn({
    super.key,
    required this.max,
    required this.title,
    required this.variable,
    required this.attributes,
  });

  @override
  State<AddAttibuteColumn> createState() => _AddAttibuteColumnState();
}

class _AddAttibuteColumnState extends State<AddAttibuteColumn> {
  bool _vampireExpanded = false;

  Widget build(BuildContext context) {
    final length = widget.attributes.length;
    String attributeName;
    return Column(
      children: [
        AnimatedContainer(
          duration: Duration(milliseconds: 0),
          margin: EdgeInsets.only(right: 8),
          height: length == 0
              ? 50
              : (_vampireExpanded
                  ? ((length > 0 ? length : 1) * 40) + (60)
                  : 50),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 17),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.title,
                      style: TextStyle(fontSize: 30),
                    ),
                    Row(
                      children: [
                        widget.variable
                            ? IconButton(
                                onPressed: () async {
                                  openTextFieldModal(context, widget.title)
                                      .then(
                                    (value) {
                                      if (value!.isNotEmpty) {
                                        widget.attributes
                                            .add(Attribute(value, 0));
                                        _vampireExpanded = !_vampireExpanded;
                                        setState(() {});
                                      }
                                    },
                                  );
                                },
                                icon: Icon(
                                  Icons.add,
                                  color: Colors.black,
                                ),
                              )
                            : Text(''),
                        IconButton(
                          onPressed: () => setState(
                              () => _vampireExpanded = !_vampireExpanded),
                          icon: Icon(
                            _vampireExpanded
                                ? Icons.expand_less
                                : Icons.expand_more,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                AnimatedContainer(
                  height:
                      length == 0 ? 0 : (_vampireExpanded ? (length * 40) : 0),
                  duration: Duration(milliseconds: 0),
                  child: Column(
                    children: [
                      ...widget.attributes.map((a) {
                        return CreationFixedPoints(
                          max: widget.max,
                          attribute: a,
                          title: a.description,
                        );
                      }),
                    ],
                  ),
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}

Future<String?> openTextFieldModal(BuildContext context, String title) async {
  String? textoDigitado;

  return showDialog<String>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(title),
        content: TextField(
          onChanged: (value) {
            textoDigitado = value; // Atualiza o valor do texto digitado
          },
          decoration: InputDecoration(hintText: 'Digite aqui...'),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop('');
            },
            child: Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(textoDigitado);
            },
            child: Text('Confirmar'),
          ),
        ],
      );
    },
  );
}
