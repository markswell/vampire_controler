import 'dart:math';

import 'package:flutter/material.dart';
import 'package:vampire_controller/components/creation_fixed_points.dart';
import 'package:vampire_controller/model/attribute.dart';
import 'package:vampire_controller/model/describle.dart';

class AddAttibuteColumn extends StatefulWidget {
  final bool isAnnotation;
  final bool? isDescridable;
  final bool variable;
  final bool uneditable;
  final int max;
  final String title;
  final List<Attribute>? attributes;
  final List<Describle>? descridable;

  const AddAttibuteColumn(
      {super.key,
      this.isAnnotation = false,
      this.isDescridable = false,
      this.uneditable = false,
      required this.max,
      required this.title,
      required this.variable,
      this.attributes,
      this.descridable});

  @override
  State<AddAttibuteColumn> createState() => _AddAttibuteColumnState();
}

class _AddAttibuteColumnState extends State<AddAttibuteColumn> {
  bool _vampireExpanded = false;

  Widget build(BuildContext context) {
    final _attributes = widget.attributes ?? [];
    final _descridable = widget.descridable ?? [];
    bool _isDescridable = widget.isDescridable ?? false;
    final _attributeLength = _attributes.length;
    final _descridableLenght = _descridable.length;

    return Column(
      children: [
        AnimatedContainer(
          duration: Duration(milliseconds: 0),
          margin: EdgeInsets.only(right: 8),
          height: _attributeLength == 0 && _descridableLenght == 0
              ? 50
              : (_vampireExpanded
                  ? ((_attributeLength > 0
                      ? (_attributeLength * 40) + 50
                      : (_descridableLenght * 25) + 50))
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
                      style: TextStyle(fontSize: 20),
                    ),
                    Row(
                      children: [
                        widget.variable && !widget.uneditable
                            ? SizedBox(
                                width: 30,
                                child: IconButton(
                                  onPressed: _isDescridable
                                      ? () async {
                                          openDescridabledRemoveModal(context,
                                                  widget.descridable ?? [])
                                              .then((desc) {
                                            bool isNotNull = desc != null;
                                            if (isNotNull) {
                                              widget.descridable?.clear();
                                              widget.descridable?.addAll(
                                                  desc as Iterable<Describle>);
                                              setState(() {});
                                            }
                                          });
                                        }
                                      : () async {
                                          openAttributeRemoveModal(context,
                                                  widget.attributes ?? [])
                                              .then((att) {
                                            bool isNotNull = att != null;
                                            if (isNotNull) {
                                              widget.attributes?.clear();
                                              widget.attributes?.addAll(
                                                  att as Iterable<Attribute>);
                                              setState(() {});
                                            }
                                          });
                                        },
                                  icon: Icon(
                                    Icons.remove,
                                    color: Colors.black,
                                  ),
                                ),
                              )
                            : Text(''),
                        widget.variable && !widget.uneditable
                            ? SizedBox(
                                width: 30,
                                child: IconButton(
                                  onPressed: widget.isAnnotation
                                      ? () async {
                                          openDescridabledAnotationAddModal(
                                                  context, widget.title)
                                              .then((value) {
                                            if (value!.id.isNotEmpty) {
                                              _descridable.add(value);
                                              _vampireExpanded = true;
                                              setState(() {});
                                            }
                                          });
                                        }
                                      : (_isDescridable
                                          ? () async {
                                              openDescridabledAddModal(
                                                      context, widget.title)
                                                  .then((value) {
                                                if (value!.id.isNotEmpty) {
                                                  _descridable.add(value);
                                                  _vampireExpanded = true;
                                                  setState(() {});
                                                }
                                              });
                                            }
                                          : () async {
                                              openTextFieldModal(
                                                      context, widget.title)
                                                  .then(
                                                (value) {
                                                  if (value!.isNotEmpty) {
                                                    _attributes.add(
                                                        Attribute(value, 0));
                                                    _vampireExpanded = true;
                                                    setState(() {});
                                                  }
                                                },
                                              );
                                            }),
                                  icon: Icon(
                                    Icons.add,
                                    color: Colors.black,
                                  ),
                                ),
                              )
                            : Text(''),
                        SizedBox(
                          width: 30,
                          child: IconButton(
                            onPressed: () => setState(
                                () => _vampireExpanded = !_vampireExpanded),
                            icon: Icon(
                              _vampireExpanded
                                  ? Icons.expand_less
                                  : Icons.expand_more,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                AnimatedContainer(
                  height: _attributeLength == 0 && _descridableLenght == 0
                      ? 0
                      : (_vampireExpanded
                          ? (_attributeLength > 0
                              ? _attributeLength * 40
                              : _descridableLenght * 25)
                          : 0),
                  duration: Duration(milliseconds: 0),
                  child: Column(
                    children: _isDescridable
                        ? [
                            ..._descridable.map((e) => SizedBox(
                                  height: 25,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          showDescridable(context, e);
                                        },
                                        child: Text(
                                          e.title ?? '',
                                          style: TextStyle(fontSize: 15),
                                        ),
                                      ),
                                      Spacer(),
                                    ],
                                  ),
                                )),
                          ]
                        : [
                            ..._attributes.map(
                              (a) {
                                return CreationFixedPoints(
                                  uneditable: widget.uneditable,
                                  max: widget.max,
                                  attribute: a,
                                  title: a.description,
                                );
                              },
                            ),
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
            textoDigitado = value;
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

Future<Describle?> openDescridabledAddModal(
    BuildContext context, String title) async {
  String? nome;
  String? local;
  String? descricao;

  return showDialog<Describle>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.8,
              maxHeight: MediaQuery.of(context).size.height * 0.4,
            ),
            child: Column(
              children: [
                TextField(
                  onChanged: (value) {
                    nome = value;
                  },
                  decoration: InputDecoration(hintText: 'Nome'),
                ),
                TextField(
                  onChanged: (value) {
                    local = value;
                  },
                  decoration: InputDecoration(hintText: 'Livro/pagina'),
                ),
                TextField(
                  minLines: 3,
                  maxLines: 5,
                  onChanged: (value) {
                    descricao = value;
                  },
                  decoration: InputDecoration(hintText: 'Descrição'),
                )
              ],
            ),
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(
                  Describle(id: '', description: '', location: '', title: ''));
            },
            child: Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(Describle(
                  id: Random().nextDouble().toString(),
                  description: descricao,
                  location: local,
                  title: nome));
            },
            child: Text('Confirmar'),
          ),
        ],
      );
    },
  );
}

Future<Describle?> openDescridabledAnotationAddModal(
    BuildContext context, String title) async {
  String? nome;
  String? descricao;

  return showDialog<Describle>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.8,
              maxHeight: MediaQuery.of(context).size.height * 0.4,
            ),
            child: Column(
              children: [
                TextField(
                  onChanged: (value) {
                    nome = value;
                  },
                  decoration: InputDecoration(hintText: 'Nome'),
                ),
                TextField(
                  minLines: 3,
                  maxLines: 10,
                  onChanged: (value) {
                    descricao = value;
                  },
                  decoration: InputDecoration(hintText: 'Descrição'),
                )
              ],
            ),
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(
                  Describle(id: '', description: '', location: '', title: ''));
            },
            child: Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(Describle(
                  id: Random().nextDouble().toString(),
                  description: descricao,
                  location: '',
                  title: nome));
            },
            child: Text('Confirmar'),
          ),
        ],
      );
    },
  );
}

