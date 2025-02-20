import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vampire_controller/model/character.dart';

class CharacterDescription extends StatefulWidget {
  final Character character;
  final uneditable;
  const CharacterDescription(
      {super.key, required this.character, this.uneditable = false});

  @override
  State<CharacterDescription> createState() => _CharacterDescriptionState();
}

class _CharacterDescriptionState extends State<CharacterDescription> {
  var nomeController = TextEditingController();
  var jogadorController = TextEditingController();
  var cronicaController = TextEditingController();
  var naturezaController = TextEditingController();
  var comportamentoController = TextEditingController();
  var conceitoController = TextEditingController();
  var claController = TextEditingController();
  var geracaoController = TextEditingController();
  var senhorController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _vampireExpanded = false;

  void _selectImage() {
    final ImagePicker _picker = ImagePicker();
    _picker
        .pickImage(source: ImageSource.gallery, maxWidth: 600.0)
        .then((imageUrl) {
      if (imageUrl != null) {
        setState(() {
          widget.character.imageUrl = imageUrl!.path;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    nomeController.text = widget.character.nome;
    jogadorController.text = widget.character.jogador;
    cronicaController.text = widget.character.cronica;
    naturezaController.text = widget.character.natureza;
    comportamentoController.text = widget.character.comportamento;
    conceitoController.text = widget.character.conceito;
    claController.text = widget.character.cla;
    geracaoController.text = widget.character.geracao;
    senhorController.text = widget.character.senhor;
    return AnimatedContainer(
      duration: Duration(milliseconds: 0),
      height: _vampireExpanded ? (9 * 50) + 120 : 60,
      child: Column(
        children: [
          ListTile(
            title: Text(
              'Vampiro',
              style: TextStyle(fontSize: 20),
            ),
            trailing: SizedBox(
              width: 25,
              child: IconButton(
                onPressed: () {
                  setState(() {
                    _vampireExpanded = !_vampireExpanded;
                  });
                },
                icon: Icon(
                  _vampireExpanded ? Icons.expand_less : Icons.expand_more,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          AnimatedContainer(
            duration: Duration(milliseconds: 0),
            height: _vampireExpanded ? (9 * 50) + 60 : 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey[300],
                            ),
                            child: Center(
                              child: !widget.character.imageUrl.isEmpty
                                  ? GestureDetector(
                                      onTap: _selectImage,
                                      child: ClipOval(
                                        child: Image.file(
                                          File(widget.character.imageUrl),
                                          width: 60,
                                          height: 60,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    )
                                  : IconButton(
                                      onPressed: _selectImage,
                                      icon: Icon(
                                        Icons.camera_alt_outlined,
                                        size: 30,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextFormField(
                      readOnly: widget.uneditable,
                      controller: nomeController,
                      decoration: InputDecoration(
                        hintText: 'Nome',
                      ),
                      onChanged: (str) => widget.character.nome = str,
                    ),
                    TextFormField(
                      readOnly: widget.uneditable,
                      controller: jogadorController,
                      decoration: InputDecoration(
                        hintText: 'Jogador',
                      ),
                      onChanged: (str) => widget.character.jogador = str,
                    ),
                    TextFormField(
                      readOnly: widget.uneditable,
                      controller: cronicaController,
                      decoration: InputDecoration(
                        hintText: 'Crônica',
                      ),
                      onChanged: (str) => widget.character.cronica = str,
                    ),
                    TextFormField(
                      readOnly: widget.uneditable,
                      controller: naturezaController,
                      decoration: InputDecoration(
                        hintText: 'Natureza',
                      ),
                      onChanged: (str) => widget.character.natureza = str,
                    ),
                    TextFormField(
                      readOnly: widget.uneditable,
                      controller: comportamentoController,
                      decoration: InputDecoration(
                        hintText: 'Comportamento',
                      ),
                      onChanged: (str) => widget.character.comportamento = str,
                    ),
                    TextFormField(
                      readOnly: widget.uneditable,
                      controller: conceitoController,
                      decoration: InputDecoration(
                        hintText: 'Conceito',
                      ),
                      onChanged: (str) => widget.character.conceito = str,
                    ),
                    TextFormField(
                      readOnly: widget.uneditable,
                      controller: claController,
                      decoration: InputDecoration(
                        hintText: 'Clã',
                      ),
                      onChanged: (str) => widget.character.cla = str,
                    ),
                    TextFormField(
                      readOnly: widget.uneditable,
                      controller: geracaoController,
                      decoration: InputDecoration(
                        hintText: 'Geração',
                      ),
                      onChanged: (str) => widget.character.geracao = str,
                    ),
                    TextFormField(
                      readOnly: widget.uneditable,
                      controller: senhorController,
                      decoration: InputDecoration(
                        hintText: 'Senhor',
                      ),
                      onChanged: (str) => widget.character.senhor = str,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
