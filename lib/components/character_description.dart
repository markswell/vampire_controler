import 'package:flutter/material.dart';
import 'package:vampire_controller/model/character.dart';

class CharacterDescription extends StatefulWidget {
  final Character character;
  const CharacterDescription({super.key, required this.character});

  @override
  State<CharacterDescription> createState() => _CharacterDescriptionState();
}

class _CharacterDescriptionState extends State<CharacterDescription> {
  bool _vampireExpanded = false;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 0),
      height: _vampireExpanded ? (9 * 50) + 90 : 70,
      child: Column(
        children: [
          ListTile(
            title: Text(
              'Vampiro...',
              style: TextStyle(fontSize: 30),
            ),
            trailing: IconButton(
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
          AnimatedContainer(
            duration: Duration(milliseconds: 0),
            height: _vampireExpanded ? (9 * 50) : 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Nome',
                    ),
                    onChanged: (str) => widget.character.nome = str,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Jogador',
                    ),
                    onChanged: (str) => widget.character.jogador = str,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Crônica',
                    ),
                    onChanged: (str) => widget.character.cronica = str,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Natureza',
                    ),
                    onChanged: (str) => widget.character.natureza = str,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Comportamento',
                    ),
                    onChanged: (str) => widget.character.comportamento = str,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Conceito',
                    ),
                    onChanged: (str) => widget.character.conceito = str,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Clã',
                    ),
                    onChanged: (str) => widget.character.cla = str,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Geração',
                    ),
                    onChanged: (str) => widget.character.geracao = str,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Senhor',
                    ),
                    onChanged: (str) => widget.character.senhor = str,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