Future<List<Describle>?> openDescridabledRemoveModal(
    BuildContext context, List<Describle> descridables) async {
  List<Describle> listaModificavel = List.from(descridables);

  return showDialog<List<Describle>>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Delete o indesejado'),
        content: SizedBox(
          height: MediaQuery.of(context).size.height * 0.4,
          child: SingleChildScrollView(
            child: Column(
              children: [
                ...listaModificavel.map((e) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(e.title ?? ''),
                      IconButton(
                        onPressed: () {
                          var indexWhere = listaModificavel
                              .indexWhere((el) => e.id == el.id);
                          listaModificavel.removeAt(indexWhere);
                          Navigator.of(context).pop(listaModificavel);
                        },
                        icon: Icon(Icons.delete),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      );
    },
  );
}

Future<List<Attribute>?> openAttributeRemoveModal(
    BuildContext context, List<Attribute> descridables) async {
  List<Attribute> listaModificavel = List.from(descridables);

  return showDialog<List<Attribute>>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Delete o indesejado'),
        content: SizedBox(
          height: MediaQuery.of(context).size.height * 0.4,
          child: SingleChildScrollView(
            child: Column(
              children: [
                ...listaModificavel.map((e) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(e.description ?? ''),
                      IconButton(
                        onPressed: () {
                          var indexWhere = listaModificavel.indexWhere(
                              (el) => e.description == el.description);
                          listaModificavel.removeAt(indexWhere);
                          Navigator.of(context).pop(listaModificavel);
                        },
                        icon: Icon(Icons.delete),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      );
    },
  );
}

Future<void> showDescridable(
    BuildContext context, Describle descridable) async {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(descridable.title ?? ''),
        content: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.4,
              maxHeight: MediaQuery.of(context).size.height * 0.4,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  descridable.location ?? '',
                  textAlign: TextAlign.start,
                ),
                SizedBox(
                  height: 15,
                ),
                Text(
                  descridable.description ?? '',
                  textAlign: TextAlign.start,
                ),
              ],
            ),
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text('Visto'),
          ),
        ],
      );
    },
  );
}
