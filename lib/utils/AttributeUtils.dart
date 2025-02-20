import 'package:vampire_controller/model/attribute.dart';

class Attributeutils {
  static final String FISICOS = " Força, Destreza, vigor";
  static final String SOCIAIS = " Carisma, Manipulação, Aparencia";
  static final String MENTAIS = " Percepição, Inteligencia, Raciocinio";
  static final String TALENTOS =
      " Prontidão, Esportes, Acuidade, Briga, Empatia, Expressão, Intimidação, Liderança, Manha, Labia";
  static final String PERICIAS =
      " Emp.c/Animais, Ofícios, Condução, Etiqueta, Aramas de Fogo, Roubo, Armas Brancas, Performance, Furtividade, Sobrevivencia";
  static final String CONECIMENTOS =
      " Acadêmicos, Computação, Finanças, Investigação, Direito, Medicina, Ocultismo, Política, Ciências, Tecnologia";
  static final String VIRTUDES =
      " Conciência/Convicção, Autocontrole/Instinto, Coragem, Humanidade, Força de vontade";
  static final String VITALIDADE =
      ' Escoriado, Machucado -1, Ferido -1, Ferido gravemente -2, Espancado -2, Aleijado -5, Incapacitado';

  static List<Attribute> createStributes(String list) {
    List<Attribute> attributes = [];
    list.split(',').forEach((str) {
      attributes.add(Attribute(str, 0));
    });
    return attributes;
  }
}
